import 'package:flutter_test/flutter_test.dart';
import 'package:fokusa_pomodoro/controllers/tomodoro_controller.dart';
import 'package:fokusa_pomodoro/database/app_database.dart';
import 'package:fokusa_pomodoro/models/focus_plan.dart';
import 'package:fokusa_pomodoro/repositories/settings_repository.dart';
import 'package:fokusa_pomodoro/services/database_bridge.dart';

import 'test_db.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase db;
  late DatabaseBridge bridge;
  late TomodoroController controller;

  const plan = FocusPlan(
    id: '3001',
    title: 'Skripsi Bab 3',
    category: 'Kuliah',
    focusMinutes: 30,
    breakMinutes: 5,
    totalSessions: 2,
  );

  setUp(() async {
    db = createTestDatabase();
    bridge = DatabaseBridge(db);
    controller = TomodoroController(bridge: bridge);
    await controller.loadFromDatabase();
  });
  tearDown(() async {
    controller.dispose();
    await db.close();
  });

  test('database baru dimulai kosong tanpa data contoh', () async {
    expect(controller.plans, isEmpty);
    expect(controller.history, isEmpty);
    expect(controller.activePlan, isNull);
    expect(await bridge.plans.count(), 0);
  });

  test('plan contoh versi lama dibersihkan sekali, plan asli tetap ada',
      () async {
    await bridge.plans.upsert(const FocusPlan(
      id: '1',
      title: 'Belajar Flutter',
      category: 'Pemrograman',
      focusMinutes: 35,
      totalSessions: 4,
    ));
    await bridge.plans.upsert(plan);
    await bridge.settings.setBool(SettingKeys.samplePlansPurged, false);

    final fresh = TomodoroController(bridge: bridge);
    await fresh.loadFromDatabase();
    expect(fresh.plans.map((p) => p.id), ['3001']);
    fresh.dispose();
  });

  test('addPlan, updatePlan, deletePlan tersimpan ke database', () async {
    controller.addPlan(plan);
    controller.updatePlan(plan.copyWith(title: 'Plan Diubah'));
    await bridge.idle;
    expect((await bridge.plans.getById('3001'))!.title, 'Plan Diubah');

    expect(controller.deletePlan('3001'), isTrue);
    await bridge.idle;
    expect(await bridge.plans.getById('3001'), isNull);
    expect(controller.activePlan, isNull);
  });

  test('pengaturan tersimpan dan terbaca oleh controller baru', () async {
    controller.toggleSound(false);
    controller.toggleAutoStartBreak(false);
    await bridge.idle;

    final fresh = TomodoroController(bridge: bridge);
    await fresh.loadFromDatabase();
    expect(fresh.soundEnabled, false);
    expect(fresh.autoStartBreak, false);
    expect(fresh.vibrationEnabled, true);
    fresh.dispose();
  });

  test('hook sesi menyimpan sesi, lokasi, dan interupsi dalam satu paket',
      () async {
    controller.addPlan(plan);
    final start = DateTime(2026, 12, 21, 9);
    controller.onSessionStarted!(plan, start);
    controller.onFocusLocationCaptured!(-8.65, 115.21, start);
    controller.onInterruptionStarted!(
        DateTime(2026, 12, 21, 9, 10), 72.5, -8.6507, 115.21, 'out_of_range');
    controller.onInterruptionEnded!(
        DateTime(2026, 12, 21, 9, 11), const Duration(seconds: 90));
    controller.onSessionCompleted!(
      plan: plan,
      actualFocusDuration: const Duration(minutes: 25),
      actualBreakDuration: const Duration(minutes: 5),
      interruptionCount: 1,
      sessionsCompleted: 1,
      status: 'Selesai',
    );
    await bridge.idle;

    final sessions = await db.select(db.focusSessions).get();
    expect(sessions, hasLength(1));
    expect(sessions.single.planId, 3001);
    expect(sessions.single.startTime, start);
    expect(sessions.single.focusDurationActual, 25 * 60);
    expect(sessions.single.locationId, isNotNull);
    expect(sessions.single.interruptionCount, 1);

    final interruptions = await db.select(db.focusInterruptions).get();
    expect(interruptions.single.sessionId, sessions.single.id);
    expect(interruptions.single.pausedDuration, 90);
    expect(interruptions.single.reason, 'out_of_range');

    // Riwayat di controller diganti data resmi dari database.
    expect(controller.history, hasLength(1));
    expect(controller.history.single.planTitle, plan.title);
    expect(controller.totalCompletedSessions, 1);
  });
}
