import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/domain/recurrence.dart';
import 'package:vaelo/core/l10n/l10n.dart';
import 'package:vaelo/core/notifications/reminder_planner.dart';
import 'package:vaelo/features/calendar/domain/agenda.dart';
import 'package:vaelo/features/calendar/domain/calendar_event.dart';
import 'package:vaelo/features/categories/domain/category.dart';
import 'package:vaelo/features/dashboard/domain/today_overview.dart';
import 'package:vaelo/features/finance/domain/account.dart';
import 'package:vaelo/features/finance/domain/finance.dart';
import 'package:vaelo/features/goals/domain/goal.dart';
import 'package:vaelo/features/habits/domain/habit.dart';
import 'package:vaelo/features/journal/domain/journal.dart';
import 'package:vaelo/features/onboarding/data/sample_data.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';
import 'package:vaelo/features/settings/domain/csv_export.dart';
import 'package:vaelo/features/statistics/domain/period_report.dart';
import 'package:vaelo/features/statistics/domain/year_summary.dart';
import 'package:vaelo/features/tasks/domain/task.dart';
import 'package:vaelo/features/timeline/domain/memories.dart';
import 'package:vaelo/features/timeline/domain/timeline.dart';

import '../support/test_vault.dart';

final _words = CsvWords(
  category: (category) => category.name,
  repeat: (rule) => rule.unit.name,
  cycle: (cycle, interval) => '$interval ${cycle.name}',
  mood: (mood) => mood.name,
  question: (prompt) => prompt.name,
);

void main() {
  test('an empty app claims nothing', () async {
    final data = await TestVault().snapshot();
    final report = PeriodReport(data, DayRange.week(data.today));
    expect(report.isEmpty, isTrue);
    expect(report.score, isNull);
    expect(report.taskRate, isNull);
    expect(report.habitRate, isNull);
    expect(report.mood, isNull);
    expect(buildTimeline(data, DateTime(2026, 3, 11, 9)), isEmpty);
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
    final timeline = buildTimeline(data, v.now);
    expect(
      timeline.where((m) => m.kind == TimelineKind.task).length,
      data.tasks.where((t) => t.task.isDone).length,
    );
    expect(timeline.where((m) => m.kind == TimelineKind.focus).length, data.sessions.length);
  });

  test('the timeline does not tell what is still to come', () async {
    final v = TestVault(DateTime(2026, 7, 22, 14, 20));
    for (final (title, minutes) in [('Lunch', 12 * 60), ('Cinema', 20 * 60), ('Fair', null)]) {
      await v.events.save(
        EventDraft(
          title: title,
          startDay: v.today,
          endDay: v.today,
          startMinutes: minutes,
          hue: Hue.sky,
        ),
      );
    }
    final data = await v.snapshot();
    List<String> titles(DateTime now) => [
      for (final moment in buildTimeline(data, now)) moment.title,
    ];
    expect(titles(v.now), ['Lunch', 'Fair']);
    expect(titles(DateTime(2026, 7, 22, 21)), ['Cinema', 'Lunch', 'Fair']);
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

  test('something tried out long ago does not lower the score any more', () async {
    final v = TestVault(DateTime(2026, 1, 5, 9));
    await v.journal.save(JournalDraft(day: v.today, highlight: 'Just trying'));
    Future<int?> scoreOf(DateTime at) async {
      v.now = at;
      final id = await v.tasks.save(TaskDraft(title: 'Task', dueDay: v.today));
      await v.tasks.setDone(id, done: true);
      return PeriodReport(await v.snapshot(), DayRange.single(v.today)).score;
    }

    expect(await scoreOf(DateTime(2026, 1, 20, 9)), 80, reason: 'still in use');
    expect(await scoreOf(DateTime(2026, 3, 11, 9)), 100);
  });

  test('days before the first time do not count as missed', () async {
    final v = TestVault(DateTime(2026, 7, 21, 9));
    final year = DayRange(Day(2026, 1, 1), Day(2026, 12, 31));
    await v.journal.save(JournalDraft(day: v.today, highlight: 'My first day'));
    expect(PeriodReport(await v.snapshot(), year).score, 100);
    v.now = DateTime(2026, 7, 22, 9);
    expect(PeriodReport(await v.snapshot(), year).score, 50);
    expect(PeriodReport(await v.snapshot(), DayRange.month(Day(2026, 6, 1))).score, isNull);
  });

  test('a year is summed up month by month', () async {
    final v = TestVault(DateTime(2026, 7, 22, 14, 20));
    await SampleData(v.db, english, v.now).load();
    final data = await v.snapshot();
    final year = YearSummary(PeriodReport(data, DayRange(Day(2026, 1, 1), Day(2026, 12, 31))));
    expect(year.months, hasLength(12));
    expect(year.months.first.range, DayRange.month(Day(2026, 1, 1)));
    int sum(int Function(PeriodReport) of) => year.months.fold(0, (total, r) => total + of(r));
    expect(sum((r) => r.completedTasks.length), year.report.completedTasks.length);
    expect(sum((r) => r.focusSeconds), year.report.focusSeconds);
    expect(year.badges, data.unlocks.length);
    expect(year.bestMonth!.score, year.months.map((m) => m.score ?? 0).reduce(max));
    expect(year.keptHabit!.days, lessThanOrEqualTo(year.checkIns));

    final empty = YearSummary(PeriodReport(data, DayRange(Day(2020, 1, 1), Day(2020, 12, 31))));
    expect((empty.checkIns, empty.bestMonth, empty.keptHabit), (0, null, null));
  });

  test('the past comes back on the same day', () async {
    final v = TestVault(DateTime(2024, 3, 31, 9));
    Future<void> write(String text) =>
        v.journal.save(JournalDraft(day: v.today, highlight: text));
    await write('Two years');
    v.now = DateTime(2025, 3, 31, 9);
    await write('One year');
    v.now = DateTime(2025, 9, 30, 9);
    await write('Not the same day');
    v.now = DateTime(2026, 2, 28, 9);
    await write('February has no 31st');
    v.now = DateTime(2026, 3, 31, 9);
    await write('Today');
    final memories = memoriesOf(await v.snapshot());
    expect(memories.map((m) => m.monthsAgo), [12, 24]);
    expect(memories.map((m) => m.day), [Day(2025, 3, 31), Day(2024, 3, 31)]);
    expect(memories.first.moments, hasLength(1));

    v.now = DateTime(2026, 4, 30, 9);
    expect(memoriesOf(await v.snapshot()), isEmpty);
    v.now = DateTime(2025, 10, 30, 9);
    expect(memoriesOf(await v.snapshot()).single.monthsAgo, 1);
  });

  test('the arc of the day follows the hours of the user', () {
    expect(const DayHours().passed(6 * 60), 0);
    expect(const DayHours(start: 480, end: 960).passed(720), 0.5);
    expect(const DayHours(start: 480, end: 960).passed(60), 0);
    expect(const DayHours(start: 480, end: 960).passed(1200), 1);
    // Whoever goes to bed after midnight is done at midnight.
    expect(const DayHours(start: 720, end: 120).passed(1080), 0.5);
  });

  test('postponed tasks appear in the week they were moved', () async {
    final v = TestVault();
    final id = await v.tasks.save(TaskDraft(title: 'Call', dueDay: v.today));
    await v.tasks.reschedule([id], v.today.addDays(9));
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
    ReminderPlanner planner(DateTime now, [AppSettings? settings]) => ReminderPlanner(
      now: now,
      settings: settings ?? AppSettings().having(Setting.mutedTopics, {ReminderTopic.backup}),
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
      final plan = planner(v.now).plan(data);
      expect(plan.single.title, 'Later');
      expect(plan.single.when, DateTime(2026, 3, 11, 11, 30));
      expect(plan.single.route, startsWith('/tasks/'));
      final muted = AppSettings().having(Setting.mutedTopics, {
        ReminderTopic.tasks,
        ReminderTopic.backup,
      });
      expect(planner(v.now, muted).plan(data), isEmpty);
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
      final plan = planner(v.now).plan(await v.snapshot());
      expect(plan.length, ReminderPlanner.horizonDays - 1);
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
      final plan = planner(v.now).plan(await v.snapshot());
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
      words: _words,
    ).build(CsvKind.tasks);
    expect(csv, contains('"\'=HYPERLINK(""x"")","a, b"'));
    expect(csv.codeUnitAt(0), 0xFEFF);
  });

  test('spreadsheets of languages with a decimal comma can be opened at once', () async {
    final v = TestVault();
    await v.finance.saveEntry(
      LedgerDraft(kind: EntryKind.expense, amount: 12500, day: v.today, description: 'a;b'),
    );
    final csv = CsvExport(
      data: await v.snapshot(),
      formats: Formats(
        l10n: lookupAppLocalizations(parseLocale('de')),
        currency: 'EUR',
        use24Hour: true,
      ),
      categories: const {},
      words: _words,
    ).build(CsvKind.money);
    final line = csv.trim().split('\r\n').last;
    expect(line, contains(';'));
    expect(line, contains('12,50'));
    expect(line, contains('"a;b"'));
  });

  group('tables', () {
    late TestVault v;
    setUp(() => v = TestVault());
    Future<List<List<String>>> table(CsvKind kind) async {
      final csv = CsvExport(
        data: await v.snapshot(),
        formats: Formats(l10n: english, currency: 'USD', use24Hour: true),
        categories: {
          for (final category in await v.categories.watchAll().first) category.id: category,
        },
        words: _words,
      ).build(kind);
      return [for (final line in csv.trim().split('\r\n')) line.split(',')];
    }

    test('an entry with several categories has a row for each', () async {
      final [food, home] = [
        await v.category(CategoryModule.expense, 'groceries'),
        await v.category(CategoryModule.expense, 'housing'),
      ];
      final cash = await v.finance.saveAccount(
        const AccountDraft(name: 'Cash', openingBalance: 0, icon: 'wallet', hue: Hue.sky),
      );
      final bank = await v.finance.saveAccount(
        const AccountDraft(name: 'Bank', openingBalance: 0, icon: 'wallet', hue: Hue.sky),
      );
      await v.finance.saveEntry(
        LedgerDraft(
          kind: EntryKind.expense,
          amount: 50000,
          day: v.today,
          categoryId: food,
          accountId: cash,
          parts: [(categoryId: home, amount: 15000)],
        ),
      );
      await v.finance.saveTransfer(
        TransferDraft(fromId: bank, toId: cash, amount: 20000, day: v.today),
      );
      final rows = await table(CsvKind.money);
      expect([for (final row in rows.skip(1)) row[2]], ['35.00', '15.00']);
      expect(rows.last.last, 'Cash');
      expect((await table(CsvKind.transfers)).last.take(4), [
        '2026-03-11',
        'Bank',
        'Cash',
        '20.00',
      ]);
    });

    test('goals, journal and subscriptions have tables of their own', () async {
      await v.goals.save(
        GoalDraft(
          title: 'Read',
          hue: Hue.sky,
          startDay: v.today,
          tracking: GoalTracking.value,
          startValue: 0,
          targetValue: 12,
          unit: 'books',
        ),
      );
      await v.goals.setValue(1, 3);
      final goals = await table(CsvKind.goals);
      expect(goals[1].first, 'Read');
      expect(goals[1], containsAllInOrder(['25', '0', '3', '12', 'books']));
      expect(goals[1], hasLength(goals.first.length));

      await v.journal.save(
        JournalDraft(
          day: v.today,
          mood: Mood.good,
          rating: 8,
          highlight: 'Sun',
          answers: const {JournalPrompt.learned: 'Patience'},
        ),
      );
      final journal = await table(CsvKind.journal);
      expect(journal.last, ['2026-03-11', 'good', '8', 'Sun', 'Patience', '']);

      await v.finance.saveSubscription(
        SubscriptionDraft(
          name: 'Music',
          amount: 9990,
          cycle: BillingCycle.monthly,
          hue: Hue.sky,
          startDay: v.today.addDays(3),
        ),
      );
      final subscriptions = await table(CsvKind.subscriptions);
      expect(subscriptions.last, containsAllInOrder(['Music', '9.99', 'USD', '1 monthly']));
      expect(subscriptions.last, hasLength(subscriptions.first.length));
    });

    test('tasks come with their steps, time and repetition', () async {
      await v.tasks.save(
        TaskDraft(
          title: 'Clean',
          dueDay: v.today,
          dueMinutes: 545,
          recurrence: const Recurrence(unit: RecurrenceUnit.weekly),
          plannedMinutes: 30,
          subtasks: const [
            SubtaskDraft(title: 'Floor'),
            SubtaskDraft(title: 'Bath', done: true),
          ],
        ),
      );
      final rows = await table(CsvKind.tasks);
      expect(
        rows.last,
        containsAllInOrder(['"☐ Floor\n☑ Bath"', '2026-03-11', '09:05', 'weekly']),
      );
      expect(rows.last, hasLength(rows.first.length));
    });
  });
}
