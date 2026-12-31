import 'package:flutter/semantics.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/domain/recurrence.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/core/widgets/controls.dart';
import 'package:vaelo/features/calendar/domain/calendar_event.dart';
import 'package:vaelo/features/habits/domain/habit.dart';
import 'package:vaelo/features/habits/presentation/habit_check.dart';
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

  testWidgets('swiping back puts a task off by a day', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await add(app, [TaskDraft(title: 'Call Ada', dueDay: _today.addDays(5))]);
    await app.go('/tasks');
    await app.tap(find.textContaining('Upcoming').first);
    Future<void> swipe() async {
      await tester.drag(find.text('Call Ada'), const Offset(-300, 0));
      await app.settle();
    }

    await swipe();
    expect(stored(app).single.dueDay, _today.addDays(6));
    expect(find.text('Moved to Tuesday'), findsOneWidget);
    await app.tap(find.text('Undo'));
    expect(stored(app).single.dueDay, _today.addDays(5));

    await tester.runAsync(
      () => app.container.read(taskRepositoryProvider).reschedule([
        stored(app).single.id,
      ], _today.addDays(1)),
    );
    await app.settle();
    await swipe();
    expect(stored(app).single.dueDay, _today.addDays(2));
    await app.stop();
  });

  testWidgets('each side of a swipe does what was chosen for it', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await add(app, [TaskDraft(title: 'Call Ada', dueDay: _today)]);
    await app.go('/settings');
    for (final (side, choice) in [
      ('Swipe tasks right', 'Postpone'),
      ('Swipe tasks left', 'Mark as done'),
    ]) {
      await app.scrollTo(find.text(side));
      await app.tap(find.text(side));
      await app.tap(find.text(choice).last);
    }
    await app.go('/tasks');
    await tester.drag(find.text('Call Ada'), const Offset(-300, 0));
    await app.settle();
    expect(stored(app).single.isDone, isTrue);
    await app.tap(find.text('Undo'));
    await app.dismissCelebrations();
    await tester.drag(find.text('Call Ada'), const Offset(300, 0));
    await app.settle();
    expect(stored(app).single.dueDay, _today.addDays(1));
    await app.stop();
  });

  testWidgets('tasks without a day have a view of their own', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await add(app, [
      const TaskDraft(title: 'Some day'),
      TaskDraft(title: 'Today', dueDay: _today),
    ]);
    await app.go('/tasks');
    expect(find.text('Some day'), findsNothing);
    await app.tap(find.textContaining('No date').first);
    expect(find.text('Some day'), findsOneWidget);
    await tester.enterText(field(0), 'Learn to juggle');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await app.settle();
    expect(stored(app).firstWhere((t) => t.title == 'Learn to juggle').dueDay, isNull);
    await app.stop();
  });

  testWidgets('a filter is stored under a name, used and removed', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await add(app, [
      TaskDraft(title: 'Pay rent', dueDay: _today, priority: TaskPriority.high),
      TaskDraft(title: 'Read', dueDay: _today),
    ]);
    await app.go('/tasks');
    await app.tap(label('Filter'));
    await app.tap(find.text('High').last);
    await tester.enterText(field(0), 'Pressing');
    await app.tap(label('Save'));
    await app.tap(find.text('Done').last);
    expect(find.text('Read'), findsNothing);
    await app.tap(find.text('Reset filters'));
    expect(find.text('Read'), findsOneWidget);

    await app.restart();
    await app.go('/tasks');
    await tester.drag(find.byType(ChipRail).hitTestable().first, const Offset(-900, 0));
    await app.settle();
    await app.tap(find.text('Pressing'));
    expect(find.text('Pay rent'), findsOneWidget);
    expect(find.text('Read'), findsNothing);
    await app.tap(label('Filter'));
    await app.tap(label('Remove filter: Pressing'));
    expect(app.container.read(settingsProvider).taskFilters, isEmpty);
    await app.stop();
  });

  testWidgets('several tasks get a priority, a category and a tag together', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await add(app, [
      TaskDraft(title: 'A', dueDay: _today, tags: const ['old']),
      TaskDraft(title: 'B', dueDay: _today),
    ]);
    List<TaskItem> items() =>
        [...app.container.read(tasksProvider).value!]
          ..sort((a, b) => a.task.title.compareTo(b.task.title));
    await app.go('/tasks');
    Future<void> change(String trait) async {
      await app.waitForMessages();
      await app.tap(label('Select tasks'));
      await app.tap(label('Select all'));
      await app.tap(find.text('Change'));
      await app.tap(find.text(trait).last);
    }

    await change('Priority');
    await app.tap(find.text('High').last);
    expect(items().map((t) => t.task.priority), everyElement(TaskPriority.high));
    expect(find.text('2 tasks changed'), findsOneWidget);
    await app.tap(find.text('Undo'));
    expect(items().map((t) => t.task.priority), everyElement(TaskPriority.none));

    await change('Category');
    await app.tap(find.text('Work').last);
    expect({for (final t in items()) t.task.categoryId}, hasLength(1));
    expect(items().first.task.categoryId, isNotNull);

    await change('Add a tag');
    await tester.enterText(field(0), 'garden');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await app.settle();
    await app.tap(find.text('Done').last);
    expect(items().first.tags.map((t) => t.name), unorderedEquals(['old', 'garden']));
    expect(items().last.tags.single.name, 'garden');
    await app.stop();
  });

  testWidgets('a habit reminds at several times of the day', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    final id = await tester.runAsync(
      () => app.container
          .read(habitRepositoryProvider)
          .save(
            HabitDraft(
              name: 'Stretch',
              hue: Hue.sky,
              icon: 'leaf',
              startDay: _today,
              reminderMinutes: 540,
              extraReminders: const [1020],
            ),
          ),
    );
    await app.settle();
    await app.go('/habits/$id');
    await app.tap(label('Edit'));
    await app.tap(find.textContaining(RegExp('9:00.AM, 5:00.PM')));
    expect(find.text('Add a time'), findsOneWidget);
    await app.tap(find.textContaining(RegExp(r'^9:00.AM$')));
    await app.tap(find.text('Clear').last);
    expect(find.textContaining(RegExp(r'^5:00.PM$')), findsOneWidget);
    await app.tap(find.text('Save'));
    expect(app.container.read(habitsProvider).value!.single.reminders, [1020]);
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

  testWidgets('one line is enough for a task with a time, tags and a priority', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/tasks');
    await app.tap(field(0));
    expect(find.textContaining('#word for a tag'), findsOneWidget);
    await tester.enterText(field(0), 'Buy milk 18:30 #home !!!');
    await app.settle();
    expect(find.textContaining('#word for a tag'), findsNothing);
    expect(
      find.textContaining('Today at 6:30'),
      findsOneWidget,
      reason: 'shows what it has read',
    );
    expect(find.text('#home'), findsOneWidget);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await app.settle();
    final item = app.container.read(tasksProvider).value!.single;
    expect(item.task.title, 'Buy milk');
    expect((item.task.dueDay, item.task.dueMinutes), (_today, 18 * 60 + 30));
    expect(item.task.priority, TaskPriority.high);
    expect(item.tags.single.name, 'home');

    await tester.enterText(field(0), 'Call Ada 9:00');
    await app.settle();
    await app.tap(label('New task'));
    expect(find.text('Call Ada'), findsOneWidget, reason: 'the editor goes on from there');
    await app.tap(find.text('Save').last);
    expect(stored(app).singleWhere((t) => t.title == 'Call Ada').dueMinutes, 540);
    await app.stop();
  });

  testWidgets('a day in the line is read, and taken back with a tap', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/tasks');
    await app.tap(field(0));
    await tester.enterText(field(0), 'Call Ada tomorrow 9:00');
    await app.settle();
    expect(find.textContaining('Tomorrow at 9:00'), findsOneWidget);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await app.settle();
    final task = stored(app).single;
    expect((task.title, task.dueDay, task.dueMinutes), ('Call Ada', _today.addDays(1), 540));
    expect(find.text('Task added: Tomorrow'), findsOneWidget, reason: 'this list is for today');

    await app.tap(field(0));
    await tester.enterText(field(0), 'Watch Friday');
    await app.settle();
    await app.tap(label('No date').last);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await app.settle();
    final film = stored(app).singleWhere((t) => t.title != 'Call Ada');
    expect((film.title, film.dueDay), ('Watch Friday', _today));

    await tester.enterText(field(0), 'Pay rent Friday');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await app.settle();
    final rent = stored(app).singleWhere((t) => t.title == 'Pay rent');
    expect(rent.dueDay, _today.addDays(2), reason: 'the choice was for one task');
    await app.stop();
  });

  testWidgets('a task gets steps and another day on its own page', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await add(app, [TaskDraft(title: 'Move house', dueDay: _today)]);
    await app.go('/tasks/${stored(app).single.id}');
    List<String> steps() => [
      for (final step in app.container.read(tasksProvider).value!.single.subtasks) step.title,
    ];
    await app.tap(field(0));
    for (final step in ['Boxes', '  ', 'Van']) {
      await tester.enterText(field(0), step);
      await tester.testTextInput.receiveAction(TextInputAction.next);
      await app.settle();
    }
    expect(steps(), ['Boxes', 'Van']);
    expect(find.text('0 of 2 steps'), findsOneWidget);
    await tester.enterText(field(0), 'Keys');
    await app.settle(2);
    await app.tap(label('Add'));
    expect(steps(), ['Boxes', 'Van', 'Keys']);

    await app.tap(find.text('Due date'));
    await app.tap(find.text('Tomorrow').last);
    expect(stored(app).single.dueDay, _today.addDays(1));
    await app.tap(find.text('Undo'));
    expect(stored(app).single.dueDay, _today);

    await app.tap(find.text('Mark as done'));
    await app.dismissCelebrations();
    expect(
      find.byType(EditableText).hitTestable(),
      findsNothing,
      reason: 'what is done needs no more steps',
    );
    await app.stop();
  });

  testWidgets('a task reminds several times, and is copied with everything', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await add(app, [
      TaskDraft(
        title: 'Flight',
        dueDay: _today.addDays(3),
        dueMinutes: 600,
        reminderOffset: 60,
        tags: const ['trip'],
        subtasks: const [
          SubtaskDraft(title: 'Pack', done: true),
          SubtaskDraft(title: 'Check in'),
        ],
      ),
    ]);
    await app.go('/tasks/${stored(app).single.id}');
    await app.tap(label('Edit'));
    await app.tap(find.text('Reminder').last);
    await app.tap(find.text('1 day before'));
    await app.tap(find.text('At the time'));
    await app.tap(find.text('Done').last);
    expect(find.textContaining('and 2 more'), findsOneWidget);
    await app.tap(find.text('Save').last);
    expect(stored(app).single.reminders, [0, 60, 1440]);
    expect(find.textContaining('1 hour before'), findsOneWidget);

    await app.tap(label('Duplicate'));
    await app.tap(find.text('Save').last);
    final items = app.container.read(tasksProvider).value!;
    expect(items, hasLength(2));
    final copy = items.reduce((a, b) => a.id > b.id ? a : b);
    expect(copy.task.dueDay, _today.addDays(3));
    expect(copy.task.reminders, [0, 60, 1440]);
    expect(copy.tags.single.name, 'trip');
    expect(copy.subtasks.map((s) => (s.title, s.done)), [('Pack', false), ('Check in', false)]);
    await app.stop();
  });

  testWidgets('steps change their order by dragging', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await add(app, [
      TaskDraft(
        title: 'Cook',
        dueDay: _today,
        subtasks: const [
          SubtaskDraft(title: 'One'),
          SubtaskDraft(title: 'Two'),
          SubtaskDraft(title: 'Three'),
        ],
      ),
    ]);
    await app.go('/tasks/${stored(app).single.id}');
    await app.tap(label('Edit'));
    final handles = label('Change order');
    await Scrollable.ensureVisible(tester.element(handles.at(1)), alignment: 0.5);
    await app.settle(4);
    final way = tester.getCenter(handles.at(2)).dy - tester.getCenter(handles.at(0)).dy;
    final drag = await tester.startGesture(tester.getCenter(handles.at(0)));
    for (var i = 0; i < 12; i++) {
      await drag.moveBy(Offset(0, way / 10));
      // Several moves may come before the next frame.
      if (i.isOdd) await tester.pump(const Duration(milliseconds: 16));
    }
    await drag.up();
    await app.settle();
    await app.tap(find.text('Save').last);
    List<String> steps() => [
      for (final step in app.container.read(tasksProvider).value!.single.subtasks) step.title,
    ];
    expect(steps(), ['Two', 'Three', 'One']);

    await app.tap(label('Edit'));
    final last = tester.getSemantics(handles.at(2));
    tester.binding.performSemanticsAction(
      SemanticsActionEvent(
        type: SemanticsAction.customAction,
        nodeId: last.id,
        viewId: tester.view.viewId,
        arguments: CustomSemanticsAction.getIdentifier(
          const CustomSemanticsAction(label: 'Move up'),
        ),
      ),
    );
    await app.settle(4);
    await app.tap(find.text('Save').last);
    expect(steps(), ['Two', 'One', 'Three']);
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
