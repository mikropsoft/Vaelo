import 'dart:io' show gzip;
import 'dart:typed_data';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/backup_part.dart';
import 'package:vaelo/core/domain/failures.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/utils/packing.dart';
import 'package:vaelo/features/categories/domain/category.dart';
import 'package:vaelo/features/finance/domain/finance.dart';
import 'package:vaelo/features/notes/domain/note.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';
import 'package:vaelo/features/tasks/domain/task.dart';

import '../support/test_vault.dart';

NoteDraft _note(String title, {List<String> tags = const []}) =>
    NoteDraft(kind: NoteKind.text, title: title, body: '', plainText: '', tags: tags);

/// Only some parts of a backup come back.
void main() {
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);

  Future<List<String>> tasksOf(TestVault v) async => [
    for (final item in await v.tasks.watchAll().first) item.task.title,
  ];
  Future<List<String>> notesOf(TestVault v) async => [
    for (final item in await v.notes.watchAll().first) item.note.title,
  ];

  Future<void> restore(TestVault v, String raw, Set<BackupPart> parts) async =>
      v.backup.replaceWith(await v.backup.merge(await readText(raw), parts));

  test('the chosen part is replaced and everything else stays', () async {
    final v = TestVault();
    await v.settings.save(AppSettings().having(Setting.displayName, 'Before'));
    final task = await v.tasks.save(const TaskDraft(title: 'Old task', tags: ['home']));
    await v.notes.save(_note('Old note', tags: ['home']));
    await v.tasks.setDone(task, done: true);
    final raw = await v.backup.exportText();
    final earned = await v.totalXp();

    await v.tasks.delete(task);
    await v.tasks.save(const TaskDraft(title: 'New task', tags: ['work']));
    await v.notes.save(_note('New note', tags: ['later']));
    await v.settings.save(AppSettings().having(Setting.displayName, 'After'));

    await restore(v, raw, {BackupPart.tasks});
    expect(await tasksOf(v), ['Old task']);
    expect(await notesOf(v), unorderedEquals(['Old note', 'New note']));
    expect((await v.settings.load()).displayName, 'After');
    expect((await v.tasks.watchAll().first).single.tags.single.name, 'home');
    expect(
      {for (final tag in await v.tasks.watchTags().first) tag.name},
      {'home', 'later'},
      reason: 'the tag of the task that went is not needed any more',
    );
    expect(await v.totalXp(), earned);

    await v.backup.undoRestore();
    expect(await tasksOf(v), ['New task']);
  });

  test('numbers that are taken by something else are not mixed up', () async {
    final other = TestVault(null, NativeDatabase.memory());
    final category = await other.categories.save(
      const CategoryDraft(
        module: CategoryModule.expense,
        name: 'Boat',
        icon: 'spark',
        hue: Hue.sky,
      ),
    );
    await other.finance.saveEntry(
      LedgerDraft(
        kind: EntryKind.expense,
        amount: 700,
        day: other.today,
        description: 'Rope',
        categoryId: category,
      ),
    );
    final raw = await other.backup.exportText();

    final v = TestVault(DateTime(2026, 4, 2));
    final mine = await v.categories.save(
      const CategoryDraft(
        module: CategoryModule.task,
        name: 'Garden',
        icon: 'spark',
        hue: Hue.sky,
      ),
    );
    expect(mine, category, reason: 'both apps have counted the same way');
    await v.tasks.save(TaskDraft(title: 'Weed', categoryId: mine));

    await restore(v, raw, {BackupPart.money});
    final names = {for (final c in await v.categories.watchAll().first) c.id: c.name};
    final task = (await v.tasks.watchAll().first).single.task;
    final entry = (await v.finance.watchEntries().first).single;
    expect((names[task.categoryId], names[entry.categoryId]), ('Garden', 'Boat'));
  });

  test('a small file cannot fill the memory', () {
    final bomb = gzip.encode(Uint8List(4 << 20));
    expect(bomb.length, lessThan(8192));
    expect(
      () => unpack(bomb, most: 1 << 20),
      throwsA(isA<BackupFailure>().having((f) => f.problem, 'problem', BackupProblem.tooLarge)),
    );
    expect(unpack(bomb, most: 4 << 20), hasLength(4 << 20));
  });

  test('the day of the last backup may stand anywhere among the settings', () async {
    final v = TestVault();
    final day = v.today;
    for (final setting in [
      (AppSettings s) => s.having(Setting.displayName, 'A'),
      (AppSettings s) => s.having(Setting.lastBackup, day),
      (AppSettings s) => s.having(Setting.localeCode, 'fr'),
    ]) {
      await v.settings.save(setting(await v.settings.load()));
      final backup = await readText(await v.backup.exportText());
      final other = TestVault();
      await other.backup.replaceWith(backup);
      final (mine, theirs) = (await v.settings.load(), await other.settings.load());
      expect(theirs.displayName, mine.displayName);
      expect(theirs.lastBackup, mine.lastBackup);
      expect(theirs.localeCode, mine.localeCode);
    }
  });

  test('a backup says whether anything is different', () async {
    final v = TestVault();
    await v.settings.save(AppSettings().having(Setting.displayName, 'A'));
    final before = (await v.backup.export()).mark;
    await v.settings.save((await v.settings.load()).having(Setting.lastBackup, v.today));
    v.now = v.now.add(const Duration(days: 1));
    expect((await v.backup.export(packed: true)).mark, before);
    await v.tasks.save(const TaskDraft(title: 'Something'));
    expect((await v.backup.export()).mark, isNot(before));
  });
}
