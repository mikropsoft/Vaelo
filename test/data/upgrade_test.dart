import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/database/app_database.dart';
import 'package:vaelo/core/database/migrations.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/features/finance/domain/finance.dart';
import 'package:vaelo/features/goals/domain/goal.dart';
import 'package:vaelo/features/habits/domain/habit.dart';
import 'package:vaelo/features/statistics/domain/data_snapshot.dart';

import '../support/test_vault.dart';

/// The files in test/fixtures were written by Vaelo 1.0.0, 1.1.0, 1.2.0 and
/// 1.3.0.
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final backup = File('test/fixtures/backup_v1.json').readAsStringSync();

  Map<String, int> rowsOf(String json) => {
    for (final MapEntry(:key, :value)
        in ((jsonDecode(json) as Map<String, dynamic>)['tables'] as Map<String, dynamic>)
            .entries)
      key: (value as List<dynamic>).length,
  };

  void expectOldData(DataSnapshot data, {List<String> income = const []}) {
    expect(data.tasks.length, greaterThan(50));
    expect(data.subscriptions, isNotEmpty);
    expect(
      data.subscriptions.where((s) => s.kind == EntryKind.income).map((s) => s.name),
      income,
    );
    final weight = data.goals.singleWhere((g) => g.goal.title == 'Weigh 80 kg');
    expect(weight.goal.tracking, GoalTracking.value);
    expect(weight.values.last.value, 95);
  }

  test('every schema change also reaches old backups', () {
    expect(backupSteps.keys, migrationSteps.keys);
    expect(migrationSteps.keys.last, AppDatabase.currentSchema);
  });

  test('a backup of version 1.0.0 is restored completely', () async {
    final v = TestVault();
    await v.backup.restore(backup);
    final restored = rowsOf(await v.backup.export());
    for (final MapEntry(key: table, value: rows) in rowsOf(backup).entries) {
      expect(restored[table], rows, reason: table);
    }
    expect((await v.settings.load()).displayName, 'Ada');
    expectOldData(await v.snapshot());
  });

  test('a database of version 1.0.0 is brought up to date', () async {
    final folder = Directory.systemTemp.createTempSync('vaelo_upgrade');
    addTearDown(() => folder.deleteSync(recursive: true));
    final file = File('test/fixtures/vaelo_v1.bin').copySync('${folder.path}/vaelo.db');
    final v = TestVault(DateTime(2026, 3, 11, 9, 30), NativeDatabase(file));
    final counts = rowsOf(await v.backup.export());
    for (final MapEntry(key: table, value: rows) in rowsOf(backup).entries) {
      expect(counts[table], rows, reason: table);
    }
    expectOldData(await v.snapshot());
    // A fresh database and an upgraded one accept the same new things.
    final goal = (await v.snapshot()).goals.first.goal;
    await v.db.customStatement('UPDATE habits SET goal_id = ${goal.id}');
    expect((await v.habits.watchHabits().first).every((h) => h.goalId == goal.id), isTrue);
    await v.db.close();
  });

  group('data of version 1.1.0', () {
    final backup2 = File('test/fixtures/backup_v2.json').readAsStringSync();

    Future<void> expectEverything(TestVault v) async {
      final data = await v.snapshot();
      expectOldData(data);
      final water = data.habitProgress.singleWhere(
        (h) => h.habit.name == 'Water' && h.habit.targetCount == 6,
      );
      expect(water.habit.unit, isEmpty);
      expect(water.countOn(Day(2026, 3, 10)), 5);
      expect(water.pauses, isNotEmpty);
      expect(water.targetOn(water.habit.startDay), 8, reason: 'its history');
      final pottery = data.events.singleWhere((e) => e.title == 'Pottery');
      expect(pottery.skippedDays, {Day(2026, 3, 16)});
      expect(pottery.untilDay, Day(2026, 6, 29));
      // What was thrown away before the upgrade still comes back.
      for (final item in await v.trash.watchAll().first) {
        await v.trash.restore(item.id);
      }
      final after = await v.snapshot();
      expect(after.tasks.map((t) => t.task.title), contains('Thrown away'));
      expect(after.habits.map((h) => h.name), contains('Old habit'));
    }

    test('is restored completely from a backup', () async {
      final v = TestVault();
      await v.backup.restore(backup2);
      final restored = rowsOf(await v.backup.export());
      for (final MapEntry(key: table, value: rows) in rowsOf(backup2).entries) {
        expect(restored[table], rows, reason: table);
      }
      await expectEverything(v);
    });

    test('is brought up to date in place', () async {
      final folder = Directory.systemTemp.createTempSync('vaelo_upgrade');
      addTearDown(() => folder.deleteSync(recursive: true));
      final file = File('test/fixtures/vaelo_v2.bin').copySync('${folder.path}/vaelo.db');
      final v = TestVault(DateTime(2026, 3, 11, 9, 30), NativeDatabase(file));
      final counts = rowsOf(await v.backup.export());
      for (final MapEntry(key: table, value: rows) in rowsOf(backup2).entries) {
        expect(counts[table], rows, reason: table);
      }
      await expectEverything(v);
      await v.db.close();
    });
  });

  group('data of version 1.2.0', () {
    final backup3 = File('test/fixtures/backup_v3.json').readAsStringSync();

    Future<void> expectEverything(TestVault v) async {
      expectOldData(await v.snapshot(), income: ['Salary']);
      for (final item in await v.trash.watchAll().first) {
        await v.trash.restore(item.id);
      }
      final data = await v.snapshot();
      // It counted in cents, and now everything is in thousandths.
      int amount(String text) => data.entries.singleWhere((e) => e.description == text).amount;
      expect(amount('Lamp'), 12990);
      expect(amount('Lost receipt'), 4500, reason: 'also what was in the trash');
      final salary = data.subscriptions.singleWhere((s) => s.name == 'Salary');
      expect((salary.kind, salary.amount), (EntryKind.income, 2500000));
      expect(data.budgets.singleWhere((b) => b.categoryId == null).amount, 900000);
      final choir = data.events.singleWhere((e) => e.title == 'Choir');
      expect(choir.skippedDays, {Day(2026, 3, 19)});
      final rent = data.tasks.singleWhere((t) => t.task.title == 'Rent').task;
      expect(rent.recurrence!.next(rent.dueDay!), Day(2026, 4, 30));
      expect((rent.untilDay, rent.timesLeft), (null, null));
    }

    test('is restored completely from a backup', () async {
      final v = TestVault();
      await v.backup.restore(backup3);
      final restored = rowsOf(await v.backup.export());
      for (final MapEntry(key: table, value: rows) in rowsOf(backup3).entries) {
        expect(restored[table], rows, reason: table);
      }
      await expectEverything(v);
    });

    test('is brought up to date in place', () async {
      final folder = Directory.systemTemp.createTempSync('vaelo_upgrade');
      addTearDown(() => folder.deleteSync(recursive: true));
      final file = File('test/fixtures/vaelo_v3.bin').copySync('${folder.path}/vaelo.db');
      final v = TestVault(DateTime(2026, 3, 11, 9, 30), NativeDatabase(file));
      final counts = rowsOf(await v.backup.export());
      for (final MapEntry(key: table, value: rows) in rowsOf(backup3).entries) {
        expect(counts[table], rows, reason: table);
      }
      await expectEverything(v);
      await v.db.close();
    });
  });

  group('data of version 1.3.0', () {
    final backup4 = File('test/fixtures/backup_v4.json').readAsStringSync();

    Future<void> expectEverything(TestVault v) async {
      expectOldData(await v.snapshot(), income: ['Salary']);
      for (final item in await v.trash.watchAll().first) {
        await v.trash.restore(item.id);
      }
      final data = await v.snapshot();
      int amount(String text) => data.entries.singleWhere((e) => e.description == text).amount;
      expect((amount('Lamp'), amount('Saffron')), (12990, 4125));
      expect(amount('Torn receipt'), 7255, reason: 'it was in the trash');
      expect(data.entries.map((e) => e.accountId).toSet(), {null});
      final lemon = data.tasks.where((t) => t.task.title == 'Water the lemon tree');
      expect(lemon.map((t) => (t.task.isDone, t.task.timesLeft)), {(true, 6), (false, 5)});
      expect(lemon.map((t) => t.task.reminders.join()).toSet(), {'60'});
      final course = data.tasks.singleWhere((t) => t.task.title == 'Pay the course').task;
      expect(course.untilDay, Day(2026, 9, 20));
      final desk = data.habits.singleWhere((h) => h.name == 'Clean the desk');
      expect((desk.schedule, desk.focusMinutes), (const HabitSchedule.everyDays(3), false));
      expect(data.notes.expand((n) => n.photos), isEmpty);
    }

    test('is restored completely from a backup', () async {
      final v = TestVault();
      await v.backup.restore(backup4);
      final restored = rowsOf(await v.backup.export());
      for (final MapEntry(key: table, value: rows) in rowsOf(backup4).entries) {
        expect(restored[table], rows, reason: table);
      }
      await expectEverything(v);
    });

    test('is brought up to date in place', () async {
      final folder = Directory.systemTemp.createTempSync('vaelo_upgrade');
      addTearDown(() => folder.deleteSync(recursive: true));
      final file = File('test/fixtures/vaelo_v4.bin').copySync('${folder.path}/vaelo.db');
      final v = TestVault(DateTime(2026, 3, 11, 9, 30), NativeDatabase(file));
      final counts = rowsOf(await v.backup.export());
      for (final MapEntry(key: table, value: rows) in rowsOf(backup4).entries) {
        expect(counts[table], rows, reason: table);
      }
      await expectEverything(v);
      await v.db.close();
    });
  });

  test('a restore never makes the lock weaker', () async {
    final v = TestVault();
    final open = await v.backup.export();
    await v.settings.save(
      (await v.settings.load()).copyWith(appLock: true, lockAfterSeconds: 0, hideContent: true),
    );
    await v.backup.restore(open);
    var settings = await v.settings.load();
    expect(
      (settings.appLock, settings.lockAfterSeconds, settings.hideContent),
      (true, 0, true),
    );

    // A locked backup locks an open app, as it always did.
    final locked = await v.backup.export();
    await v.settings.save(settings.copyWith(appLock: false, hideContent: false));
    await v.backup.restore(locked);
    settings = await v.settings.load();
    expect(settings.appLock, isTrue);
  });

  test('numbers of deleted things are not given out again after a restore', () async {
    final v = TestVault();
    await v.backup.restore(backup);
    final last = (await v.snapshot()).tasks.map((t) => t.id).reduce((a, b) => a > b ? a : b);
    await v.tasks.delete(last);
    final copy = await v.backup.export();
    final other = TestVault();
    await other.backup.restore(copy);
    final fresh = await other.db
        .customSelect("SELECT seq FROM sqlite_sequence WHERE name = 'tasks'")
        .getSingle();
    expect(fresh.read<int>('seq'), greaterThanOrEqualTo(last));
  });

  test('a restore can be undone until its safety copy is dropped', () async {
    final v = TestVault();
    await v.settings.save((await v.settings.load()).copyWith(displayName: 'Before'));
    expect(await v.backup.watchSafetyCopy().first, isNull);
    await v.backup.restore(backup);
    expect(Day.of((await v.backup.watchSafetyCopy().first)!.toLocal()), v.today);

    await v.backup.undoRestore();
    expect((await v.settings.load()).displayName, 'Before');
    expect((await v.snapshot()).tasks, isEmpty);
    await v.backup.undoRestore();
    expect((await v.settings.load()).displayName, 'Ada', reason: 'the undo can be undone');

    v.now = v.now.add(const Duration(days: 29));
    await v.backup.dropOldSafetyCopy();
    expect(await v.backup.watchSafetyCopy().first, isNotNull);
    v.now = v.now.add(const Duration(days: 2));
    await v.backup.dropOldSafetyCopy();
    expect(await v.backup.watchSafetyCopy().first, isNull);
  });
}
