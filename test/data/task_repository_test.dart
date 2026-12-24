import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/features/achievements/domain/experience.dart';
import 'package:vaelo/features/tasks/domain/recurrence.dart';
import 'package:vaelo/features/tasks/domain/task.dart';
import 'package:vaelo/features/tasks/domain/task_filters.dart';

import '../support/test_vault.dart';

void main() {
  test('a task keeps everything it was saved with', () async {
    final v = TestVault();
    final id = await v.tasks.save(
      TaskDraft(
        title: 'Plan the trip',
        description: 'Trains first',
        priority: TaskPriority.high,
        dueDay: v.today,
        dueMinutes: 600,
        reminderOffset: 30,
        recurrence: const Recurrence(unit: RecurrenceUnit.weekly, weekdays: {3}),
        subtasks: const [
          SubtaskDraft(title: 'Tickets'),
          SubtaskDraft(title: 'Hotel'),
        ],
        tags: const ['travel', 'Travel', ' spring '],
      ),
    );
    final item = (await v.tasks.watchAll().first).single;
    expect(item.id, id);
    expect(item.task.priority, TaskPriority.high);
    expect(item.task.dueMinutes, 600);
    expect(item.task.recurrence!.weekdays, {3});
    expect(item.subtasks.map((s) => s.title), ['Tickets', 'Hotel']);
    expect(item.tags.map((t) => t.name).toSet(), {'travel', 'spring'});

    await v.tasks.save(TaskDraft(id: id, title: 'Plan it', subtasks: const []));
    final edited = (await v.tasks.watchAll().first).single;
    expect(edited.task.title, 'Plan it');
    expect(edited.subtasks, isEmpty);
    expect(await v.tasks.watchTags().first, isEmpty, reason: 'unused tags are removed');
  });

  test('completing pays XP once, undoing takes it back', () async {
    final v = TestVault();
    final id = await v.tasks.save(
      const TaskDraft(
        title: 'Report',
        priority: TaskPriority.high,
        subtasks: [
          SubtaskDraft(title: 'Draft', done: true),
          SubtaskDraft(title: 'Send'),
        ],
      ),
    );
    for (var i = 0; i < 3; i++) {
      await v.tasks.setDone(id, done: true);
      await v.tasks.setDone(id, done: true);
      expect(await v.totalXp(), 27);
      await v.tasks.setDone(id, done: false);
      expect(await v.totalXp(), 0);
    }
  });

  test('throwaway tasks stop paying at the daily limit', () async {
    final v = TestVault();
    for (var i = 0; i < 30; i++) {
      final id = await v.tasks.save(TaskDraft(title: '$i', priority: TaskPriority.high));
      await v.tasks.setDone(id, done: true);
    }
    expect(await v.totalXp(), XpRules.dailyCap[XpSource.task]);
  });

  test('a recurring task continues exactly once', () async {
    final v = TestVault();
    final id = await v.tasks.save(
      TaskDraft(
        title: 'Water plants',
        dueDay: v.today.addDays(-4),
        recurrence: const Recurrence(unit: RecurrenceUnit.daily, interval: 3),
        subtasks: const [SubtaskDraft(title: 'Balcony', done: true)],
        tags: const ['home'],
      ),
    );
    await v.tasks.setDone(id, done: true);
    var open = (await v.tasks.watchAll().first).where((t) => !t.task.isDone).toList();
    expect(open.single.task.dueDay, v.today.addDays(2));
    expect(open.single.subtasks.single.done, isFalse);
    expect(open.single.tags.single.name, 'home');

    // Undo removes the untouched follower; doing it again adds just one.
    await v.tasks.setDone(id, done: false);
    expect((await v.tasks.watchAll().first).length, 1);
    await v.tasks.setDone(id, done: true);
    open = (await v.tasks.watchAll().first).where((t) => !t.task.isDone).toList();
    expect(open.length, 1);
  });

  test('only moving a task to a later day counts as postponed', () async {
    final v = TestVault();
    final id = await v.tasks.save(TaskDraft(title: 'Call', dueDay: v.today));
    await v.tasks.reschedule([id], v.today.addDays(2));
    await v.tasks.reschedule([id], v.today.addDays(1));
    expect((await v.tasks.watchPostponements().first).length, 1);
  });

  test('dragging changes the order and survives new tasks', () async {
    final v = TestVault();
    final ids = [for (final t in 'abc'.split('')) await v.tasks.save(TaskDraft(title: t))];
    await v.tasks.reorder([ids[1], ids[0], ids[2]]);
    final view = const TaskFilter(view: TaskView.all);
    var titles = view.apply(await v.tasks.watchAll().first, v.now).map((t) => t.task.title);
    expect(titles.join(), 'bac');
    await v.tasks.save(const TaskDraft(title: 'n'));
    titles = view.apply(await v.tasks.watchAll().first, v.now).map((t) => t.task.title);
    expect(titles.join(), 'nbac');
  });

  test('tasks that share a place can still be ordered', () async {
    final v = TestVault();
    final ids = [for (final t in 'abc'.split('')) await v.tasks.save(TaskDraft(title: t))];
    await v.db.customUpdate('UPDATE tasks SET sort_order = 1');
    await v.tasks.reorder([ids[2], ids[0], ids[1]]);
    final all = await v.tasks.watchAll().first;
    final titles = const TaskFilter(view: TaskView.all).apply(all, v.now);
    expect(titles.map((t) => t.task.title).join(), 'cab');
  });

  test('views and search find the right tasks', () async {
    final v = TestVault();
    await v.tasks.save(TaskDraft(title: 'Late', dueDay: v.today.addDays(-1)));
    await v.tasks.save(TaskDraft(title: 'Now', dueDay: v.today, tags: const ['deep work']));
    await v.tasks.save(TaskDraft(title: 'Earlier today', dueDay: v.today, dueMinutes: 60));
    await v.tasks.save(TaskDraft(title: 'Soon', dueDay: v.today.addDays(3)));
    await v.tasks.save(const TaskDraft(title: 'Someday'));
    final all = await v.tasks.watchAll().first;
    Set<String> names(TaskFilter f) => f.apply(all, v.now).map((t) => t.task.title).toSet();
    expect(names(const TaskFilter()), {'Late', 'Now', 'Earlier today'});
    expect(names(const TaskFilter(view: TaskView.overdue)), {'Late', 'Earlier today'});
    expect(names(const TaskFilter(view: TaskView.upcoming)), {'Soon'});
    expect(names(const TaskFilter(view: TaskView.all, query: 'DEEP')), {'Now'});
  });

  test('deleting a task removes its parts but keeps its focus sessions', () async {
    final v = TestVault();
    final id = await v.tasks.save(
      const TaskDraft(
        title: 'Deep',
        subtasks: [SubtaskDraft(title: 'one')],
      ),
    );
    await v.db.customStatement(
      'INSERT INTO focus_sessions (task_id, planned_seconds, elapsed_seconds, started_at, '
      "ended_at, day, completed) VALUES ($id, 60, 60, '2026-03-11T08:00:00Z', "
      "'2026-03-11T08:01:00Z', '2026-03-11', 1)",
    );
    await v.tasks.delete(id);
    expect(await v.db.select(v.db.subtasks).get(), isEmpty);
    final session = (await v.focus.watchSessions().first).single;
    expect(session.taskId, isNull);
    expect(session.day, Day(2026, 3, 11));
  });
}
