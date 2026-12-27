import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/core/widgets/buttons.dart';
import 'package:vaelo/core/widgets/overlays.dart';
import 'package:vaelo/features/finance/presentation/entry_editor.dart';
import 'package:vaelo/features/finance/presentation/subscription_editor.dart';
import 'package:vaelo/features/goals/presentation/goal_editor.dart';
import 'package:vaelo/features/habits/domain/habit.dart';
import 'package:vaelo/features/habits/presentation/habit_editor.dart';
import 'package:vaelo/features/tasks/domain/task.dart';
import 'package:vaelo/features/tasks/presentation/recurrence_sheet.dart';
import 'package:vaelo/features/tasks/presentation/task_editor.dart';

import '../support/app_harness.dart';
import '../support/layout_audit.dart';

final _now = DateTime(2026, 7, 22, 14, 20);

void main() {
  setUpAll(loadFonts);
  final sheet = find.byType(VSheet);

  Future<void> open(AppHarness app, Future<Object?> Function(BuildContext) show) async {
    unawaited(show(app.tester.element(find.byType(CustomScrollView).first)));
    await app.settle(6);
    expect(sheet, findsOneWidget);
  }

  Future<void> close(AppHarness app) async {
    app.tester
        .state<NavigatorState>(find.byType(Navigator).first)
        .popUntil((route) => route.settings is Page);
    await app.settle(4);
  }

  testWidgets('every choice of every editor works', (tester) async {
    final app = await AppHarness.start(tester, now: _now, samples: true);
    final data = app.container.read(snapshotProvider).value!;
    for (final show in <Future<Object?> Function(BuildContext)>[
      showTaskEditor,
      (context) => showTaskEditor(context, draft: TaskDraft.of(data.tasks.first)),
      (context) => pickRecurrence(context, initial: null, day: data.today),
      showHabitEditor,
      for (final cadence in HabitCadence.values)
        for (final habit in data.habits.where((h) => h.schedule.cadence == cadence).take(1))
          (context) => showHabitEditor(context, habit: habit),
      showGoalEditor,
      for (final goal in data.goals) (context) => showGoalEditor(context, item: goal),
      showEntryEditor,
      showSubscriptionEditor,
      (context) => showSubscriptionEditor(context, subscription: data.subscriptions.first),
    ]) {
      await open(app, show);
      await app.tryChoices(sheet);
      await close(app);
    }
    await app.stop();
  });

  testWidgets('every choice of every page works', (tester) async {
    final app = await AppHarness.start(tester, now: _now, samples: true);
    for (final route in allRoutes) {
      await app.go(route);
      await app.tryChoices(find.byType(CustomScrollView).hitTestable());
    }
    await app.stop();
  });

  testWidgets('a new habit can be weekly or every few days', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    Habit last() => app.container.read(habitsProvider).value!.last;
    for (final (choice, cadence, amount) in [
      ('Weekly', HabitCadence.perWeek, 3),
      ('Custom', HabitCadence.interval, 2),
    ]) {
      await app.go('/habits');
      await open(app, showHabitEditor);
      await tester.enterText(find.byType(EditableText).hitTestable().first, choice);
      await app.tap(find.text(choice).last);
      await app.tap(find.text('Save').last);
      await app.dismissCelebrations();
      expect((last().name, last().schedule.cadence), (choice, cadence));
      expect(last().schedule.amount, amount);
    }
    await app.stop();
  });

  testWidgets('the footer of a sheet rests on the keyboard', (tester) async {
    final app = await AppHarness.start(
      tester,
      now: _now,
      padding: const EdgeInsets.only(top: 28, bottom: 24),
    );
    double gap(double obstacle) =>
        914 - obstacle - tester.getRect(find.widgetWithText(VButton, 'Save')).bottom;
    await open(app, showHabitEditor);
    expect(gap(24), 16);
    // Android counts the bar at the bottom of the screen into the keyboard.
    tester.view.viewInsets = const FakeViewPadding(bottom: 320);
    await app.settle(4);
    expect(gap(320), 8);
    tester.view.viewInsets = FakeViewPadding.zero;
    await app.settle(4);
    expect(gap(24), 16);
    await app.stop();
  });
}
