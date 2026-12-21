import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fokusa_pomodoro/controllers/tomodoro_controller.dart';
import 'package:fokusa_pomodoro/database/app_database.dart';
import 'package:fokusa_pomodoro/models/focus_plan.dart';
import 'package:fokusa_pomodoro/repositories/settings_repository.dart';
import 'package:fokusa_pomodoro/services/database_bridge.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase db;
  late DatabaseBridge bridge;
  late TomodoroController controller;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    bridge = DatabaseBridge(db);
    controller = TomodoroController(bridge: bridge);
    await controller.loadFromDatabase();
  });
  tearDown(() async {
    controller.dispose();
    await db.close();
  });

  test('plan contoh diisi sekali dan tidak terduplikasi saat dimuat ulang',
      () async {
    expect(await bridge.plans.count(), 3);
    final second = TomodoroController(bridge: bridge);
    await second.loadFromDatabase();
    expect(await bridge.plans.count(), 3);
    expect(second.plans, hasLength(3));
    second.dispose();
  });

  test('addPlan, updatePlan, deletePlan tersimpan ke database', () async {
    const plan = FocusPlan(
      id: '3001',
      title: 'Plan Baru',
      category: 'Umum',
      focusMinutes: 30,
      totalSessions: 2,
    );
    controller.addPlan(plan);
    controller.updatePlan(plan.copyWith(title: 'Plan Diubah'));
    await bridge.idle;
    expect((await bridge.plans.getById('3001'))!.title, 'Plan Diubah');

    controller.deletePlan('3001');
    await bridge.idle;
    expect(await bridge.plans.getById('3001'), isNull);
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
    expect(await bridge.settings.getBool(SettingKeys.soundEnabled), false);
  });

  test('hook sesi menyimpan sesi, lokasi, dan interupsi dalam satu paket',
      () async {
    final plan = controller.plans.first;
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
    expect(sessions.single.startTime, start);
    expect(sessions.single.focusDurationActual, 25 * 60);
    expect(sessions.single.locationId, isNotNull);
    expect(sessions.single.interruptionCount, 1);

    final interruptions = await db.select(db.focusInterruptions).get();
    expect(interruptions.single.sessionId, sessions.single.id);
    expect(interruptions.single.pausedDuration, 90);
    expect(interruptions.single.reason, 'out_of_range');

    final fresh = TomodoroController(bridge: bridge);
    await fresh.loadFromDatabase();
    expect(fresh.history, hasLength(1));
    expect(fresh.history.single.planTitle, plan.title);
    fresh.dispose();
  });
}
