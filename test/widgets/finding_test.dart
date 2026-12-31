import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/domain/recurrence.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/features/calendar/domain/calendar_event.dart';
import 'package:vaelo/features/goals/domain/goal.dart';
import 'package:vaelo/features/notes/domain/note.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';
import 'package:vaelo/features/tasks/domain/task.dart';
import 'package:vaelo/features/tasks/domain/task_filters.dart';

import '../support/app_harness.dart';

final _now = DateTime(2026, 7, 22, 14, 20);

/// Tags, recent searches, and pages that are found again as they were left.
void main() {
  setUpAll(loadFonts);
  final field = find.byType(EditableText).hitTestable();

  Future<void> addTasks(AppHarness app, Map<String, List<String>> tasks) async {
    await app.tester.runAsync(() async {
      for (final MapEntry(key: title, value: tags) in tasks.entries) {
        await app.container
            .read(taskRepositoryProvider)
            .save(TaskDraft(title: title, tags: tags));
      }
    });
    await app.settle();
  }

  testWidgets('a tag is merged with another, also in saved filters', (tester) async {
    final app = await AppHarness.start(
      tester,
      now: _now,
      settings: AppSettings().having(Setting.onboarded, true).having(
        Setting.taskFilters,
        const [
          SavedFilter('Chores', TaskFilter(tags: {'house'})),
        ],
      ),
    );
    await addTasks(app, {
      'Paint the door': ['house'],
      'Pay the rent': ['Home'],
    });
    await app.go('/categories/tags');
    await app.tap(find.text('#house'));
    await tester.enterText(field.last, 'home');
    await app.settle();
    await app.tap(find.text('Merge with #Home'));
    expect(find.text('#house'), findsNothing);
    expect(find.text('2 tasks'), findsOneWidget);
    expect(app.container.read(settingsProvider).taskFilters.single.filter.tags, {'Home'});
    await app.stop();
  });

  testWidgets('searches are remembered and narrowed to an area', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await addTasks(app, {'Garden chairs': [], 'Garden table': []});
    await tester.runAsync(
      () => app.container
          .read(noteRepositoryProvider)
          .save(const NoteDraft(kind: NoteKind.text, title: 'Garden plan')),
    );
    await app.go('/search');
    await tester.enterText(field, 'garden');
    await tester.pump(const Duration(seconds: 1));
    await app.settle();
    await app.tap(find.text('Notes · 1'));
    expect(find.text('Garden chairs'), findsNothing);
    await app.tap(find.text('Garden plan'));
    await app.go('/');
    await app.go('/search');
    await app.tap(find.text('garden'));
    expect(find.text('Garden table'), findsOneWidget);
    await tester.enterText(field, '');
    await app.settle();
    await app.tap(find.text('Clear'));
    expect(find.text('What are you looking for?'), findsOneWidget);
    await app.stop();
  });

  testWidgets('the calendar and the notes open as they were left', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/calendar');
    await app.tap(find.text('Week'));
    await app.tap(find.text('Habits').last);
    await app.go('/notes');
    await app.tap(find.text('Favorites'));
    await app.go('/');
    await app.go('/calendar');
    expect(find.bySemanticsLabel('Next week'), findsOneWidget);
    expect(app.container.read(settingsProvider).calendarKinds, hasLength(4));
    await app.go('/notes');
    expect(find.text('No favorites yet'), findsOneWidget);
    await app.stop();
  });

  testWidgets('goals are put into an own order', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await tester.runAsync(() async {
      for (final title in ['Run a race', 'Learn to swim']) {
        await app.container
            .read(goalRepositoryProvider)
            .save(
              GoalDraft(
                title: title,
                hue: Hue.gold,
                horizon: GoalHorizon.short,
                startDay: Day(2026, 7, 1),
                tracking: GoalTracking.milestones,
              ),
            );
      }
    });
    await app.go('/goals');
    await app.tap(find.bySemanticsLabel('Change order'));
    await tester.timedDrag(
      find.text('Learn to swim').last,
      const Offset(0, -150),
      const Duration(milliseconds: 600),
    );
    await app.settle();
    await app.tap(find.text('Done'));
    expect(
      tester.getTopLeft(find.text('Learn to swim')).dy,
      lessThan(tester.getTopLeft(find.text('Run a race')).dy),
    );
    await app.stop();
  });

  testWidgets('the timeline tells of events and is searched', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await tester.runAsync(() async {
      final events = app.container.read(eventRepositoryProvider);
      for (final (title, recurrence) in [
        ('Concert', null),
        ('Gym', const Recurrence(unit: RecurrenceUnit.weekly, weekdays: {1})),
      ]) {
        await events.save(
          EventDraft(
            title: title,
            startDay: Day(2026, 7, 6),
            endDay: Day(2026, 7, 6),
            hue: Hue.sky,
            recurrence: recurrence,
          ),
        );
      }
    });
    await addTasks(app, {'Buy tickets': []});
    await tester.runAsync(() async {
      final task = app.container.read(tasksProvider).value!.single;
      await app.container.read(taskRepositoryProvider).setDone(task.id, done: true);
    });
    await app.go('/timeline');
    expect(find.text('Concert'), findsOneWidget);
    expect(find.text('Gym'), findsNothing, reason: 'it is only routine');
    await tester.enterText(field, 'conc');
    await app.settle();
    expect(find.text('Buy tickets'), findsNothing);
    expect(find.text('Concert'), findsOneWidget);
    await app.stop();
  });

  testWidgets('the trash is searched and narrowed down', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await addTasks(app, {for (var i = 1; i < 7; i++) 'Task $i': []});
    await tester.runAsync(() async {
      for (final item in [...app.container.read(tasksProvider).value!]) {
        await app.container.read(taskRepositoryProvider).delete(item.id);
      }
    });
    await app.go('/settings/trash');
    expect(find.text('Task 3'), findsOneWidget);
    await tester.enterText(field, '4');
    await app.settle();
    expect(find.text('Task 3'), findsNothing);
    await app.tap(find.bySemanticsLabel('Restore: Task 4'));
    expect(app.container.read(tasksProvider).value!.single.task.title, 'Task 4');
    await app.stop();
  });
}
