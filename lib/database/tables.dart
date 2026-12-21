import 'package:drift/drift.dart';

/// Rencana Pomodoro yang dapat dipakai berulang kali (tabel `pomodoro_plans`).
///
/// Durasi rencana disimpan dalam MENIT. `focus_activity` menyimpan catatan
/// aktivitas fokus (`FocusPlan.notes`). Kolom `category`, `total_sessions`,
/// `physical_focus_enabled`, `location_name`, `radius_meters`, dan
/// `is_completed` ditambahkan agar sesuai dengan kebutuhan UI.
class PomodoroPlans extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get category => text().withDefault(const Constant(''))();
  TextColumn get focusActivity => text().withDefault(const Constant(''))();
  IntColumn get focusDuration => integer()();
  TextColumn get breakActivity => text().withDefault(const Constant(''))();
  IntColumn get breakDuration => integer()();
  IntColumn get totalSessions => integer().withDefault(const Constant(1))();
  BoolColumn get physicalFocusEnabled =>
      boolean().withDefault(const Constant(true))();
  TextColumn get locationName => text().withDefault(const Constant(''))();
  IntColumn get radiusMeters => integer().withDefault(const Constant(50))();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

/// Titik pusat area fokus (tabel `focus_locations`). Radius dalam METER.
class FocusLocations extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  RealColumn get radius => real().withDefault(const Constant(50.0))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Pelaksanaan satu sesi Pomodoro (tabel `focus_sessions`).
///
/// Durasi aktual disimpan dalam DETIK. `plan_title` dan `category` adalah
/// salinan agar riwayat tetap utuh walau plan dihapus (`plan_id` menjadi NULL).
/// `status` memakai nilai yang sama dengan UI: 'Selesai' atau 'Dihentikan'.
class FocusSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get planId => integer()
      .nullable()
      .references(PomodoroPlans, #id, onDelete: KeyAction.setNull)();
  IntColumn get locationId => integer()
      .nullable()
      .references(FocusLocations, #id, onDelete: KeyAction.setNull)();
  TextColumn get planTitle => text()();
  TextColumn get category => text().withDefault(const Constant(''))();
  DateTimeColumn get startTime => dateTime()();
  DateTimeColumn get endTime => dateTime().nullable()();
  IntColumn get focusDurationActual => integer()();
  IntColumn get breakDurationActual => integer()();
  IntColumn get sessionsCompleted => integer().withDefault(const Constant(1))();
  IntColumn get interruptionCount => integer().withDefault(const Constant(0))();
  TextColumn get status => text()();
}

/// Kejadian sesi dijeda karena keluar radius / GPS mati
/// (tabel `focus_interruptions`).
class FocusInterruptions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get sessionId =>
      integer().references(FocusSessions, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get occurredAt => dateTime()();
  TextColumn get reason => text()();
  IntColumn get pausedDuration => integer().nullable()();
  RealColumn get distanceMeters => real().nullable()();
}

/// Preferensi aplikasi berbentuk key-value (tabel `app_settings`).
class AppSettings extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get settingKey => text().unique()();
  TextColumn get settingValue => text()();
}
