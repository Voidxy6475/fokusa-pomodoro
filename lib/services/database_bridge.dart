import 'package:flutter/foundation.dart';

import '../controllers/tomodoro_controller.dart';
import '../database/app_database.dart';
import '../models/focus_plan.dart';
import '../repositories/plan_repository.dart';
import '../repositories/session_repository.dart';
import '../repositories/settings_repository.dart';

/// Penghubung antara controller (Anggota 1 & 2) dan database (Anggota 3).
///
/// - Menyimpan akses ke semua repository.
/// - Memasang diri ke hook controller: data sesi, lokasi, dan interupsi
///   dikumpulkan di memori lalu disimpan dalam satu transaksi saat sesi selesai.
/// - Semua penulisan dijalankan berurutan lewat [enqueue] agar urutan operasi
///   terjaga dan UI tidak menunggu database.
class DatabaseBridge {
  DatabaseBridge(this.database)
      : plans = PlanRepository(database),
        sessions = SessionRepository(database),
        settings = SettingsRepository(database);

  final AppDatabase database;
  final PlanRepository plans;
  final SessionRepository sessions;
  final SettingsRepository settings;

  /// Dipanggil setelah sesi berhasil tersimpan (untuk menyegarkan statistik).
  Future<void> Function()? onSaved;

  _SessionDraft? _draft;
  Future<void> _tail = Future<void>.value();

  /// Selesai ketika semua operasi yang sudah diantrekan selesai.
  Future<void> get idle => _tail;

  void enqueue(Future<void> Function() action) {
    _tail = _tail.then((_) => action()).catchError((Object e, StackTrace s) {
      debugPrint('Database error: $e');
    });
  }

  /// Versi awal aplikasi pernah mengisi 3 plan contoh (id 1-3). Hapus sekali
  /// saja agar yang tampil hanya data milik pengguna. Riwayat tetap utuh.
  Future<void> purgeSamplePlansOnce() async {
    if (await settings.getBool(SettingKeys.samplePlansPurged) == true) return;
    const samples = {
      '1': 'Belajar Flutter',
      '2': 'Latihan Dart',
      '3': 'Desain UI/UX',
    };
    for (final entry in samples.entries) {
      final plan = await plans.getById(entry.key);
      if (plan != null && plan.title == entry.value) {
        await plans.delete(entry.key);
      }
    }
    await settings.setBool(SettingKeys.samplePlansPurged, true);
  }

  void attach(TomodoroController controller) {
    controller.onSessionStarted = (plan, startTime) {
      _draft = _SessionDraft(startTime);
    };

    controller.onFocusLocationCaptured = (lat, lng, timestamp) {
      _draft?.latitude = lat;
      _draft?.longitude = lng;
    };

    controller.onInterruptionStarted =
        (startTime, distanceMeters, lat, lng, reason) {
      _draft?.interruptions.add(InterruptionRecord(
        occurredAt: startTime,
        reason: reason,
        distanceMeters: distanceMeters,
      ));
    };

    controller.onInterruptionEnded = (returnTime, duration) {
      final draft = _draft;
      if (draft == null || draft.interruptions.isEmpty) return;
      final last = draft.interruptions.last;
      last.pausedSeconds ??= duration.inSeconds;
    };

    controller.onSessionCompleted = ({
      required FocusPlan plan,
      required Duration actualFocusDuration,
      required Duration actualBreakDuration,
      required int interruptionCount,
      required int sessionsCompleted,
      required String status,
    }) {
      final draft = _draft;
      _draft = null;
      final endTime = DateTime.now();
      final record = SessionRecord(
        planId: plan.id,
        planTitle: plan.title,
        category: plan.category,
        startTime: draft?.startTime ??
            endTime.subtract(actualFocusDuration + actualBreakDuration),
        endTime: endTime,
        focusSeconds: actualFocusDuration.inSeconds,
        breakSeconds: actualBreakDuration.inSeconds,
        sessionsCompleted: sessionsCompleted,
        status: status,
        locationName: plan.locationName,
        latitude: draft?.latitude,
        longitude: draft?.longitude,
        radiusMeters: plan.radiusMeters.toDouble(),
        interruptions: draft?.interruptions ?? const [],
      );
      enqueue(() async {
        await sessions.saveSession(record);
        await onSaved?.call();
      });
    };
  }
}

class _SessionDraft {
  _SessionDraft(this.startTime);

  final DateTime startTime;
  double? latitude;
  double? longitude;
  final List<InterruptionRecord> interruptions = [];
}
