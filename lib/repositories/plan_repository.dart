import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../models/focus_plan.dart';

/// CRUD Pomodoro Plan. `FocusPlan.id` (String) dipetakan ke `pomodoro_plans.id`
/// (INTEGER); UI membuat id dari `millisecondsSinceEpoch` sehingga selalu numerik.
class PlanRepository {
  PlanRepository(this._db);

  final AppDatabase _db;

  Future<List<FocusPlan>> getAll() async {
    final rows = await (_db.select(_db.pomodoroPlans)
          ..orderBy([
            (t) => OrderingTerm.desc(t.createdAt),
            (t) => OrderingTerm.asc(t.id),
          ]))
        .get();
    return rows.map(_toModel).toList();
  }

  Future<FocusPlan?> getById(String id) async {
    final intId = int.tryParse(id);
    if (intId == null) return null;
    final row = await (_db.select(_db.pomodoroPlans)
          ..where((t) => t.id.equals(intId)))
        .getSingleOrNull();
    return row == null ? null : _toModel(row);
  }

  Future<int> count() async {
    final countExp = _db.pomodoroPlans.id.count();
    final row =
        await (_db.selectOnly(_db.pomodoroPlans)..addColumns([countExp])).getSingle();
    return row.read(countExp) ?? 0;
  }

  /// Create jika id belum ada, Update jika sudah ada.
  Future<void> upsert(FocusPlan plan) async {
    final id = int.tryParse(plan.id);
    if (id == null) {
      throw ArgumentError.value(plan.id, 'plan.id', 'harus berupa angka');
    }
    final companion = PomodoroPlansCompanion(
      id: Value(id),
      name: Value(plan.title),
      category: Value(plan.category),
      focusActivity: Value(plan.notes),
      focusDuration: Value(plan.focusMinutes),
      breakDuration: Value(plan.breakMinutes),
      totalSessions: Value(plan.totalSessions),
      physicalFocusEnabled: Value(plan.physicalFocusEnabled),
      locationName: Value(plan.locationName),
      radiusMeters: Value(plan.radiusMeters),
      isCompleted: Value(plan.isCompleted),
      updatedAt: Value(DateTime.now()),
    );
    // createdAt sengaja tidak diisi: default saat insert, tidak berubah saat update.
    await _db.into(_db.pomodoroPlans).insertOnConflictUpdate(companion);
  }

  /// Riwayat sesi tetap ada (plan_id menjadi NULL). Dilakukan di kode, bukan
  /// hanya lewat foreign key, agar tidak bergantung pada pengaturan SQLite.
  Future<void> delete(String id) async {
    final intId = int.tryParse(id);
    if (intId == null) return;
    await _db.transaction(() async {
      await (_db.update(_db.focusSessions)
            ..where((t) => t.planId.equals(intId)))
          .write(const FocusSessionsCompanion(planId: Value<int?>(null)));
      await (_db.delete(_db.pomodoroPlans)..where((t) => t.id.equals(intId)))
          .go();
    });
  }

  FocusPlan _toModel(PomodoroPlan row) => FocusPlan(
        id: row.id.toString(),
        title: row.name,
        category: row.category,
        notes: row.focusActivity,
        focusMinutes: row.focusDuration,
        breakMinutes: row.breakDuration,
        totalSessions: row.totalSessions,
        physicalFocusEnabled: row.physicalFocusEnabled,
        locationName: row.locationName,
        radiusMeters: row.radiusMeters,
        isCompleted: row.isCompleted,
      );
}
