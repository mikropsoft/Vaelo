import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/features/achievements/domain/achievement.dart';
import 'package:vaelo/features/achievements/domain/experience.dart';
import 'package:vaelo/features/achievements/domain/metrics.dart';
import 'package:vaelo/features/calendar/domain/calendar_event.dart';
import 'package:vaelo/features/finance/domain/finance.dart';
import 'package:vaelo/features/focus/domain/focus.dart';
import 'package:vaelo/features/goals/domain/goal.dart';
import 'package:vaelo/features/habits/domain/habit.dart';
import 'package:vaelo/features/journal/domain/journal.dart';
import 'package:vaelo/features/tasks/domain/task.dart';

import '../support/test_vault.dart';

void main() {
  Future<int> habit(TestVault v, {int target = 1}) => v.habits.save(
    HabitDraft(
      name: 'Walk',
      hue: Hue.leaf,
      icon: 'leaf',
      targetCount: target,
      startDay: v.today.addDays(-30),
    ),
  );

  test('a habit pays when its target is met and not before', () async {
    final v = TestVault();
    final id = await habit(v, target: 3);
    await v.habits.setCount(id, v.today, 2);
    expect(await v.totalXp(), 0);
    await v.habits.setCount(id, v.today, 3);
    await v.habits.setCount(id, v.today, 4);
    expect(await v.totalXp(), XpRules.habit);
    await v.habits.setCount(id, v.today, 0);
    expect(await v.totalXp(), 0);
    expect(await v.habits.watchLogs().first, isEmpty);
  });

  test('milestones and completion pay once each', () async {
    final v = TestVault();
    final id = await v.goals.save(
      GoalDraft(
        title: 'Portfolio',
        hue: Hue.dawn,
        startDay: v.today,
        milestones: const [
          MilestoneDraft(title: 'One'),
          MilestoneDraft(title: 'Two'),
        ],
      ),
    );
    final milestones = (await v.goals.watchAll().first).single.milestones;
    await v.goals.setMilestoneDone(milestones.first.id, done: true);
    await v.goals.setMilestoneDone(milestones.first.id, done: true);
    expect((await v.goals.watchAll().first).single.progress, 0.5);
    expect(await v.totalXp(), XpRules.milestone);
    await v.goals.setCompleted(id, completed: true);
    await v.goals.setCompleted(id, completed: true);
    expect(await v.totalXp(), XpRules.milestone + XpRules.goal);
    expect((await v.goals.watchAll().first).single.progress, 1);
  });

  test('goals can follow their linked tasks or a number', () async {
    final v = TestVault();
    final byTasks = await v.goals.save(
      GoalDraft(title: 'Move', hue: Hue.sky, startDay: v.today, tracking: GoalTracking.tasks),
    );
    final first = await v.tasks.save(TaskDraft(title: 'Boxes', goalId: byTasks));
    await v.tasks.save(TaskDraft(title: 'Van', goalId: byTasks));
    await v.tasks.setDone(first, done: true);
    final byNumber = await v.goals.save(
      GoalDraft(
        title: 'Run',
        hue: Hue.leaf,
        startDay: v.today,
        tracking: GoalTracking.value,
        targetValue: 10,
        unit: 'km',
      ),
    );
    await v.goals.setValue(byNumber, 3);
    await v.goals.setValue(byNumber, 4);
    v.now = v.now.add(const Duration(days: 1));
    await v.goals.setValue(byNumber, 7);
    final goals = {for (final g in await v.goals.watchAll().first) g.id: g};
    expect(goals[byTasks]!.progress, 0.5);
    expect(goals[byNumber]!.values.length, 2, reason: 'one value per day');
    expect(goals[byNumber]!.progress, 0.7);
    expect(goals[byNumber]!.progressAt(v.today.addDays(-1)), 0.4);
  });

  test('a value can be added for a day that has passed', () async {
    final v = TestVault();
    final id = await v.goals.save(
      GoalDraft(
        title: 'Run',
        hue: Hue.leaf,
        startDay: v.today.addDays(-10),
        tracking: GoalTracking.value,
        targetValue: 10,
      ),
    );
    await v.goals.setValue(id, 6);
    await v.goals.setValue(id, 2, day: v.today.addDays(-5));
    final goal = (await v.goals.watchAll().first).single;
    expect(goal.progress, 0.6, reason: 'today is still the latest');
    expect(goal.progressAt(v.today.addDays(-1)), 0.2);
    expect(goal.progressAt(v.today.addDays(-6)), 0);
  });

  test('a focus phase survives closing the app', () async {
    final v = TestVault(DateTime(2026, 3, 11, 23, 50));
    await v.focus.saveActive(
      ActiveFocus(
        phase: FocusPhase.focus,
        round: 1,
        plannedSeconds: 1500,
        startedAt: v.now,
        accumulatedMs: 0,
        resumedAt: v.now,
        taskId: null,
      ),
    );
    v.now = v.now.add(const Duration(hours: 8));
    final active = await v.focus.loadActive();
    expect(active!.isFinished(v.now), isTrue);
    final session = await v.focus.finishActive(v.now);
    expect(session!.elapsedSeconds, 1500, reason: 'never more than planned');
    expect(session.endedAt.toLocal(), DateTime(2026, 3, 12, 0, 15));
    expect(session.day, Day(2026, 3, 11));
    expect(await v.totalXp(), 25);
    expect(await v.focus.finishActive(v.now), isNull);
  });

  test('breaks and very short sessions are not recorded', () async {
    final v = TestVault();
    ActiveFocus phase(FocusPhase p) => ActiveFocus(
      phase: p,
      round: 1,
      plannedSeconds: 300,
      startedAt: v.now,
      accumulatedMs: 0,
      resumedAt: v.now,
      taskId: null,
    );
    await v.focus.saveActive(phase(FocusPhase.shortBreak));
    v.now = v.now.add(const Duration(minutes: 6));
    expect(await v.focus.finishActive(v.now), isNull);
    await v.focus.saveActive(phase(FocusPhase.focus));
    v.now = v.now.add(const Duration(seconds: 30));
    expect(await v.focus.finishActive(v.now), isNull);
    expect(await v.focus.watchSessions().first, isEmpty);
    expect(await v.totalXp(), 0);
  });

  test('a session is added and corrected by hand', () async {
    final v = TestVault();
    final habit = await v.habits.save(
      HabitDraft(
        name: 'Piano',
        hue: Hue.leaf,
        icon: 'music',
        targetCount: 100,
        focusMinutes: true,
        startDay: v.today.addDays(-10),
      ),
    );
    Future<int> counted(Day day) async =>
        (await v.habits.watchLogs().first).where((l) => l.day == day).firstOrNull?.count ?? 0;
    final start = v.today.at(8 * 60);
    final id = await v.focus.saveSession(
      FocusSessionDraft(startedAt: start, minutes: 40, aim: (taskId: null, habitId: habit)),
    );
    expect((await counted(v.today), await v.totalXp()), (40, 40));

    final earlier = v.today.addDays(-1);
    await v.focus.saveSession(
      FocusSessionDraft(
        id: id,
        startedAt: earlier.at(9 * 60),
        minutes: 30,
        aim: (taskId: null, habitId: habit),
      ),
    );
    final session = (await v.focus.watchSessions().first).single;
    expect((session.day, session.elapsedSeconds, session.completed), (earlier, 1800, true));
    expect(session.endedAt.toLocal(), earlier.at(9 * 60 + 30));
    expect((await counted(v.today), await counted(earlier)), (0, 30));
    expect(await v.totalXp(), 30);

    await v.focus.saveSession(
      FocusSessionDraft(id: id, startedAt: earlier.at(9 * 60), minutes: 30),
    );
    expect(await counted(earlier), 0, reason: 'it was not for the habit after all');
  });

  test('the journal has one entry per day and pays once', () async {
    final v = TestVault();
    await v.journal.setMood(v.today, Mood.good);
    await v.journal.save(
      JournalDraft(day: v.today, mood: Mood.radiant, highlight: 'Sun', reflection: 'Calm'),
    );
    await v.journal.save(JournalDraft(day: v.today, mood: Mood.good, highlight: 'Sun!'));
    final entries = await v.journal.watchAll().first;
    expect(entries.single.entry.highlight, 'Sun!');
    expect((await v.xp(XpSource.journal)).length, 1);
  });

  test('badges are earned once and never twice', () async {
    final v = TestVault();
    final id = await v.tasks.save(const TaskDraft(title: 'First'));
    await v.tasks.setDone(id, done: true);
    final metrics = ActivityMetrics(await v.snapshot());
    expect(Achievement.firstStep.isReached(metrics), isTrue);
    expect(Achievement.steadyHands.isReached(metrics), isFalse);
    expect(await v.experience.unlock('firstStep', xp: 20), isTrue);
    expect(await v.experience.unlock('firstStep', xp: 20), isFalse);
    expect((await v.xp(XpSource.achievement)).length, 1);
    expect((await v.experience.watchUnlocks().first).length, 1);
  });

  test('the calendar and money have badges as well', () async {
    final v = TestVault(DateTime(2026, 1, 20, 9));
    Future<Set<Achievement>> reached() async {
      final metrics = ActivityMetrics(await v.snapshot());
      return {
        for (final badge in Achievement.values)
          if (badge.isReached(metrics)) badge,
      };
    }

    Future<void> book(EntryKind kind, int amount) =>
        v.finance.saveEntry(LedgerDraft(kind: kind, amount: amount, day: v.today));

    expect(await reached(), isEmpty);
    await v.events.save(
      EventDraft(title: 'Party', startDay: v.today, endDay: v.today, hue: Hue.sky),
    );
    await book(EntryKind.income, 100000);
    await book(EntryKind.expense, 40000);
    expect(await reached(), {Achievement.saveTheDate, Achievement.everyCoin});
    v.now = DateTime(2026, 2, 1, 9);
    expect(await reached(), contains(Achievement.inThePlus), reason: 'the month is over');
    v.now = DateTime(2026, 1, 21, 9);
    await book(EntryKind.expense, 90000);
    v.now = DateTime(2026, 2, 1, 9);
    expect(await reached(), isNot(contains(Achievement.inThePlus)));
  });

  test('consecutive days with finished tasks form a streak', () async {
    final v = TestVault();
    for (var i = 0; i < 7; i++) {
      final id = await v.tasks.save(TaskDraft(title: 'Day $i'));
      await v.tasks.setDone(id, done: true);
      v.now = v.now.add(const Duration(days: 1));
    }
    v.now = v.now.subtract(const Duration(days: 1));
    final metrics = ActivityMetrics(await v.snapshot());
    expect(metrics.taskDayStreak, 7);
    expect(Achievement.weekOfWins.isReached(metrics), isTrue);
  });
}
