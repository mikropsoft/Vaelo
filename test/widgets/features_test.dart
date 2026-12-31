import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/app/router.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/domain/recurrence.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/core/system/system_bridge.dart';
import 'package:vaelo/features/calendar/domain/calendar_event.dart';
import 'package:vaelo/features/categories/domain/category.dart';
import 'package:vaelo/features/finance/presentation/budgets_page.dart';
import 'package:vaelo/features/goals/domain/goal.dart';
import 'package:vaelo/features/journal/domain/journal.dart';
import 'package:vaelo/features/search/presentation/search_page.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';
import 'package:vaelo/features/tasks/domain/task.dart';
import 'package:vaelo/features/tasks/presentation/task_detail_page.dart';

import '../support/app_harness.dart';

final _now = DateTime(2026, 7, 22, 14, 20);

void main() {
  setUpAll(loadFonts);
  Finder field(int index) => find.byType(EditableText).hitTestable().at(index);
  Finder label(String text) => find.bySemanticsLabel(text);

  testWidgets('the search leads to what was found', (tester) async {
    final app = await AppHarness.start(tester, now: _now, samples: true);
    await app.tap(label('Search'));
    expect(find.text('What are you looking for?'), findsOneWidget);
    await tester.enterText(field(0), 'zzz');
    await app.settle();
    expect(find.text('Try a different or shorter word.'), findsOneWidget);
    final task = app.container.read(tasksProvider).value!.first.task;
    await tester.enterText(field(0), task.title.toUpperCase());
    await app.settle();
    await app.tap(find.text(task.title).first);
    expect(find.byType(TaskDetailPage).hitTestable(), findsOneWidget);
    expect(find.byType(SearchPage).hitTestable(), findsNothing);
    await app.stop();
  });

  testWidgets('the search knows categories and marks what it found', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await tester.runAsync(() async {
      final categories = await app.container.read(categoryRepositoryProvider).watchAll().first;
      final errands = categories.firstWhere(
        (c) => c.module == CategoryModule.task && c.presetKey == 'errands',
      );
      final tasks = app.container.read(taskRepositoryProvider);
      await tasks.save(
        TaskDraft(
          title: 'Call the doctor',
          description: '${'Bring all the papers. ' * 8}Ask about the vaccination for Kenya.',
          categoryId: errands.id,
        ),
      );
      await tasks.save(const TaskDraft(title: 'Call Mum'));
    });
    await app.tap(label('Search'));
    Future<void> search(String text) async {
      await tester.enterText(field(0), text);
      await app.settle();
    }

    await search('call');
    expect(find.text('Call the doctor'), findsOneWidget);
    expect(find.text('Call Mum'), findsOneWidget);
    await search('errands call');
    expect(find.text('Call the doctor'), findsOneWidget);
    expect(find.text('Call Mum'), findsNothing);
    await search('kenya');
    final excerpt = find.textContaining('vaccination for Kenya');
    expect(excerpt, findsOneWidget, reason: 'shows where the word is');
    final marked = <String>[];
    tester.widget<Text>(excerpt).textSpan!.visitChildren((span) {
      if (span is TextSpan && span.style?.backgroundColor != null) marked.add(span.text!);
      return true;
    });
    expect(marked, ['Kenya']);
    await app.stop();
  });

  testWidgets('today looks back at the same day of the past', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await tester.runAsync(
      () => app.container
          .read(journalRepositoryProvider)
          .save(JournalDraft(day: Day(2025, 7, 22), highlight: 'We moved to the sea')),
    );
    await app.dismissCelebrations();
    await app.scrollTo(find.text('On this day'));
    expect(find.textContaining('1 year ago'), findsOneWidget);
    await app.tap(find.text('We moved to the sea'));
    expect(app.container.read(routerProvider).state.uri.path, '/journal/2025-07-22');
    await app.stop();
  });

  testWidgets('the statistics sum up a whole year', (tester) async {
    final app = await AppHarness.start(tester, now: _now, samples: true);
    await app.go('/statistics');
    await app.tap(find.text('Year'));
    expect(find.text('2026'), findsOneWidget);
    expect(find.text('Your 2026'), findsOneWidget);
    expect(find.text('Strongest month'), findsOneWidget);
    await app.stop();
  });

  testWidgets('a value of a goal can be added for an earlier day', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    final today = Day.of(_now);
    await tester.runAsync(
      () => app.container
          .read(goalRepositoryProvider)
          .save(
            GoalDraft(
              title: 'Run',
              hue: Hue.leaf,
              startDay: today.addDays(-10),
              tracking: GoalTracking.value,
              targetValue: 100,
            ),
          ),
    );
    await app.settle();
    GoalItem goal() => app.container.read(goalsProvider).value!.single;
    await app.go('/goals/${goal().id}');
    await app.tap(find.text('Today').last);
    await app.tap(find.text('20').last);
    await tester.enterText(field(0), '30');
    await app.tap(find.text('Update value').last);
    expect(goal().values.single.day, today.addDays(-2));
    expect(goal().values.single.value, 30);
    await app.stop();
  });

  testWidgets('the search reads weekly reviews and intentions too', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    final week = DayRange.week(Day.of(_now), DateTime.monday);
    await tester.runAsync(() async {
      final reviews = app.container.read(reviewRepositoryProvider);
      await reviews.saveReview(
        weekStart: week.start.addDays(-7),
        wins: 'Climbed a mountain',
        lessons: '',
      );
      await reviews.addIntention(week.start, 'Call grandma');
    });
    await app.dismissCelebrations();
    await app.tap(label('Search'));
    await tester.enterText(field(0), 'mountain');
    await app.settle();
    expect(find.text('Climbed a mountain'), findsOneWidget);
    await tester.enterText(field(0), 'grandma');
    await app.settle();
    await app.tap(find.text('Call grandma'));
    expect(find.byType(SearchPage).hitTestable(), findsNothing);
    expect(find.text('Call grandma'), findsOneWidget);
    await app.stop();
  });

  testWidgets('a paused habit waits and can go on', (tester) async {
    final app = await AppHarness.start(tester, now: _now, samples: true);
    final habit = app.container.read(habitsProvider).value!.firstWhere((h) => !h.isArchived);
    await app.go('/habits/${habit.id}');
    await app.scrollTo(find.text('Pause'));
    await app.tap(find.text('Pause'));
    await app.tap(find.text('Until I resume it'));
    var progress = app.container.read(snapshotProvider).value!.habitProgress;
    expect(progress.firstWhere((p) => p.habit.id == habit.id).pauses, hasLength(1));
    await app.go('/habits');
    expect(find.textContaining('Paused'), findsWidgets);
    await app.go('/habits/${habit.id}');
    await app.scrollTo(find.text('Resume'));
    await app.tap(find.text('Resume'));
    progress = app.container.read(snapshotProvider).value!.habitProgress;
    expect(
      progress
          .firstWhere((p) => p.habit.id == habit.id)
          .isPausedOn(progress.first.habit.startDay),
      isFalse,
    );
    await app.stop();
  });

  testWidgets('one day of a repeating event can be deleted', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    final events = app.container.read(eventRepositoryProvider);
    final today = app.container.read(todayProvider);
    await tester.runAsync(
      () => events.save(
        EventDraft(
          title: 'Choir',
          startDay: today,
          endDay: today,
          hue: Hue.sky,
          recurrence: const Recurrence(unit: RecurrenceUnit.daily),
        ),
      ),
    );
    await app.dismissCelebrations();
    CalendarEvent event() => app.container.read(eventsProvider).value!.single;
    await app.go('/calendar');
    await app.scrollTo(find.text('Choir').first);
    await app.tap(find.text('Choir').first);
    await app.tap(label('Delete'));
    await app.tap(find.textContaining('Only '));
    expect(event().startsOn(today), isFalse);
    expect(event().startsOn(today.addDays(1)), isTrue);
    await app.tap(find.text('Undo'));
    expect(event().startsOn(today), isTrue);
    await app.stop();
  });

  testWidgets('shortcuts open the right thing', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    expect(app.system.shortcuts.keys, {
      AppEntry.task,
      AppEntry.note,
      AppEntry.expense,
      AppEntry.focus,
    });
    app.system.onOpen!(AppEntry.task);
    await app.settle();
    expect(find.text('New task'), findsWidgets);
    await tester.binding.handlePopRoute();
    await app.settle();
    app.system.onOpen!(AppEntry.focus);
    await app.settle();
    expect(find.text('Start focusing'), findsOneWidget);
    app.system.onRoute!('/finance/budgets');
    await app.settle();
    expect(find.byType(BudgetsPage), findsOneWidget);
    app.system.onRoute!('/finance/budgets');
    await app.settle();
    expect(find.byType(BudgetsPage, skipOffstage: false), findsOneWidget);
    app.system.onOpen!(AppEntry.today);
    await app.settle();
    expect(find.text('Good afternoon'), findsOneWidget);
    await app.stop();
  });

  testWidgets('the calendar follows the chosen first day of the week', (tester) async {
    final app = await AppHarness.start(
      tester,
      now: _now,
      settings: AppSettings()
          .having(Setting.onboarded, true)
          .having(Setting.firstWeekday, DateTime.sunday),
    );
    await app.go('/calendar');
    double left(String day) => tester.getTopLeft(find.text(day).first).dx;
    expect(left('19'), lessThan(left('20')), reason: 'Sunday the 19th opens the row');
    expect(
      tester.getTopLeft(find.text('19').first).dy,
      tester.getTopLeft(find.text('25').first).dy,
    );
    await app.stop();
  });

  testWidgets('sample data can be removed again', (tester) async {
    final app = await AppHarness.start(tester, now: _now, samples: true);
    await app.go('/settings/data');
    await app.scrollTo(find.text('Delete sample data'));
    await app.tap(find.text('Delete sample data'));
    await app.tap(find.text('Delete').last);
    await app.settle();
    expect(app.container.read(tasksProvider).value, isEmpty);
    expect(app.container.read(settingsProvider).onboarded, isTrue);
    expect(find.text('Delete sample data'), findsNothing);
    await app.stop();
  });
}
