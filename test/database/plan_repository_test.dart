import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fokusa_pomodoro/database/app_database.dart';
import 'package:fokusa_pomodoro/models/focus_plan.dart';
import 'package:fokusa_pomodoro/repositories/plan_repository.dart';

void main() {
  late AppDatabase db;
  late PlanRepository repo;

  const plan = FocusPlan(
    id: '1001',
    title: 'Belajar Drift',
    category: 'Pemrograman',
    notes: 'Tabel dan relasi',
    focusMinutes: 25,
    breakMinutes: 5,
    totalSessions: 3,
    physicalFocusEnabled: false,
    locationName: 'Meja Belajar',
    radiusMeters: 50,
  );

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = PlanRepository(db);
  });
  tearDown(() => db.close());

  test('upsert lalu getById mengembalikan semua field plan', () async {
    await repo.upsert(plan);
    final loaded = await repo.getById('1001');
    expect(loaded, isNotNull);
    expect(loaded!.title, 'Belajar Drift');
    expect(loaded.category, 'Pemrograman');
    expect(loaded.notes, 'Tabel dan relasi');
    expect(loaded.focusMinutes, 25);
    expect(loaded.breakMinutes, 5);
    expect(loaded.totalSessions, 3);
    expect(loaded.physicalFocusEnabled, false);
    expect(loaded.locationName, 'Meja Belajar');
    expect(loaded.radiusMeters, 50);
  });

  test('upsert dengan id sama memperbarui baris, bukan menambah', () async {
    await repo.upsert(plan);
    await repo.upsert(plan.copyWith(title: 'Judul Baru', focusMinutes: 40));
    final all = await repo.getAll();
    expect(all, hasLength(1));
    expect(all.single.title, 'Judul Baru');
    expect(all.single.focusMinutes, 40);
  });

  test('delete menghapus plan', () async {
    await repo.upsert(plan);
    await repo.delete('1001');
    expect(await repo.getAll(), isEmpty);
    expect(await repo.count(), 0);
  });

  test('upsert menolak id non-numerik', () async {
    expect(
      () => repo.upsert(plan.copyWith(id: 'abc')),
      throwsA(isA<ArgumentError>()),
    );
  });
}
