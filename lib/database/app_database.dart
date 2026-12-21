import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    PomodoroPlans,
    FocusSessions,
    FocusLocations,
    FocusInterruptions,
    AppSettings,
  ],
)
class AppDatabase extends _$AppDatabase {
  /// Tanpa argumen: database SQLite di penyimpanan perangkat.
  /// Untuk tes, berikan `NativeDatabase.memory()`.
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? driftDatabase(name: 'fokusa'));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        beforeOpen: (details) async {
          // Wajib agar ON DELETE SET NULL / CASCADE berjalan di SQLite.
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}
