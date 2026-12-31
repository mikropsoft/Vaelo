import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:vaelo/core/database/app_database.dart';
import 'package:vaelo/core/database/backup_service.dart';
import 'package:vaelo/core/database/migrations.dart';
import 'package:vaelo/core/database/open_database.dart';
import 'package:vaelo/core/domain/failures.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/l10n/l10n.dart';
import 'package:vaelo/features/categories/domain/category.dart';
import 'package:vaelo/features/habits/domain/habit.dart';
import 'package:vaelo/features/onboarding/data/sample_data.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';
import 'package:vaelo/features/tasks/domain/task.dart';

import '../support/test_vault.dart';

void main() {
  Future<Map<String, int>> counts(TestVault v) async => {
    for (final table in v.db.allTables)
      table.actualTableName:
          (await v.db
                  .customSelect('SELECT count(*) AS n FROM "${table.actualTableName}"')
                  .getSingle())
              .read<int>('n'),
  };

  Matcher backupProblem(BackupProblem problem) =>
      throwsA(isA<BackupFailure>().having((f) => f.problem, 'problem', problem));

  test('a backup brings back every row, even after deleting everything', () async {
    final v = TestVault();
    await SampleData(v.db, lookupAppLocalizations(const Locale('en')), v.now).load();
    await v.settings.save(
      AppSettings().having(Setting.onboarded, true).having(Setting.displayName, 'Ada'),
    );
    final before = await counts(v);
    final json = await v.backup.exportText();
    expect(before['tasks'], greaterThan(50));

    await v.backup.eraseAll();
    expect((await counts(v))['tasks'], 0);
    expect((await v.settings.load()).onboarded, isFalse);
    expect(await v.categories.watchAll().first, isNotEmpty);

    await v.backup.restoreText(json);
    expect(await counts(v), before);
    expect((await v.settings.load()).displayName, 'Ada');
    Object? tables(String raw) => (jsonDecode(raw) as Map<String, dynamic>)['tables'];
    expect(tables(await v.backup.exportText()), tables(json));
  });

  test('a backup of many years is read beside the screen and comes back whole', () async {
    final v = TestVault();
    final words = 'What was done and what comes next. ' * 20;
    await v.db.batch((b) {
      for (var i = 0; i < 1500; i++) {
        b.insert(
          v.db.tasks,
          TasksCompanion.insert(
            title: 'Task $i',
            description: words,
            priority: TaskPriority.none,
            sortOrder: i.toDouble(),
            createdAt: v.now,
            updatedAt: v.now,
          ),
        );
      }
    });
    await v.settings.save(AppSettings().having(Setting.onboarded, true));
    final json = await v.backup.exportText();
    expect(json.length, greaterThan(1 << 20));

    final content = await BackupService.read(utf8.encode(json));
    expect(content.day, v.today);
    expect(content.rows, greaterThan(1500));
    await v.tasks.deleteAll([1, 2, 3]);
    await v.backup.replaceWith(content);
    expect(await v.tasks.watchAll().first, hasLength(1500));
    await v.backup.undoRestore();
    expect(await v.tasks.watchAll().first, hasLength(1497));

    // What is wrong with a large file is told the same way.
    final cut = json.substring(0, json.length - 10);
    await expectLater(readText(cut), backupProblem(BackupProblem.notJson));
    await expectLater(
      BackupService.read(Uint8List(1 << 20)..fillRange(0, 1 << 20, 0xFF)),
      backupProblem(BackupProblem.notJson),
    );
  });

  test('a damaged backup changes nothing', () async {
    final v = TestVault();
    await v.tasks.save(const TaskDraft(title: 'Keep me'));
    final good = jsonDecode(await v.backup.exportText()) as Map<String, dynamic>;

    await expectLater(v.backup.restoreText('not json'), backupProblem(BackupProblem.notJson));
    await expectLater(v.backup.restoreText('{"a":1}'), backupProblem(BackupProblem.notVaelo));
    await expectLater(
      v.backup.restoreText(jsonEncode({...good, 'format': 99})),
      backupProblem(BackupProblem.newerVersion),
    );
    final tables = Map<String, dynamic>.of(good['tables'] as Map<String, dynamic>);
    tables['subtasks'] = [
      {'id': 1, 'task_id': 777, 'title': 'lost', 'done': 0, 'sort_order': 0},
    ];
    await expectLater(
      v.backup.restoreText(jsonEncode({...good, 'tables': tables})),
      backupProblem(BackupProblem.corrupted),
    );
    final habit = await v.habits.save(
      HabitDraft(name: 'Read', hue: Hue.leaf, icon: 'book', startDay: v.today),
    );
    await v.db.customStatement('UPDATE habits SET target_count = 0 WHERE id = $habit');
    final endless = await v.backup.exportText();
    await v.habits.delete(habit);
    await expectLater(v.backup.restoreText(endless), backupProblem(BackupProblem.corrupted));
    expect((await v.tasks.watchAll().first).single.task.title, 'Keep me');
    expect(await v.habits.watchHabits().first, isEmpty);
  });

  test('sample data speaks every language and counts in any currency', () async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    for (final (code, currency) in [('ja', 'JPY'), ('ar', 'EGP'), ('vi', 'VND')]) {
      final v = TestVault();
      final l10n = lookupAppLocalizations(parseLocale(code));
      await SampleData(v.db, l10n, v.now, currency: currency).load();
      final data = await v.snapshot();
      expect(data.tasks.map((t) => t.task.title), isNot(anyElement(contains('null'))));
      expect(data.entries, isNotEmpty);
      if (currency != 'EGP') {
        // Yen and dong have no smaller coins.
        expect(data.entries.map((e) => e.amount % 100), everyElement(0), reason: code);
      }
      await v.backup.restoreText(await v.backup.exportText());
      expect((await v.snapshot()).tasks, hasLength(data.tasks.length));
    }
  });

  test('foreign keys are enforced and deleting a category keeps its items', () async {
    final v = TestVault();
    await expectLater(
      v.db.customStatement(
        "INSERT INTO subtasks (task_id, title, done, sort_order) VALUES (42, 'x', 0, 0)",
      ),
      throwsA(isA<SqliteException>()),
    );
    final category = await v.categories.save(
      const CategoryDraft(
        module: CategoryModule.task,
        name: 'Garden',
        hue: Hue.leaf,
        icon: 'leaf',
      ),
    );
    await v.tasks.save(TaskDraft(title: 'Dig', categoryId: category));
    await v.categories.delete(category, title: 'Garden');
    expect((await v.tasks.watchAll().first).single.task.categoryId, isNull);
  });

  group('migrations', () {
    test('run in order inside one transaction', () async {
      final v = TestVault();
      await v.tasks.save(const TaskDraft(title: 'Old'));
      final order = <int>[];
      await runMigrations(
        v.db,
        Migrator(v.db),
        from: 1,
        to: 3,
        steps: {
          2: (db, m) async {
            order.add(2);
            await db.customStatement('ALTER TABLE tasks ADD COLUMN place TEXT');
          },
          3: (db, m) async {
            order.add(3);
            await db.customStatement("UPDATE tasks SET place = 'home'");
          },
        },
      );
      expect(order, [2, 3]);
      final row = await v.db.customSelect('SELECT title, place FROM tasks').getSingle();
      expect(row.data, {'title': 'Old', 'place': 'home'});
    });

    test('roll back completely when a step fails or is missing', () async {
      final v = TestVault();
      await v.tasks.save(const TaskDraft(title: 'Safe'));
      await expectLater(
        runMigrations(
          v.db,
          Migrator(v.db),
          from: 1,
          to: 3,
          steps: {2: (db, m) => db.customStatement('DELETE FROM tasks')},
        ),
        throwsStateError,
      );
      expect((await v.tasks.watchAll().first).single.task.title, 'Safe');
    });

    test('the current schema has a saved snapshot', () {
      const version = AppDatabase.currentSchema;
      final file = File('drift_schemas/vaelo/drift_schema_v$version.json');
      expect(file.existsSync(), isTrue, reason: 'run: dart run drift_dev make-migrations');
      final saved = file.readAsStringSync();
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      for (final table in db.allTables) {
        expect(saved, contains('"${table.actualTableName}"'));
        for (final column in table.$columns) {
          expect(saved, contains('"${column.$name}"'), reason: table.actualTableName);
        }
      }
    });
  });

  test('the database file is unreadable without its key', () async {
    final folder = Directory.systemTemp.createTempSync('vaelo_vault');
    addTearDown(() => folder.deleteSync(recursive: true));
    final file = File('${folder.path}/vaelo.db');
    final key = 'ab' * 32;

    final db = AppDatabase(NativeDatabase(file, setup: (db) => configureVault(db, key)));
    await db
        .into(db.settingRows)
        .insert(SettingRowsCompanion.insert(key: 'secret', value: 'my private words'));
    await db.close();

    final bytes = latin1.decode(file.readAsBytesSync());
    expect(bytes.startsWith('SQLite format 3'), isFalse);
    expect(bytes.contains('my private words'), isFalse);

    final stranger = sqlite3.open(file.path);
    expect(
      () => stranger.select('SELECT * FROM setting_rows'),
      throwsA(isA<SqliteException>()),
    );
    stranger.close();

    final again = AppDatabase(NativeDatabase(file, setup: (db) => configureVault(db, key)));
    expect((await again.select(again.settingRows).getSingle()).value, 'my private words');
    await again.close();
  });
}
