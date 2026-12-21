import 'package:flutter_test/flutter_test.dart';
import 'package:fokusa_pomodoro/database/app_database.dart';
import 'package:fokusa_pomodoro/models/focus_plan.dart';
import 'package:fokusa_pomodoro/repositories/plan_repository.dart';
import 'package:fokusa_pomodoro/repositories/session_repository.dart';

import 'test_db.dart';

void main() {
  late AppDatabase db;
  late SessionRepository sessions;
  late PlanRepository plans;

  const plan = FocusPlan(
    id: '2001',
    title: 'Latihan Dart',
    category: 'Coding',
    focusMinutes: 25,
    totalSessions: 2,
  );

  SessionRecord record({
    String? planId = '2001',
    DateTime? end,
    int focusSeconds = 1500,
    String status = 'Selesai',
    bool withLocation = true,
    List<InterruptionRecord>? interruptions,
  }) {
    final endTime = end ?? DateTime(2026, 12, 21, 10);
    return SessionRecord(
      planId: planId,
      planTitle: 'Latihan Dart',
      category: 'Coding',
      startTime: endTime.subtract(Duration(seconds: focusSeconds)),
      endTime: endTime,
      focusSeconds: focusSeconds,
      breakSeconds: 300,
      sessionsCompleted: 1,
      status: status,
      locationName: 'Perpustakaan',
      latitude: withLocation ? -8.65 : null,
      longitude: withLocation ? 115.21 : null,
      interruptions: interruptions ?? const [],
    );
  }

  setUp(() async {
    db = createTestDatabase();
    sessions = SessionRepository(db);
    plans = PlanRepository(db);
    await plans.upsert(plan);
  });
  tearDown(() => db.close());

  test('saveSession menyimpan sesi, lokasi, dan interupsi yang konsisten',
      () async {
    final id = await sessions.saveSession(record(interruptions: [
      InterruptionRecord(
        occurredAt: DateTime(2026, 12, 21, 9, 30),
        reason: 'out_of_range',
        distanceMeters: 72.5,
        pausedSeconds: 90,
      ),
      InterruptionRecord(
        occurredAt: DateTime(2026, 12, 21, 9, 40),
        reason: 'gps_disabled',
      ),
    ]));

    final session = await (db.select(db.focusSessions)
          ..where((t) => t.id.equals(id)))
        .getSingle();
    expect(session.planId, 2001);
    expect(session.focusDurationActual, 1500);
    expect(session.breakDurationActual, 300);
    expect(session.interruptionCount, 2);

    final interruptions = await sessions.getInterruptions(id);
    expect(interruptions, hasLength(session.interruptionCount));
    expect(interruptions.first.reason, 'out_of_range');
    expect(interruptions.first.pausedDuration, 90);
    expect(interruptions.last.pausedDuration, isNull);

    final location = await (db.select(db.focusLocations)
          ..where((t) => t.id.equals(session.locationId!)))
        .getSingle();
    expect(location.latitude, -8.65);
    expect(location.radius, 50);
  });

  test('diagnostik: PRAGMA foreign_keys aktif pada koneksi', () async {
    final row = await db.customSelect('PRAGMA foreign_keys').getSingle();
    expect(row.data.values.first, 1);
  });

  test('sesi tanpa lokasi tidak membuat baris focus_locations', () async {
    await sessions.saveSession(record(withLocation: false));
    expect(await db.select(db.focusLocations).get(), isEmpty);
  });

  test('menghapus plan mempertahankan riwayat dengan plan_id NULL', () async {
    final id = await sessions.saveSession(record());
    await plans.delete('2001');
    final row = await (db.select(db.focusSessions)
          ..where((t) => t.id.equals(id)))
        .getSingle();
    expect(row.planId, isNull);
    expect(row.planTitle, 'Latihan Dart');
  });

  test('plan yang tidak ada di database tidak melanggar foreign key',
      () async {
    final id = await sessions.saveSession(record(planId: '999999'));
    final row = await (db.select(db.focusSessions)
          ..where((t) => t.id.equals(id)))
        .getSingle();
    expect(row.planId, isNull);
  });

  test('menghapus sesi ikut menghapus interupsinya (cascade)', () async {
    final id = await sessions.saveSession(record(interruptions: [
      InterruptionRecord(
          occurredAt: DateTime(2026, 12, 21, 9, 30), reason: 'out_of_range'),
    ]));
    await sessions.deleteSession(id);
    expect(await db.select(db.focusSessions).get(), isEmpty);
    expect(await db.select(db.focusInterruptions).get(), isEmpty);
  });

  test('getHistory memetakan ke SessionHistory dan mengurutkan terbaru dulu',
      () async {
    await sessions.saveSession(record(end: DateTime(2026, 12, 20, 10)));
    await sessions.saveSession(record(
      end: DateTime(2026, 12, 21, 10),
      interruptions: [
        InterruptionRecord(
            occurredAt: DateTime(2026, 12, 21, 9, 30), reason: 'out_of_range'),
      ],
    ));
    final history = await sessions.getHistory();
    expect(history, hasLength(2));
    expect(history.first.completedAt, DateTime(2026, 12, 21, 10));
    expect(history.first.durationMinutes, 25);
    expect(history.first.physicalFocusVerified, false);
    expect(history.last.physicalFocusVerified, true);
  });

  test('getStats menjumlahkan menit fokus, sesi selesai, dan interupsi',
      () async {
    await sessions.saveSession(record(focusSeconds: 1500));
    await sessions.saveSession(record(
      focusSeconds: 600,
      status: 'Dihentikan',
      interruptions: [
        InterruptionRecord(
            occurredAt: DateTime(2026, 12, 21, 9, 30), reason: 'out_of_range'),
      ],
    ));
    final stats = await sessions.getStats();
    expect(stats.totalFocusMinutes, 35);
    expect(stats.totalSessions, 2);
    expect(stats.completedSessions, 1);
    expect(stats.totalInterruptions, 1);
  });

  test('weeklyFocusMinutes mengelompokkan per hari, indeks 6 = hari ini',
      () async {
    final now = DateTime(2026, 12, 21, 12);
    await sessions.saveSession(record(end: DateTime(2026, 12, 21, 10)));
    await sessions.saveSession(
        record(end: DateTime(2026, 12, 21, 11), focusSeconds: 600));
    await sessions.saveSession(record(end: DateTime(2026, 12, 15, 10)));
    await sessions.saveSession(record(end: DateTime(2026, 12, 10, 10)));
    final weekly = await sessions.weeklyFocusMinutes(now: now);
    expect(weekly, hasLength(7));
    expect(weekly[6], 35);
    expect(weekly[0], 25);
    expect(weekly.sublist(1, 6), everyElement(0));
  });
}
