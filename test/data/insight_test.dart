import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/l10n/formats.dart';
import 'package:vaelo/core/notifications/reminder_planner.dart';
import 'package:vaelo/features/calendar/domain/agenda.dart';
import 'package:vaelo/features/calendar/domain/calendar_event.dart';
import 'package:vaelo/features/dashboard/domain/today_overview.dart';
import 'package:vaelo/features/finance/domain/finance.dart';
import 'package:vaelo/features/habits/domain/habit.dart';
import 'package:vaelo/features/onboarding/data/sample_data.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';
import 'package:vaelo/features/settings/domain/csv_export.dart';
import 'package:vaelo/features/statistics/domain/period_report.dart';
import 'package:vaelo/features/tasks/domain/task.dart';
import 'package:vaelo/features/timeline/domain/timeline.dart';

import '../support/test_vault.dart';

void main() {
  test('an empty app claims nothing', () async {
    final data = await TestVault().snapshot();
    final report = PeriodReport(data, DayRange.week(data.today));
    expect(report.isEmpty, isTrue);
    expect(report.score, isNull);
    expect(report.taskRate, isNull);
    expect(report.habitRate, isNull);
    expect(report.mood, isNull);
    expect(buildTimeline(data), isEmpty);
    expect(TodayOverview(data, DateTime(2026, 3, 11, 9)).completion, isNull);
  });

  test('every screen reads the same figures', () async {
    final v = TestVault(DateTime(2026, 7, 22, 14, 20));
    await SampleData(v.db, english, v.now).load();
    final data = await v.snapshot();
    final week = PeriodReport(data, DayRange.week(data.today));
    final today = TodayOverview(data, v.now);

    final days = [for (final day in week.range.days) week.on(day)];
    int sum(int Function(PeriodReport) of) => days.fold(0, (total, r) => total + of(r));
    expect(sum((r) => r.completedTasks.length), week.completedTasks.length);
    expect(sum((r) => r.focusSeconds), week.focusSeconds);
    expect(sum((r) => r.finance.expense), week.finance.expense);
    expect(sum((r) => r.xp), week.xp);

    expect(today.report.focusMinutes, week.on(data.today).focusMinutes);
    expect(today.month.expense, PeriodReport(data, DayRange.month(data.today)).finance.expense);
    final timeline = buildTimeline(data);
    expect(
      timeline.where((m) => m.kind == TimelineKind.task).length,
      data.tasks.where((t) => t.task.isDone).length,
    );
    expect(timeline.where((m) => m.kind == TimelineKind.focus).length, data.sessions.length);
  });

  test('sample data is earned, not faked', () async {
    final v = TestVault(DateTime(2026, 7, 22, 14, 20));
    await SampleData(v.db, english, v.now).load();
    final data = await v.snapshot();
    expect(data.xp.map((e) => e.key).toSet().length, data.xp.length);
    expect(data.xp.every((e) => !e.createdAt.isAfter(v.now.toUtc())), isTrue);
    expect(data.sessions.every((s) => !s.endedAt.isAfter(v.now.toUtc())), isTrue);
    expect(data.entries.every((e) => !e.day.isAfter(v.today)), isTrue);
    expect(data.unlocks.length, greaterThan(8));
    final renewals = data.entries.where((e) => e.subscriptionDue != null);
    final unique = renewals.map((e) => (e.subscriptionId, e.subscriptionDue)).toSet();
    expect(unique.length, renewals.length);
  });

  test('postponed tasks appear in the week they were moved', () async {
    final v = TestVault();
    final id = await v.tasks.save(TaskDraft(title: 'Call', dueDay: v.today));
    await v.tasks.reschedule(id, v.today.addDays(9));
    final data = await v.snapshot();
    expect(PeriodReport(data, DayRange.week(v.today)).postponedTasks.single.id, id);
    expect(PeriodReport(data, DayRange.week(v.today.addDays(-7))).postponedTasks, isEmpty);
  });

  test('the agenda gathers a day from every module', () async {
    final v = TestVault();
    await v.tasks.save(TaskDraft(title: 'Task', dueDay: v.today, dueMinutes: 900));
    await v.habits.save(
      HabitDraft(name: 'Habit', hue: Hue.leaf, icon: 'leaf', startDay: v.today),
    );
    await v.events.save(
      EventDraft(
        title: 'Event',
        startDay: v.today.addDays(-1),
        endDay: v.today.addDays(1),
        startMinutes: 600,
        endMinutes: 700,
        hue: Hue.sky,
      ),
    );
    await v.finance.saveSubscription(
      SubscriptionDraft(
        name: 'Cloud',
        amount: 300,
        cycle: BillingCycle.weekly,
        hue: Hue.sky,
        startDay: v.today.addDays(7),
      ),
    );
    final data = await v.snapshot();
    expect(agendaFor(data, v.today).map((i) => i.kind).toSet(), {
      AgendaKind.event,
      AgendaKind.task,
      AgendaKind.habit,
    });
    expect(agendaFor(data, v.today.addDays(14)).map((i) => i.kind).toSet(), {
      AgendaKind.renewal,
      AgendaKind.habit,
    });
    expect(agendaFor(data, v.today, kinds: {AgendaKind.task}).length, 1);
  });

  group('reminders', () {
    ReminderPlanner planner(DateTime now, [AppSettings settings = const AppSettings()]) =>
        ReminderPlanner(
          now: now,
          settings: settings,
          formats: Formats(l10n: english, currency: 'USD', use24Hour: true),
        );

    test('are planned for open things in the future only', () async {
      final v = TestVault();
      await v.tasks.save(
        TaskDraft(title: 'Later', dueDay: v.today, dueMinutes: 720, reminderOffset: 30),
      );
      await v.tasks.save(
        TaskDraft(title: 'Gone', dueDay: v.today, dueMinutes: 500, reminderOffset: 0),
      );
      final done = await v.tasks.save(
        TaskDraft(title: 'Done', dueDay: v.today, dueMinutes: 800, reminderOffset: 0),
      );
      await v.tasks.setDone(done, done: true);
      final data = await v.snapshot();
      final plan = planner(v.now).plan(tasks: data.tasks);
      expect(plan.single.title, 'Later');
      expect(plan.single.when, DateTime(2026, 3, 11, 11, 30));
      expect(plan.single.route, startsWith('/tasks/'));
      final muted = AppSettings(mutedTopics: {ReminderTopic.tasks});
      expect(planner(v.now, muted).plan(tasks: data.tasks), isEmpty);
    });

    test('keep the wall clock time across daylight saving changes', () async {
      final v = TestVault(DateTime(2026, 3, 27, 9));
      await v.habits.save(
        HabitDraft(
          name: 'Walk',
          hue: Hue.leaf,
          icon: 'leaf',
          startDay: v.today,
          reminderMinutes: 450,
        ),
      );
      final plan = planner(v.now).plan(habits: (await v.snapshot()).activeHabits);
      expect(plan.length, ReminderPlanner.habitHorizonDays - 1);
      expect(plan.every((r) => r.when.hour == 7 && r.when.minute == 30), isTrue);
      expect(plan.map((r) => r.id).toSet().length, plan.length);
    });

    test('stay below the limit Android sets', () async {
      final v = TestVault();
      for (var i = 0; i < 40; i++) {
        await v.habits.save(
          HabitDraft(
            name: '$i',
            hue: Hue.leaf,
            icon: 'leaf',
            startDay: v.today,
            reminderMinutes: 1200,
          ),
        );
      }
      final plan = planner(v.now).plan(habits: (await v.snapshot()).activeHabits);
      expect(plan.length, ReminderPlanner.limit);
    });
  });

  test('exported spreadsheets are quoted and cannot run formulas', () async {
    final v = TestVault();
    await v.tasks.save(const TaskDraft(title: '=HYPERLINK("x")', description: 'a, b'));
    final csv = CsvExport(
      data: await v.snapshot(),
      formats: Formats(l10n: english, currency: 'USD', use24Hour: true),
      categories: const {},
      categoryName: (c) => c.name,
    ).build(CsvKind.tasks);
    expect(csv, contains('"\'=HYPERLINK(""x"")","a, b"'));
    expect(csv.codeUnitAt(0), 0xFEFF);
  });
}
