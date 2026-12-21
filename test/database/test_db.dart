import 'package:drift/native.dart';
import 'package:fokusa_pomodoro/database/app_database.dart';

/// Database SQLite di memori dengan foreign key aktif (sama seperti aplikasi).
AppDatabase createTestDatabase() => AppDatabase(
      NativeDatabase.memory(
        setup: (raw) => raw.execute('PRAGMA foreign_keys = ON'),
      ),
    );
