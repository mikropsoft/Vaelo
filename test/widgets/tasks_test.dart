import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/features/calendar/domain/calendar_event.dart';
import 'package:vaelo/features/habits/domain/habit.dart';
import 'package:vaelo/features/habits/presentation/habit_check.dart';
import 'package:vaelo/features/tasks/domain/recurrence.dart';
import 'package:vaelo/features/tasks/domain/task.dart';
import 'package:vaelo/features/tasks/domain/task_filters.dart';

import '../support/app_harness.dart';

final _now = DateTime(2026, 7, 22, 14, 20);
final _today = Day(2026, 7, 22);

/// Many tasks at once, and single dates of what repeats.
void main() {
  setUpAll(loadFonts);
  Finder label(String text) => find.bySemanticsLabel(text);
  Finder field(int index) => find.byType(EditableText).hitTestable().at(index);

  Future<void> add(AppHarness app, List<TaskDraft> tasks) async {
    await app.tester.runAsync(() async {
      for (final task in tasks) {
        await app.container.read(taskRepositoryProvider).save(task);
      }
    });
    await app.settle();
  }

  List<Task> stored(AppHarness app) => [
    for (final item in app.container.read(tasksProvider).value!) item.task,
  ];

  testWidgets('several tasks are moved, finished and deleted together', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await add(app, [
      for (final title in ['A', 'B', 'C']) TaskDraft(title: title, dueDay: _today),
    ]);
    await app.go('/tasks');
    await app.tap(label('Select tasks'));
    await app.tap(find.text('A'));
    await app.tap(find.text('B'));
    expect(find.text('2 selected'), findsWidgets);

    await app.tap(find.text('Done').last);
    expect(
      {for (final t in stored(app)) t.title: t.isDone},
      {'A': true, 'B': true, 'C': false},
    );
    expect(find.textContaining('selected'), findsNothing);
    await app.tap(find.text('Undo'));
    expect(stored(app).any((t) => t.isDone), isFalse);
    await app.dismissCelebrations();

    await app.tap(label('Select tasks'));
    await app.tap(label('Select all'));
    expect(find.text('3 selected'), findsWidgets);
    await app.tap(find.text('Delete').last);
    await app.tap(find.text('Delete').last);
    expect(stored(app), isEmpty);
    await app.tap(find.text('Undo'));
    expect(stored(app), hasLength(3));

    await app.tap(label('Select tasks'));
    await tester.binding.handlePopRoute();
    await app.settle();
    expect(find.textContaining('selected'), findsNothing, reason: 'back ends the selection');
    expect(find.text('C'), findsOneWidget);
    await app.stop();
  });

  testWidgets('the chosen order is kept', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await add(app, [
      TaskDraft(title: 'Beta', dueDay: _today),
      TaskDraft(title: 'Alpha', dueDay: _today, priority: TaskPriority.high),
      TaskDraft(title: 'Gamma', dueDay: _today, dueMinutes: 600),
    ]);
    await app.go('/tasks');
    List<String> shown() {
      final titles = ['Alpha', 'Beta', 'Gamma'];
      return titles..sort((a, b) {
        double top(String text) => tester.getTopLeft(find.text(text)).dy;
        return top(a).compareTo(top(b));
      });
    }

    Future<void> sortBy(String order) async {
      await app.tap(label('Filter'));
      await app.tap(find.text(order).first);
      await tester.binding.handlePopRoute();
      await app.settle();
    }

    await sortBy('Title');
    expect(shown(), ['Alpha', 'Beta', 'Gamma']);
    await sortBy('Due date');
    expect(shown().first, 'Gamma', reason: 'what has a time comes first');
    await sortBy('Priority');
    expect(shown().first, 'Alpha');
    await app.restart();
    expect(app.container.read(settingsProvider).taskOrder, TaskOrder.priority);
    await app.stop();
  });

  testWidgets('one date of a repeating task can be skipped', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await add(app, [
      TaskDraft(
        title: 'Water the plants',
        dueDay: _today,
        recurrence: const Recurrence(unit: RecurrenceUnit.weekly),
      ),
    ]);
    await app.go('/tasks/${stored(app).single.id}');
    await app.tap(label('Delete'));
    await app.tap(find.textContaining('Only '));
    expect(stored(app).single.dueDay, _today.addDays(7));
    await app.tap(find.text('Undo'));
    expect(stored(app).single.dueDay, _today);
    await app.stop();
  });

  testWidgets('a task can come on a weekday of the month and end some time', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    // The 22nd of July 2026 is the fourth Wednesday, and not the last one.
    await add(app, [TaskDraft(title: 'Book club', dueDay: _today)]);
    await app.go('/tasks/${stored(app).single.id}');
    await app.tap(label('Edit'));
    await app.tap(find.text('Repeat').last);
    await app.tap(find.text('Month'));
    await app.tap(find.text('Which day'));
    expect(find.text('Last Wednesday'), findsNothing);
    await app.tap(find.text('Fourth Wednesday'));
    await app.tap(find.text('Done').last);
    await app.tap(find.text('Repeat until'));
    await app.tap(find.text('A number of times'));
    await app.tap(label('Decrease').last);
    await app.tap(find.text('Done').last);
    await app.tap(find.text('Save').last);
    final task = stored(app).single;
    expect(task.recurrence!.monthWeekday, const MonthWeekday(4, DateTime.wednesday));
    expect(task.timesLeft, 9);
    expect(task.nextDue(_today), Day(2026, 8, 26));

    await app.tap(label('Edit'));
    await app.tap(find.text('Repeat').last);
    await app.tap(label('Count from completion').last);
    await app.tap(find.text('Done').last);
    await app.tap(find.text('Save').last);
    expect(stored(app).single.recurrence!.afterDone, isTrue);
    await app.stop();
  });

  testWidgets('a message with a way back stays long enough', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await add(app, [TaskDraft(title: 'Call', dueDay: _today)]);
    Future<void> delete() async {
      await app.go('/tasks/${stored(app).single.id}');
      await app.tap(label('Delete'));
      await app.tap(find.text('Delete').last);
      expect(find.text('Undo'), findsOneWidget);
    }

    await delete();
    await tester.pump(const Duration(seconds: 5));
    await app.tap(find.text('Undo'));
    expect(stored(app), hasLength(1));

    // Screen readers and switches need far more time to get there.
    tester.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(
      accessibleNavigation: true,
    );
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await app.settle();
    await delete();
    await tester.pump(const Duration(seconds: 40));
    await app.tap(find.text('Undo'));
    expect(stored(app), hasLength(1));
    await app.stop();
  });

  testWidgets('an event can change from one of its dates on', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await tester.runAsync(
      () => app.container
          .read(eventRepositoryProvider)
          .save(
            EventDraft(
              title: 'Course',
              startDay: _today.addDays(-7),
              endDay: _today.addDays(-7),
              hue: Hue.sky,
              recurrence: const Recurrence(unit: RecurrenceUnit.weekly),
            ),
          ),
    );
    await app.dismissCelebrations();
    List<CalendarEvent> events() =>
        [...app.container.read(eventsProvider).value!]
          ..sort((a, b) => a.startDay.compareTo(b.startDay));
    await app.go('/calendar?day=${_today.iso}');
    await app.tap(find.text('Course').first);
    await tester.enterText(field(0), 'New course');
    await app.tap(find.text('Save').last);
    await app.tap(find.text('Jul 22 and later'));
    final [before, after] = events();
    expect((before.title, before.untilDay), ('Course', _today.addDays(-1)));
    expect((after.title, after.startDay, after.repeats), ('New course', _today, true));

    // On the first date of the new one, that would be the same as all of them.
    await app.tap(find.text('New course').first);
    await app.tap(label('Delete'));
    expect(find.text('Jul 22 and later'), findsNothing);
    await app.stop();
  });

  testWidgets('one date of a repeating event can be changed on its own', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await tester.runAsync(
      () => app.container
          .read(eventRepositoryProvider)
          .save(
            EventDraft(
              title: 'Course',
              startDay: _today.addDays(-7),
              endDay: _today.addDays(-7),
              startMinutes: 600,
              endMinutes: 660,
              hue: Hue.sky,
              recurrence: const Recurrence(unit: RecurrenceUnit.weekly),
            ),
          ),
    );
    await app.dismissCelebrations();
    List<CalendarEvent> events() => app.container.read(eventsProvider).value!;
    await app.go('/calendar?day=${_today.iso}');
    await app.tap(find.text('Course').first);
    await tester.enterText(field(0), 'Course outside');
    await app.tap(find.text('Save').last);
    expect(find.text('What should change?'), findsOneWidget);
    await app.tap(find.textContaining('Only '));
    final [series, single] = events()..sort((a, b) => a.startDay.compareTo(b.startDay));
    expect(series.title, 'Course');
    expect(series.skippedDays, {_today});
    expect((single.title, single.startDay, single.repeats), ('Course outside', _today, false));
    await app.stop();
  });

  testWidgets('one tap too many does not clear a counted habit', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    late int id;
    await tester.runAsync(() async {
      id = await app.container
          .read(habitRepositoryProvider)
          .save(
            HabitDraft(
              name: 'Water',
              hue: Hue.sky,
              icon: 'drop',
              targetCount: 3,
              unit: 'glasses',
              startDay: _today,
            ),
          );
    });
    await app.settle();
    int count() => app.container
        .read(snapshotProvider)
        .value!
        .habitProgress
        .singleWhere((h) => h.habit.id == id)
        .countOn(_today);
    await app.go('/habits');
    for (var i = 0; i < 4; i++) {
      await tester.tap(find.byType(HabitCheck).last);
      await app.settle();
      await app.dismissCelebrations();
    }
    expect(count(), 3);
    await app.stop();
  });
}
