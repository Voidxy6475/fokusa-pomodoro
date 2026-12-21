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
      : super(executor ?? _openDefault());

  static QueryExecutor _openDefault() => driftDatabase(
        name: 'fokusa',
        native: DriftNativeOptions(
          // Aktif sejak koneksi dibuka (pragma ini diabaikan di dalam transaksi).
          setup: (raw) => raw.execute('PRAGMA foreign_keys = ON'),
        ),
      );

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        beforeOpen: (details) async {
          // Cadangan; aktivasi utama ada di `setup` koneksi.
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}
