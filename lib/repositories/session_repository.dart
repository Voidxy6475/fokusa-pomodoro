import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../models/session_history.dart';

class InterruptionRecord {
  InterruptionRecord({
    required this.occurredAt,
    required this.reason,
    this.distanceMeters,
    this.pausedSeconds,
  });

  final DateTime occurredAt;
  final String reason;
  final double? distanceMeters;

  /// Diisi saat pengguna kembali ke area fokus (null jika belum diketahui).
  int? pausedSeconds;
}

/// Satu sesi lengkap yang akan disimpan dalam satu transaksi.
class SessionRecord {
  const SessionRecord({
    required this.planId,
    required this.planTitle,
    required this.category,
    required this.startTime,
    required this.endTime,
    required this.focusSeconds,
    required this.breakSeconds,
    required this.sessionsCompleted,
    required this.status,
    this.locationName,
    this.latitude,
    this.longitude,
    this.radiusMeters = 50,
    this.interruptions = const [],
  });

  final String? planId;
  final String planTitle;
  final String category;
  final DateTime startTime;
  final DateTime endTime;
  final int focusSeconds;
  final int breakSeconds;
  final int sessionsCompleted;
  final String status;
  final String? locationName;
  final double? latitude;
  final double? longitude;
  final double radiusMeters;
  final List<InterruptionRecord> interruptions;
}

class FocusStats {
  final int totalFocusMinutes;
  final int totalSessions;
  final int completedSessions;
  final int totalInterruptions;

  const FocusStats({
    required this.totalFocusMinutes,
    required this.totalSessions,
    required this.completedSessions,
    required this.totalInterruptions,
  });
}

class SessionRepository {
  SessionRepository(this._db);

  final AppDatabase _db;

  /// Menyimpan lokasi, sesi, dan interupsi secara atomik. Mengembalikan id sesi.
  Future<int> saveSession(SessionRecord record) {
    return _db.transaction(() async {
      int? locationId;
      if (record.latitude != null && record.longitude != null) {
        locationId = await _db.into(_db.focusLocations).insert(
              FocusLocationsCompanion.insert(
                name: record.locationName ?? '',
                latitude: record.latitude!,
                longitude: record.longitude!,
                radius: Value(record.radiusMeters),
              ),
            );
      }

      // Plan bisa sudah terhapus; hindari pelanggaran foreign key.
      int? planId;
      final parsedPlanId = int.tryParse(record.planId ?? '');
      if (parsedPlanId != null) {
        final plan = await (_db.select(_db.pomodoroPlans)
              ..where((t) => t.id.equals(parsedPlanId)))
            .getSingleOrNull();
        planId = plan?.id;
      }

      final sessionId = await _db.into(_db.focusSessions).insert(
            FocusSessionsCompanion.insert(
              planId: Value(planId),
              locationId: Value(locationId),
              planTitle: record.planTitle,
              category: Value(record.category),
              startTime: record.startTime,
              endTime: Value(record.endTime),
              focusDurationActual: record.focusSeconds,
              breakDurationActual: record.breakSeconds,
              sessionsCompleted: Value(record.sessionsCompleted),
              interruptionCount: Value(record.interruptions.length),
              status: record.status,
            ),
          );

      for (final item in record.interruptions) {
        await _db.into(_db.focusInterruptions).insert(
              FocusInterruptionsCompanion.insert(
                sessionId: sessionId,
                occurredAt: item.occurredAt,
                reason: item.reason,
                pausedDuration: Value(item.pausedSeconds),
                distanceMeters: Value(item.distanceMeters),
              ),
            );
      }
      return sessionId;
    });
  }

  /// Riwayat untuk layar History, terbaru lebih dulu.
  Future<List<SessionHistory>> getHistory({int? limit}) async {
    final query = _db.select(_db.focusSessions)
      ..orderBy([
        (t) => OrderingTerm.desc(t.startTime),
        (t) => OrderingTerm.desc(t.id),
      ]);
    if (limit != null) query.limit(limit);
    final rows = await query.get();
    return rows.map(_toHistory).toList();
  }

  /// Menghapus sesi beserta interupsinya dalam satu transaksi.
  Future<void> deleteSession(int id) {
    return _db.transaction(() async {
      await (_db.delete(_db.focusInterruptions)
            ..where((t) => t.sessionId.equals(id)))
          .go();
      await (_db.delete(_db.focusSessions)..where((t) => t.id.equals(id))).go();
    });
  }

  Future<List<FocusInterruption>> getInterruptions(int sessionId) {
    return (_db.select(_db.focusInterruptions)
          ..where((t) => t.sessionId.equals(sessionId))
          ..orderBy([(t) => OrderingTerm.asc(t.occurredAt)]))
        .get();
  }

  Future<FocusStats> getStats() async {
    final t = _db.focusSessions;
    final seconds = t.focusDurationActual.sum();
    final total = t.id.count();
    final completed = t.id.count(filter: t.status.equals('Selesai'));
    final interruptions = t.interruptionCount.sum();
    final row = await (_db.selectOnly(t)
          ..addColumns([seconds, total, completed, interruptions]))
        .getSingle();
    return FocusStats(
      totalFocusMinutes: ((row.read(seconds) ?? 0) / 60).round(),
      totalSessions: row.read(total) ?? 0,
      completedSessions: row.read(completed) ?? 0,
      totalInterruptions: row.read(interruptions) ?? 0,
    );
  }

  /// Menit fokus 7 hari terakhir: indeks 0 = 6 hari lalu, indeks 6 = hari ini.
  Future<List<int>> weeklyFocusMinutes({DateTime? now}) async {
    final current = now ?? DateTime.now();
    final windowStart = DateTime(current.year, current.month, current.day - 6);
    final rows = await (_db.select(_db.focusSessions)
          ..where((t) => t.startTime.isBiggerOrEqualValue(windowStart)))
        .get();

    final seconds = List<int>.filled(7, 0);
    for (final row in rows) {
      final day = row.endTime ?? row.startTime;
      final index = DateTime.utc(day.year, day.month, day.day)
          .difference(
              DateTime.utc(windowStart.year, windowStart.month, windowStart.day))
          .inDays;
      if (index >= 0 && index < 7) seconds[index] += row.focusDurationActual;
    }
    return seconds.map((s) => (s / 60).round()).toList();
  }

  SessionHistory _toHistory(FocusSession row) {
    final minutes = (row.focusDurationActual / 60).round();
    return SessionHistory(
      id: row.id.toString(),
      planTitle: row.planTitle,
      category: row.category,
      durationMinutes: minutes > 0 ? minutes : 1,
      sessionsCompleted: row.sessionsCompleted,
      completedAt: row.endTime ?? row.startTime,
      status: row.status,
      physicalFocusVerified: row.locationId != null && row.interruptionCount == 0,
    );
  }
}
