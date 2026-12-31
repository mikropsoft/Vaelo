import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/failures.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/domain/trash.dart';
import 'package:vaelo/features/categories/domain/category.dart';
import 'package:vaelo/features/finance/domain/finance.dart';
import 'package:vaelo/features/goals/domain/goal.dart';
import 'package:vaelo/features/habits/domain/habit.dart';
import 'package:vaelo/features/journal/domain/journal.dart';
import 'package:vaelo/features/notes/domain/note.dart';
import 'package:vaelo/features/tasks/domain/task.dart';

import '../support/test_vault.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test('a deleted task returns with everything that belonged to it', () async {
    final v = TestVault();
    final goal = await v.goals.save(GoalDraft(title: 'Move', hue: Hue.gold, startDay: v.today));
    final id = await v.tasks.save(
      TaskDraft(
        title: 'Pack',
        goalId: goal,
        dueDay: v.today,
        subtasks: const [SubtaskDraft(title: 'Books', done: true)],
        tags: const ['home'],
      ),
    );
    await v.tasks.reschedule([id], v.today.addDays(1));
    final place = await v.tasks.delete(id);
    expect((await v.snapshot()).tasks, isEmpty);
    expect(await v.tasks.watchTags().first, isEmpty);
    expect((await v.trash.watchAll().first).single.title, 'Pack');

    await v.trash.restore(place!);
    final task = (await v.snapshot()).tasks.single;
    expect((task.id, task.task.goalId, task.task.dueDay), (id, goal, v.today.addDays(1)));
    expect(task.subtasks.single.title, 'Books');
    expect(task.tags.single.name, 'home');
    expect((await v.snapshot()).postponements, hasLength(1));
    expect(await v.trash.watchAll().first, isEmpty);
  });

  test('a habit keeps its history, pauses and streak in the trash', () async {
    final v = TestVault();
    final id = await v.habits.save(
      HabitDraft(name: 'Read', hue: Hue.sky, icon: 'book', startDay: v.today.addDays(-9)),
    );
    for (var back = 9; back >= 0; back--) {
      await v.habits.setCount(id, v.today.addDays(-back), 1);
    }
    await v.habits.pause(id, until: v.today.addDays(3));
    final place = await v.habits.delete(id);
    await v.trash.restore(place!);
    final habit = (await v.snapshot()).habitProgress.single;
    expect(habit.currentStreak(v.today), 10);
    expect(habit.pauses, hasLength(1));
  });

  test('things that pointed at it find it again', () async {
    final v = TestVault();
    final goal = await v.goals.save(GoalDraft(title: 'Move', hue: Hue.gold, startDay: v.today));
    final task = await v.tasks.save(TaskDraft(title: 'Pack', goalId: goal));
    final other = await v.tasks.save(TaskDraft(title: 'Paint', goalId: goal));
    final place = await v.goals.delete(goal);
    final elsewhere = await v.goals.save(
      GoalDraft(title: 'New', hue: Hue.gold, startDay: v.today),
    );
    await v.tasks.save(TaskDraft(id: other, title: 'Paint', goalId: elsewhere));
    await v.trash.restore(place!);
    final goals = {for (final t in (await v.snapshot()).tasks) t.id: t.task.goalId};
    expect(goals, {task: goal, other: elsewhere});
  });

  test('a category deleted in the meantime does not stand in the way', () async {
    final v = TestVault();
    final category = await v.categories.save(
      const CategoryDraft(
        module: CategoryModule.expense,
        name: 'Garden',
        hue: Hue.leaf,
        icon: 'leaf',
      ),
    );
    final id = await v.finance.saveEntry(
      LedgerDraft(
        kind: EntryKind.expense,
        amount: 900,
        description: 'Seeds',
        categoryId: category,
        day: v.today,
      ),
    );
    final place = await v.finance.deleteEntry(id);
    await v.categories.delete(category, title: 'Garden');
    await v.trash.restore(place!);
    expect((await v.snapshot()).entries.single.categoryId, isNull);
  });

  test('intentions and categories come back too', () async {
    final v = TestVault();
    final week = v.today.startOfWeek();
    await v.reviews.addIntention(week, 'Sleep earlier');
    final intention = (await v.snapshot()).intentions.single;
    final place = await v.reviews.deleteIntention(intention.id);
    expect((await v.snapshot()).intentions, isEmpty);
    await v.trash.restore(place!);
    expect((await v.snapshot()).intentions.single.title, 'Sleep earlier');

    final garden = await v.categories.save(
      const CategoryDraft(
        module: CategoryModule.task,
        name: 'Garden',
        hue: Hue.leaf,
        icon: 'leaf',
      ),
    );
    await v.tasks.save(TaskDraft(title: 'Dig', categoryId: garden));
    final gone = await v.categories.delete(garden, title: 'Garden');
    expect((await v.snapshot()).tasks.single.task.categoryId, isNull);
    await v.trash.restore(gone!);
    expect((await v.snapshot()).tasks.single.task.categoryId, garden);
  });

  test('a journal entry never overwrites a newer one', () async {
    final v = TestVault();
    await v.journal.save(JournalDraft(day: v.today, highlight: 'First'));
    final id = (await v.snapshot()).journal.single.entry.id;
    final place = await v.journal.delete(id);
    await v.journal.save(JournalDraft(day: v.today, highlight: 'Second'));
    await expectLater(v.trash.restore(place!), throwsA(isA<RestoreConflict>()));
    expect((await v.snapshot()).journal.single.entry.highlight, 'Second');
    expect(await v.trash.watchAll().first, hasLength(1), reason: 'it can still be restored');
  });

  test('empty notes leave no trace, others stay for a month', () async {
    final v = TestVault();
    final blank = await v.notes.save(
      const NoteDraft(kind: NoteKind.text, title: '', body: '', plainText: ''),
    );
    expect(await v.notes.delete(blank), isNull);
    final note = await v.notes.save(
      const NoteDraft(kind: NoteKind.text, title: 'Idea', body: '', plainText: ''),
    );
    await v.notes.delete(note);
    v.now = v.now.add(const Duration(days: TrashItem.keepDays - 1));
    await v.trash.dropOld();
    expect(await v.trash.watchAll().first, hasLength(1));
    v.now = v.now.add(const Duration(days: 2));
    await v.trash.dropOld();
    expect(await v.trash.watchAll().first, isEmpty);
  });

  test('a backup carries the trash along', () async {
    final v = TestVault();
    final id = await v.tasks.save(const TaskDraft(title: 'Pack'));
    await v.tasks.delete(id);
    final copy = await v.backup.exportText();
    final other = TestVault();
    await other.backup.restoreText(copy);
    await other.trash.restore((await other.trash.watchAll().first).single.id);
    expect((await other.snapshot()).tasks.single.task.title, 'Pack');
  });
}
