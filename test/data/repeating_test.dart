import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/failures.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/domain/recurrence.dart';
import 'package:vaelo/core/l10n/formats.dart';
import 'package:vaelo/features/achievements/domain/experience.dart';
import 'package:vaelo/features/calendar/domain/agenda.dart';
import 'package:vaelo/features/calendar/domain/calendar_event.dart';
import 'package:vaelo/features/finance/domain/finance.dart';
import 'package:vaelo/features/habits/domain/habit.dart';
import 'package:vaelo/features/onboarding/data/sample_data.dart';
import 'package:vaelo/features/onboarding/data/sample_store.dart';
import 'package:vaelo/features/search/domain/search.dart';
import 'package:vaelo/features/tasks/domain/task.dart';

import '../support/test_vault.dart';

void main() {
  test('an event never ends before it begins', () async {
    final v = TestVault();
    final start = v.today.addDays(20);
    await v.events.save(
      EventDraft(
        title: 'Course',
        startDay: start,
        endDay: start,
        hue: Hue.sky,
        recurrence: const Recurrence(unit: RecurrenceUnit.weekly),
        untilDay: v.today,
      ),
    );
    final event = (await v.events.watchAll().first).single;
    expect(event.within(DayRange(v.today, v.today.addDays(365))), hasLength(1));
  });

  test('skipping a date of a task starts its steps afresh, and can be undone', () async {
    final v = TestVault();
    final id = await v.tasks.save(
      TaskDraft(
        title: 'Clean',
        dueDay: v.today,
        recurrence: const Recurrence(unit: RecurrenceUnit.weekly),
        subtasks: const [SubtaskDraft(title: 'Kitchen')],
      ),
    );
    Future<TaskItem> item() async => (await v.tasks.watchAll().first).single;
    await v.tasks.setSubtaskDone((await item()).subtasks.single.id, done: true);
    final move = await v.tasks.skip(id);
    expect((await item()).task.dueDay, v.today.addDays(7));
    expect((await item()).subtasks.single.done, isFalse);
    expect(await v.xp(XpSource.task), isEmpty, reason: 'skipping is not doing');
    expect(await v.tasks.watchPostponements().first, isEmpty, reason: 'nor putting off');
    await v.tasks.undoReschedule([move!]);
    expect((await item()).task.dueDay, v.today);
    expect((await item()).subtasks.single.done, isTrue);
    final once = await v.tasks.save(const TaskDraft(title: 'Once'));
    expect(await v.tasks.skip(once), isNull);
  });

  group('a repeating event', () {
    EventDraft lesson(TestVault v, {int? id, Day? until}) => EventDraft(
      id: id,
      title: 'Lesson',
      startDay: v.today,
      endDay: v.today,
      startMinutes: 600,
      endMinutes: 660,
      hue: Hue.sky,
      recurrence: const Recurrence(unit: RecurrenceUnit.weekly),
      untilDay: until,
    );
    Future<List<Day>> days(TestVault v) async => [
      for (final date in (await v.events.watchAll().first).single.within(
        DayRange(v.today, v.today.addDays(35)),
      ))
        date.startDay,
    ];

    test('is in the calendar on each of its days', () async {
      final v = TestVault();
      await v.events.save(lesson(v, until: v.today.addDays(21)));
      expect(await days(v), [for (var week = 0; week < 4; week++) v.today.addDays(week * 7)]);
      final data = await v.snapshot();
      expect(agendaFor(data, v.today.addDays(14)), hasLength(1));
      expect(agendaFor(data, v.today.addDays(15)), isEmpty);
      expect(agendaFor(data, v.today.addDays(28)), isEmpty);
    });

    test('can miss a single day', () async {
      final v = TestVault();
      final id = await v.events.save(lesson(v));
      final second = v.today.addDays(7);
      final cut = await v.events.deleteDate(id, second);
      expect(await days(v), hasLength(5));
      expect(await days(v), isNot(contains(second)));
      await v.events.saveSeries(lesson(v, id: id), from: v.today);
      expect(await days(v), isNot(contains(second)), reason: 'also after an edit');
      await v.trash.restore(cut!);
      expect(await days(v), hasLength(6));
      expect(await v.trash.watchAll().first, isEmpty);
    });

    test('keeps its deleted dates when the whole series moves', () async {
      final v = TestVault();
      final id = await v.events.save(lesson(v, until: v.today.addDays(28)));
      final cut = await v.events.deleteDate(id, v.today.addDays(7));
      final there = v.today.addDays(1);
      // The third date is dragged to the next day, and all others follow.
      await v.events.saveSeries(
        EventDraft(
          id: id,
          title: 'Lesson',
          startDay: v.today.addDays(15),
          endDay: v.today.addDays(15),
          startMinutes: 600,
          endMinutes: 660,
          hue: Hue.sky,
          recurrence: const Recurrence(unit: RecurrenceUnit.weekly),
          untilDay: v.today.addDays(28),
        ),
        from: v.today.addDays(14),
      );
      expect(await days(v), [
        for (final week in [0, 2, 3, 4]) there.addDays(week * 7),
      ]);
      await v.trash.restore(cut!);
      expect(await days(v), contains(there.addDays(7)), reason: 'where the others are now');
    });

    test('can change from one of its dates on', () async {
      final v = TestVault();
      final id = await v.events.save(lesson(v));
      await v.events.deleteDate(id, v.today.addDays(28));
      final third = v.today.addDays(14);
      final next = await v.events.saveFollowing(
        EventDraft(
          id: id,
          title: 'New room',
          startDay: third.addDays(1),
          endDay: third.addDays(1),
          hue: Hue.sky,
          recurrence: const Recurrence(unit: RecurrenceUnit.weekly),
        ),
        from: third,
      );
      expect(next, isNot(id));
      final events = await v.events.watchAll().first;
      List<Day> of(int id) => [
        for (final date
            in events
                .firstWhere((e) => e.id == id)
                .within(DayRange(v.today, v.today.addDays(36))))
          date.startDay,
      ];
      expect(of(id), [v.today, v.today.addDays(7)]);
      expect(of(next), [
        for (final days in [15, 22, 36]) v.today.addDays(days),
      ]);
    });

    test('can end before one of its dates and go on again', () async {
      final v = TestVault();
      final id = await v.events.save(lesson(v, until: v.today.addDays(21)));
      final cut = await v.events.deleteDate(id, v.today.addDays(14), following: true);
      expect(await days(v), [v.today, v.today.addDays(7)]);
      await v.trash.restore(cut!);
      expect(await days(v), hasLength(4), reason: 'and it still ends where it did');
      // From the first date on is all of it.
      final all = await v.events.deleteDate(id, v.today, following: true);
      expect(await v.events.watchAll().first, isEmpty);
      await v.trash.restore(all!);
      expect(await days(v), hasLength(4));
    });

    test('leaves its deleted dates in the trash when it is gone itself', () async {
      final v = TestVault();
      final id = await v.events.save(lesson(v));
      final cut = await v.events.deleteDate(id, v.today.addDays(7));
      final whole = await v.events.delete(id);
      await expectLater(v.trash.restore(cut!), throwsA(isA<RestoreConflict>()));
      await v.trash.restore(whole!);
      await v.trash.restore(cut);
      expect(await days(v), hasLength(6));
    });

    test('can last over midnight', () async {
      final v = TestVault();
      await v.events.save(
        EventDraft(
          title: 'Night shift',
          startDay: v.today,
          endDay: v.today.addDays(1),
          startMinutes: 1320,
          endMinutes: 360,
          hue: Hue.sky,
          recurrence: const Recurrence(unit: RecurrenceUnit.weekly),
        ),
      );
      final event = (await v.events.watchAll().first).single;
      expect(event.on(v.today.addDays(8))!.startDay, v.today.addDays(7));
      expect(event.on(v.today.addDays(9)), isNull);
    });
  });

  test('regular income is booked like a subscription, the other way round', () async {
    final v = TestVault(DateTime(2026, 1, 15, 9));
    await v.finance.saveSubscription(
      SubscriptionDraft(
        name: 'Salary',
        amount: 250000,
        kind: EntryKind.income,
        cycle: BillingCycle.monthly,
        hue: Hue.leaf,
        startDay: v.today,
      ),
    );
    v.now = DateTime(2026, 3, 16, 9);
    await v.finance.bookDueRenewals();
    await v.finance.bookDueRenewals();
    final entries = (await v.snapshot()).entries;
    expect(entries.map((e) => e.day).toSet(), {
      Day(2026, 1, 15),
      Day(2026, 2, 15),
      Day(2026, 3, 15),
    });
    expect(entries, hasLength(3));
    expect(entries.every((e) => e.kind == EntryKind.income && e.amount == 250000), isTrue);
  });

  test('habits stay in the order they were put in', () async {
    final v = TestVault();
    final ids = [
      for (final name in ['A', 'B', 'C'])
        await v.habits.save(
          HabitDraft(name: name, hue: Hue.leaf, icon: 'leaf', startDay: v.today),
        ),
    ];
    await v.habits.reorder([ids[2], ids[0], ids[1]]);
    await v.habits.save(HabitDraft(name: 'D', hue: Hue.leaf, icon: 'leaf', startDay: v.today));
    expect([for (final h in (await v.snapshot()).habits) h.name], ['C', 'A', 'B', 'D']);
  });

  group('sample data', () {
    test('leaves nothing behind when it is removed', () async {
      final v = TestVault(DateTime(2026, 7, 22, 14, 20));
      final store = SampleStore(v.db);
      expect(await store.watchAny().first, isFalse);
      await SampleData(v.db, english, v.now).load();
      expect(await store.watchAny().first, isTrue);
      final open = (await v.snapshot()).tasks.firstWhere(
        (t) => !t.task.isDone && t.task.recurrence != null,
      );
      await v.tasks.setDone(open.id, done: true);
      v.now = v.now.add(const Duration(days: 40));
      await v.finance.bookDueRenewals();
      await store.remove();

      final data = await v.snapshot();
      expect(await store.watchAny().first, isFalse);
      expect(
        [
          data.tasks,
          data.habits,
          data.goals,
          data.notes,
          data.entries,
          data.subscriptions, //
          data.budgets,
          data.events,
          data.sessions,
          data.journal,
          data.reviews,
          data.intentions,
          data.xp, data.unlocks,
        ].expand((rows) => rows),
        isEmpty,
      );
      expect(await v.trash.watchAll().first, isEmpty);
      expect(await v.tasks.watchTags().first, isEmpty);
      expect(await v.categories.watchAll().first, isNotEmpty);
    });

    test('goes without touching what the user added or changed', () async {
      final v = TestVault(DateTime(2026, 7, 22, 14, 20));
      await SampleData(v.db, english, v.now).load();
      final own = await v.tasks.save(const TaskDraft(title: 'My own'));
      await v.tasks.setDone(own, done: true);
      final habit = (await v.snapshot()).habits.first;
      await v.habits.save(
        HabitDraft(
          id: habit.id,
          name: 'Now mine',
          hue: habit.hue,
          icon: habit.icon,
          schedule: habit.schedule,
          targetCount: habit.targetCount,
          startDay: habit.startDay,
        ),
      );
      await SampleStore(v.db).remove();
      final data = await v.snapshot();
      expect(data.tasks.single.task.title, 'My own');
      expect(data.habits.single.name, 'Now mine');
      expect(data.habitProgress.single.doneDays, isNotEmpty);
      expect(data.xp.map((e) => e.source).toSet(), contains(XpSource.task));
    });
  });

  test('a search looks into every area', () async {
    final v = TestVault(DateTime(2026, 7, 22, 14, 20));
    await SampleData(v.db, english, v.now).load();
    final data = await v.snapshot();
    expect(SearchResults(data, '  ').isEmpty, isTrue);
    expect(SearchResults(data, 'no such thing at all').isEmpty, isTrue);
    for (final (query, found) in <(String, bool Function(SearchResults))>[
      (data.tasks.first.task.title, (r) => r.tasks.isNotEmpty),
      (data.habits.first.name, (r) => r.habits.isNotEmpty),
      (data.goals.first.goal.title, (r) => r.goals.isNotEmpty),
      (data.notes.first.note.title, (r) => r.notes.isNotEmpty),
      (data.events.first.title, (r) => r.events.isNotEmpty),
      (data.subscriptions.first.name, (r) => r.subscriptions.isNotEmpty),
      (
        data.entries.firstWhere((e) => e.description.isNotEmpty).description,
        (r) => r.entries.isNotEmpty,
      ),
      (
        data.journal.firstWhere((j) => j.entry.highlight.isNotEmpty).entry.highlight,
        (r) => r.journal.isNotEmpty,
      ),
    ]) {
      expect(found(SearchResults(data, query.toUpperCase())), isTrue, reason: query);
    }
  });

  test('weeks begin on the chosen day everywhere', () {
    final wednesday = Day(2026, 3, 11);
    for (final (first, start) in [
      (DateTime.monday, Day(2026, 3, 9)),
      (DateTime.sunday, Day(2026, 3, 8)),
      (DateTime.saturday, Day(2026, 3, 7)),
    ]) {
      final formats = Formats(
        l10n: english,
        currency: 'USD',
        use24Hour: true,
        firstWeekday: first,
      );
      expect(formats.week(wednesday), DayRange(start, start.addDays(6)));
    }
  });
}
