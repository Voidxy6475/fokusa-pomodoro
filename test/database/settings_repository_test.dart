import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fokusa_pomodoro/database/app_database.dart';
import 'package:fokusa_pomodoro/repositories/settings_repository.dart';

void main() {
  late AppDatabase db;
  late SettingsRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = SettingsRepository(db);
  });
  tearDown(() => db.close());

  test('loadPrefs memakai nilai bawaan saat database kosong', () async {
    final prefs = await repo.loadPrefs();
    expect(prefs.soundEnabled, true);
    expect(prefs.vibrationEnabled, true);
    expect(prefs.autoStartBreak, true);
    expect(prefs.physicalFocusDefault, true);
  });

  test('setBool lalu loadPrefs mengembalikan nilai yang disimpan', () async {
    await repo.setBool(SettingKeys.soundEnabled, false);
    await repo.setBool(SettingKeys.autoStartBreak, false);
    final prefs = await repo.loadPrefs();
    expect(prefs.soundEnabled, false);
    expect(prefs.autoStartBreak, false);
    expect(prefs.vibrationEnabled, true);
  });

  test('menyimpan key yang sama dua kali tidak menambah baris', () async {
    await repo.setString('k', 'a');
    await repo.setString('k', 'b');
    expect(await repo.getString('k'), 'b');
    expect(await db.select(db.appSettings).get(), hasLength(1));
  });
}
