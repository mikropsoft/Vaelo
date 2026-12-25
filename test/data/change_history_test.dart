import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/features/goals/domain/goal.dart';
import 'package:vaelo/features/habits/domain/habit.dart';
import 'package:vaelo/features/habits/domain/habit_math.dart';
import 'package:vaelo/features/statistics/domain/period_report.dart';
import 'package:vaelo/features/tasks/domain/recurrence.dart';
import 'package:vaelo/features/tasks/domain/task.dart';

import '../support/test_vault.dart';

void main() {
  test('a habit in the archive keeps the weeks it was part of', () async {
    final v = TestVault();
    final start = v.today.addDays(-30);
    HabitDraft habit(String name) =>
        HabitDraft(name: name, hue: Hue.leaf, icon: 'spark', startDay: start);
    final good = await v.habits.save(habit('Good'));
    await v.habits.save(habit('Never done'));
    for (var i = 0; i < 30; i++) {
      await v.habits.setCount(good, v.today.addDays(-i), 1);
    }
    Future<double?> rate(int weeksAgo) async => PeriodReport(
      await v.snapshot(),
      DayRange.week(v.today.addDays(-7 * weeksAgo)),
    ).habitRate;
    final before = await rate(2);
    expect(before, 0.5);
    await v.habits.setArchived(good, archived: true);
    expect(await rate(2), before);
    v.now = v.now.add(const Duration(days: 14));
    expect(await rate(1), 0, reason: 'afterwards only the other one counts');
  });

  Future<Task> openTask(TestVault v) async =>
      (await v.tasks.watchAll().first).singleWhere((t) => !t.task.isDone).task;

  group('a repeating task that is moved once', () {
    const monthly = Recurrence(unit: RecurrenceUnit.monthly);

    test('leaves the rest of the series where it is', () async {
      final v = TestVault(DateTime(2026, 3, 1, 9));
      final id = await v.tasks.save(
        TaskDraft(title: 'Rent', dueDay: v.today, recurrence: monthly),
      );
      await v.tasks.reschedule([id], v.today.addDays(1));
      await v.tasks.setDone(id, done: true);
      expect((await openTask(v)).dueDay, Day(2026, 4, 1));
    });

    test('can be put back without a trace', () async {
      final v = TestVault(DateTime(2026, 1, 31, 9));
      final id = await v.tasks.save(
        TaskDraft(title: 'Report', dueDay: v.today, recurrence: monthly),
      );
      await v.tasks.setDone(id, done: true);
      final february = await openTask(v);
      expect(february.dueDay, Day(2026, 2, 28));
      v.now = DateTime(2026, 2, 28, 9);
      final moves = await v.tasks.reschedule([february.id], Day(2026, 3, 1));
      expect(await v.tasks.watchPostponements().first, hasLength(1));
      await v.tasks.undoReschedule(moves);
      expect(await v.tasks.watchPostponements().first, isEmpty);
      expect((await openTask(v)).dueDay, Day(2026, 2, 28));
      await v.tasks.setDone(february.id, done: true);
      expect((await openTask(v)).dueDay, Day(2026, 3, 31), reason: 'the 31st is remembered');
    });

    test('starts a new rhythm when its day is chosen in the editor', () async {
      final v = TestVault(DateTime(2026, 3, 1, 9));
      final id = await v.tasks.save(
        TaskDraft(title: 'Rent', dueDay: v.today, recurrence: monthly),
      );
      await v.tasks.save(
        TaskDraft(id: id, title: 'Rent', dueDay: Day(2026, 3, 15), recurrence: monthly),
      );
      await v.tasks.setDone(id, done: true);
      expect((await openTask(v)).dueDay, Day(2026, 4, 15));
    });
  });

  group('a habit', () {
    HabitDraft draft(TestVault v, {int? id, HabitSchedule? schedule, int target = 1}) =>
        HabitDraft(
          id: id,
          name: 'Gym',
          hue: Hue.leaf,
          icon: 'leaf',
          schedule: schedule ?? const HabitSchedule.daily(),
          targetCount: target,
          startDay: v.today.addDays(-60),
        );
    Future<HabitProgress> progress(TestVault v) async =>
        (await v.snapshot()).habitProgress.single;
    double? rate(HabitProgress p, Day today) =>
        p.tally(DayRange(today.addDays(-29), today), today).rate;

    test('keeps its streak when the target rises', () async {
      final v = TestVault();
      final id = await v.habits.save(draft(v));
      for (var back = 29; back >= 1; back--) {
        await v.habits.setCount(id, v.today.addDays(-back), 1);
      }
      await v.habits.save(draft(v, id: id, target: 2));
      var habit = await progress(v);
      expect(habit.currentStreak(v.today), 29);
      expect((habit.targetOn(v.today), habit.targetOn(v.today.addDays(-1))), (2, 1));
      await v.habits.setCount(id, v.today, 1);
      expect((await progress(v)).isDoneOn(v.today), isFalse);
      await v.habits.setCount(id, v.today, 2);
      habit = await progress(v);
      expect(habit.currentStreak(v.today), 30);
    });

    test('is not judged by a schedule it did not have yet', () async {
      final v = TestVault();
      const days = {1, 3, 5};
      final id = await v.habits.save(draft(v, schedule: const HabitSchedule.onWeekdays(days)));
      for (var back = 59; back >= 0; back--) {
        final day = v.today.addDays(-back);
        if (days.contains(day.weekday)) await v.habits.setCount(id, day, 1);
      }
      final before = await progress(v);
      expect(rate(before, v.today), 1);
      await v.habits.save(draft(v, id: id));
      final after = await progress(v);
      expect(rate(after, v.today), 1);
      expect(after.currentStreak(v.today), before.currentStreak(v.today));
    });

    test('changed back on the same day has no history of it', () async {
      final v = TestVault();
      final id = await v.habits.save(draft(v));
      await v.habits.save(draft(v, id: id, target: 3));
      await v.habits.save(draft(v, id: id));
      expect((await progress(v)).targetOn(v.today.addDays(-5)), 1);
      expect((await progress(v)).targetOn(v.today), 1);
    });

    test('misses nothing while it is paused', () async {
      final v = TestVault();
      final id = await v.habits.save(draft(v));
      for (var back = 20; back >= 1; back--) {
        await v.habits.setCount(id, v.today.addDays(-back), 1);
      }
      await v.habits.pause(id, until: v.today.addDays(6));
      expect((await progress(v)).isRelevantOn(v.today), isFalse);
      v.now = v.now.add(const Duration(days: 7));
      final back = await progress(v);
      expect(back.isPausedOn(v.today), isFalse);
      expect(back.isRelevantOn(v.today), isTrue);
      expect(back.currentStreak(v.today), 20);

      await v.habits.pause(id);
      v.now = v.now.add(const Duration(days: 40));
      expect((await progress(v)).isPausedOn(v.today), isTrue, reason: 'until it is resumed');
      await v.habits.resume(id);
      expect((await progress(v)).isRelevantOn(v.today), isTrue);
      expect((await progress(v)).currentStreak(v.today), 20);
    });

    test('is not expected on the days it spent in the archive', () async {
      final v = TestVault();
      final id = await v.habits.save(draft(v));
      for (var back = 10; back >= 1; back--) {
        await v.habits.setCount(id, v.today.addDays(-back), 1);
      }
      await v.habits.setArchived(id, archived: true);
      v.now = v.now.add(const Duration(days: 30));
      await v.habits.setArchived(id, archived: false);
      expect((await progress(v)).currentStreak(v.today), 10);
    });
  });

  group('a goal', () {
    GoalDraft draft(TestVault v, GoalTracking tracking, {double? start, double? target}) =>
        GoalDraft(
          title: 'Goal',
          hue: Hue.gold,
          startDay: v.today,
          tracking: tracking,
          startValue: start,
          targetValue: target,
        );
    Future<GoalItem> goal(TestVault v) async => (await v.goals.watchAll().first).single;

    test('may ask for a number to fall', () async {
      final v = TestVault();
      final id = await v.goals.save(draft(v, GoalTracking.value, start: 95, target: 80));
      expect((await goal(v)).progress, 0);
      await v.goals.setValue(id, 90);
      expect((await goal(v)).progress, closeTo(1 / 3, 0.001));
      await v.goals.setValue(id, 98);
      expect((await goal(v)).progress, 0);
      await v.goals.setValue(id, 79.5);
      expect((await goal(v)).progress, 1);
    });

    test('can be reached with a repeating task', () async {
      final v = TestVault();
      final id = await v.goals.save(draft(v, GoalTracking.tasks));
      await v.tasks.save(
        TaskDraft(
          title: 'Run',
          goalId: id,
          dueDay: v.today,
          recurrence: const Recurrence(unit: RecurrenceUnit.daily),
        ),
      );
      await v.tasks.save(TaskDraft(title: 'Buy shoes', goalId: id));
      for (var day = 0; day < 10; day++) {
        final open = (await v.tasks.watchAll().first).singleWhere(
          (t) => !t.task.isDone && t.task.title == 'Run',
        );
        await v.tasks.setDone(open.id, done: true);
        v.now = v.now.add(const Duration(days: 1));
      }
      var item = await goal(v);
      expect((item.tasksDone, item.tasksTotal), (10, 11), reason: 'the shoes are missing');
      final shoes = item.tasks.singleWhere((t) => t.title == 'Buy shoes');
      await v.tasks.setDone(shoes.id, done: true);
      expect((await goal(v)).progress, 1, reason: 'the next run is not held against it');

      await v.goals.save(
        GoalDraft(
          id: id,
          title: 'Goal',
          hue: Hue.gold,
          startDay: Day(2026, 3, 11),
          endDay: Day(2026, 3, 30),
          tracking: GoalTracking.tasks,
        ),
      );
      item = await goal(v);
      expect((item.tasksDone, item.tasksTotal), (11, 21), reason: 'every day up to the end');
    });

    test('counts the days of its habits', () async {
      final v = TestVault();
      final id = await v.goals.save(draft(v, GoalTracking.habits, target: 10));
      final habit = await v.habits.save(
        HabitDraft(name: 'Run', hue: Hue.leaf, icon: 'leaf', goalId: id, startDay: v.today),
      );
      for (var day = 0; day < 4; day++) {
        await v.habits.setCount(habit, v.today, 1);
        v.now = v.now.add(const Duration(days: 1));
      }
      expect((await goal(v)).habitDays(), 4);
      expect((await goal(v)).progress, 0.4);
    });
  });
}
