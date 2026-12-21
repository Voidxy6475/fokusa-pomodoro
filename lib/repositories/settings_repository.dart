import 'package:drift/drift.dart';

import '../database/app_database.dart';

class SettingKeys {
  static const soundEnabled = 'sound_enabled';
  static const vibrationEnabled = 'vibration_enabled';
  static const autoStartBreak = 'auto_start_break';
  static const physicalFocusDefault = 'physical_focus_default';
  static const defaultPlansSeeded = 'default_plans_seeded';

  const SettingKeys._();
}

class AppPrefs {
  final bool soundEnabled;
  final bool vibrationEnabled;
  final bool autoStartBreak;
  final bool physicalFocusDefault;

  const AppPrefs({
    this.soundEnabled = true,
    this.vibrationEnabled = true,
    this.autoStartBreak = true,
    this.physicalFocusDefault = true,
  });
}

class SettingsRepository {
  SettingsRepository(this._db);

  final AppDatabase _db;

  Future<String?> getString(String key) async {
    final row = await (_db.select(_db.appSettings)
          ..where((t) => t.settingKey.equals(key)))
        .getSingleOrNull();
    return row?.settingValue;
  }

  Future<void> setString(String key, String value) async {
    final entry = AppSettingsCompanion(
      settingKey: Value(key),
      settingValue: Value(value),
    );
    await _db.into(_db.appSettings).insert(
          entry,
          onConflict: DoUpdate(
            (_) => AppSettingsCompanion(settingValue: Value(value)),
            target: [_db.appSettings.settingKey],
          ),
        );
  }

  Future<bool?> getBool(String key) async {
    final value = await getString(key);
    if (value == null) return null;
    return value == 'true';
  }

  Future<void> setBool(String key, bool value) =>
      setString(key, value ? 'true' : 'false');

  Future<AppPrefs> loadPrefs() async {
    const defaults = AppPrefs();
    return AppPrefs(
      soundEnabled:
          await getBool(SettingKeys.soundEnabled) ?? defaults.soundEnabled,
      vibrationEnabled: await getBool(SettingKeys.vibrationEnabled) ??
          defaults.vibrationEnabled,
      autoStartBreak:
          await getBool(SettingKeys.autoStartBreak) ?? defaults.autoStartBreak,
      physicalFocusDefault: await getBool(SettingKeys.physicalFocusDefault) ??
          defaults.physicalFocusDefault,
    );
  }
}
