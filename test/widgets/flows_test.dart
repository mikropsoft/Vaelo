import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/app/dock.dart';
import 'package:vaelo/app/reminder_actions.dart';
import 'package:vaelo/app/router.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/notifications/notification_id.dart';
import 'package:vaelo/core/notifications/planned_reminder.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/core/widgets/controls.dart';
import 'package:vaelo/features/achievements/presentation/unlock_watcher.dart';
import 'package:vaelo/features/dashboard/presentation/today_page.dart';
import 'package:vaelo/features/focus/domain/focus.dart';
import 'package:vaelo/features/focus/presentation/focus_controller.dart';
import 'package:vaelo/features/habits/domain/habit.dart';
import 'package:vaelo/features/review/presentation/review_notes.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';

import '../support/app_harness.dart';

final _now = DateTime(2026, 7, 22, 14, 20);

void main() {
  setUpAll(loadFonts);
  Finder label(String text) => find.bySemanticsLabel(text);
  Finder field(int index) => find.byType(EditableText).hitTestable().at(index);

  testWidgets('first start leads through setup to an empty day', (tester) async {
    final app = await AppHarness.start(tester, now: _now, settings: AppSettings());
    await app.tap(find.text('Get started'));
    await tester.enterText(field(0), '  Ada ');
    await app.tap(find.text('Dark'));
    await app.tap(find.text('Continue'));
    await app.tap(find.text('Start fresh'));
    expect(find.text('Good afternoon, Ada'), findsOneWidget);
    expect(find.text('Nothing planned yet'), findsOneWidget);
    final settings = app.container.read(settingsProvider);
    expect((settings.onboarded, settings.theme), (true, ThemeChoice.dark));
    await app.stop();
  });

  testWidgets('sample data fills the app on request', (tester) async {
    final app = await AppHarness.start(tester, now: _now, settings: AppSettings());
    await app.tap(find.text('Get started'));
    await app.tap(find.text('Continue'));
    await app.tap(find.text('Explore with sample data'));
    for (var i = 0; i < 40 && find.text('Up next').evaluate().isEmpty; i++) {
      await app.settle(20);
    }
    await app.scrollTo(find.text('Up next'));
    expect(find.text('Up next'), findsOneWidget);
    expect(app.container.read(tasksProvider).value, isNotEmpty);
    expect(
      app.container.read(celebrationProvider),
      isEmpty,
      reason: 'samples are not a personal success',
    );
    await app.stop();
  });

  testWidgets('a task travels from idea to done, history and XP', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/tasks');
    await app.tap(label('New task').last);
    await app.tap(find.text('Save'));
    expect(find.text('This field is required'), findsOneWidget, reason: 'empty title');
    await tester.enterText(field(0), 'Write the plan');
    await app.tap(find.text('High'));
    await app.tap(find.text('Save'));
    expect(find.text('Write the plan'), findsOneWidget);

    await app.go('/');
    expect(find.text('0%'), findsOneWidget);
    await app.scrollTo(find.text('Write the plan'));
    await app.tap(find.byType(VCheck));
    await app.dismissCelebrations();
    await tester.fling(find.byType(CustomScrollView).hitTestable(), const Offset(0, 900), 3000);
    await app.settle();
    expect(find.text('100%'), findsOneWidget);
    expect(find.text('1/1'), findsOneWidget);

    await app.go('/timeline');
    expect(find.text('Write the plan'), findsOneWidget);
    await app.go('/achievements');
    expect(find.text('45 XP'), findsOneWidget, reason: '25 for the task, 20 for the badge');
    await app.stop();
  });

  testWidgets('writing is kept even when the page closes at once', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    final snapshot = app.container.listen(snapshotProvider, (_, _) {});

    await app.go('/notes/new');
    await tester.enterText(field(1), 'Pasted in one go');
    await tester.binding.handlePopRoute();
    await app.dismissCelebrations();
    expect(snapshot.read().value!.notes.single.note.plainText, 'Pasted in one go');

    await app.go('/journal/2026-07-22');
    await tester.enterText(field(0), 'A walk in the sun');
    await tester.binding.handlePopRoute();
    await app.dismissCelebrations();
    expect(snapshot.read().value!.journal.single.entry.highlight, 'A walk in the sun');

    await app.go('/review');
    await app.scrollTo(find.byType(ReviewNotes));
    await tester.enterText(
      find.descendant(of: find.byType(ReviewNotes), matching: find.byType(EditableText)).first,
      'Shipped it',
    );
    await tester.binding.handlePopRoute();
    await app.settle();
    expect(snapshot.read().value!.reviews.single.wins, 'Shipped it');
    await app.stop();
  });

  testWidgets('deleting asks first', (tester) async {
    final app = await AppHarness.start(tester, now: _now, samples: true);
    await app.go('/habits/1');
    await app.tap(label('Delete'));
    await app.tap(find.text('Cancel'));
    expect(app.container.read(habitsProvider).value!.any((h) => h.id == 1), isTrue);
    await app.tap(label('Delete'));
    await app.tap(find.text('Delete').last);
    expect(app.container.read(habitsProvider).value!.any((h) => h.id == 1), isFalse);
    await app.stop();
  });

  testWidgets('the focus timer is right after hours in the background', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/focus');
    await app.tap(find.text('Start focusing'));
    expect(find.text('25:00'), findsWidgets);
    expect(
      app.gateway.scheduled[FocusController.endNoticeId(FocusPhase.focus)]!.when,
      _now.add(const Duration(minutes: 25)),
    );

    app.now = _now.add(const Duration(minutes: 10));
    await app.tap(find.text('Pause'));
    expect(
      app.gateway.scheduled,
      isNot(contains(FocusController.endNoticeId(FocusPhase.focus))),
    );
    app.now = _now.add(const Duration(minutes: 40));
    await app.tap(find.text('Resume'));
    expect(find.text('15:00'), findsWidgets);
    expect(
      app.gateway.scheduled[FocusController.endNoticeId(FocusPhase.focus)]!.when,
      _now.add(const Duration(minutes: 55)),
    );

    // Android suspends the app; the user returns three hours later.
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    app.now = _now.add(const Duration(hours: 3));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await app.dismissCelebrations();
    final session = app.container.read(sessionsProvider).value!.single;
    expect(session.elapsedSeconds, 1500);
    expect(session.completed, isTrue);
    expect(session.endedAt.toLocal(), _now.add(const Duration(minutes: 55)));
    await app.stop();
  });

  testWidgets('a timer that ran out while the app was closed is settled', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.container.read(focusControllerProvider).start();
    await app.settle();
    await app.restart(after: const Duration(days: 1));
    final sessions = app.container.read(sessionsProvider).value!;
    expect(sessions.single.elapsedSeconds, 1500);
    expect(app.container.read(activeFocusProvider).value, isNull);
    await app.stop();
  });

  testWidgets('the timer can be led from its notification', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    Future<void> press(ReminderAction action) async {
      expect(app.gateway.buttons[NotificationId.focusLive], contains(action));
      await app.container.read(reminderActionsProvider).run(action, null);
      await app.settle();
    }

    await app.go('/focus');
    await app.tap(find.text('Start focusing'));
    app.now = _now.add(const Duration(minutes: 5));
    await press(ReminderAction.focusPause);
    expect(find.text('Resume'), findsOneWidget);
    expect(app.gateway.countdowns[NotificationId.focusLive], isNull);

    app.now = _now.add(const Duration(minutes: 15));
    await press(ReminderAction.focusResume);
    expect(find.text('20:00'), findsWidgets);
    app.now = _now.add(const Duration(minutes: 17));
    await press(ReminderAction.focusFinish);
    await app.dismissCelebrations();
    expect(app.container.read(sessionsProvider).value!.single.elapsedSeconds, 7 * 60);
    expect(app.gateway.countdowns, isNot(contains(NotificationId.focusLive)));

    // The notice about the end offers what comes next.
    await app.container.read(reminderActionsProvider).run(ReminderAction.focusNext, null);
    await app.settle();
    expect(app.container.read(activeFocusProvider).value!.phase, FocusPhase.shortBreak);
    await app.stop();
  });

  testWidgets('rounds and breaks can follow by themselves', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await tester.runAsync(
      () async => app.container.read(updateSettingsProvider)(
        (s) => s.having(Setting.focusPlan, const FocusPlan(autoStart: true)),
      ),
    );
    final controller = app.container.read(focusControllerProvider);
    await controller.start();
    await app.settle();
    app.now = _now.add(const Duration(minutes: 25, seconds: 2));
    await controller.settle();
    await app.dismissCelebrations();
    final pause = app.container.read(activeFocusProvider).value!;
    expect((pause.phase, pause.round), (FocusPhase.shortBreak, 1));

    // Nobody was there for the end of the break.
    app.now = app.now.add(const Duration(hours: 2));
    await controller.settle();
    await app.settle();
    expect(app.container.read(activeFocusProvider).value, isNull);
    expect(app.container.read(sessionsProvider).value, hasLength(1));
    await app.stop();
  });

  testWidgets('time spent on a habit counts for it', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    final repository = app.container.read(habitRepositoryProvider);
    final id = await tester.runAsync(
      () => repository.save(
        HabitDraft(
          name: 'Practice piano',
          hue: Hue.leaf,
          icon: 'music',
          targetCount: 30,
          focusMinutes: true,
          startDay: Day(2026, 7, 1),
        ),
      ),
    );
    await app.go('/focus?habit=$id');
    expect(find.text('Practice piano'), findsOneWidget);
    await app.tap(find.text('Start focusing'));
    int count() => app.container
        .read(snapshotProvider)
        .value!
        .activeHabits
        .single
        .countOn(Day(2026, 7, 22));
    app.now = _now.add(const Duration(minutes: 25, seconds: 2));
    await tester.runAsync(app.container.read(focusControllerProvider).settle);
    await app.dismissCelebrations();
    expect(count(), 25);
    expect(app.container.read(sessionsProvider).value!.single.habitId, id);
    await app.stop();
  });

  testWidgets('the screen stays on only while the timer runs in front', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/focus');
    await app.tap(find.text('Start focusing'));
    expect(app.system.awake, isFalse, reason: 'has to be chosen');
    await tester.runAsync(
      () async => app.container.read(updateSettingsProvider)(
        (s) => s.having(Setting.focusPlan, const FocusPlan(keepAwake: true)),
      ),
    );
    await app.settle();
    expect(app.system.awake, isTrue);
    await app.tap(find.text('Pause'));
    expect(app.system.awake, isFalse);
    await app.tap(find.text('Resume'));
    expect(app.system.awake, isTrue);
    await app.go('/');
    expect(app.system.awake, isFalse);
    await app.stop();
  });

  testWidgets('a budget warns when it runs low and when it is used up', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await tester.runAsync(() async {
      await app.container
          .read(financeRepositoryProvider)
          .setBudget(categoryId: null, amount: 50000);
    });
    await app.settle();
    await app.go('/finance');
    for (final amount in ['30', '13', '1', '16', '15.50']) {
      await app.tap(label('New entry').first);
      await tester.enterText(field(0), amount);
      await app.tap(find.text('Save'));
      await app.dismissCelebrations();
    }
    expect(find.text(r'$75.50'), findsWidgets);
    final formats = app.container.read(formatsProvider);
    expect(app.gateway.shown.map((n) => n.title), [
      formats.l10n.notifyBudgetCloseTitle,
      formats.l10n.notifyBudgetTitle,
    ]);
    await app.stop();
  });

  testWidgets('credits name the developer and open GitHub in the browser', (tester) async {
    final opened = <Object?>[];
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'launch') opened.add((call.arguments as Map)['url']);
      return true;
    });
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/settings');
    await app.scrollTo(find.text('About Vaelo'));
    await app.tap(find.text('About Vaelo'));
    await app.scrollTo(find.text('github.com/mikropsoft'));
    expect(find.text('Credits'), findsOneWidget);
    expect(find.text('Holi'), findsOneWidget);
    expect(find.text('Developer'), findsOneWidget);
    expect(find.textContaining('developed by Holi'), findsOneWidget);
    await app.tap(find.text('github.com/mikropsoft'));
    expect(opened, ['https://github.com/mikropsoft']);
    await app.stop();
  });

  testWidgets('erasing everything returns to the first start', (tester) async {
    final app = await AppHarness.start(tester, now: _now, samples: true);
    await app.go('/settings/data');
    await app.scrollTo(find.text('Delete all data'));
    await app.tap(find.text('Delete all data'));
    expect(find.text('Delete everything?'), findsOneWidget);
    await app.tap(find.text('Delete all').last);
    expect(find.text('Are you sure?'), findsOneWidget);
    await app.tap(find.text('Delete all').last);
    await app.settle();
    expect(find.text('Get started'), findsOneWidget);
    expect(app.container.read(tasksProvider).value, isEmpty);
    await app.stop();
  });

  testWidgets('back leads to Today before leaving the app', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.tap(label('Spaces'));
    expect(find.text('Weekly review'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await app.settle();
    expect(find.text('Good afternoon'), findsOneWidget);
    await app.stop();
  });

  testWidgets('a tapped reminder opens its page', (tester) async {
    final app = await AppHarness.start(tester, now: _now, samples: true);
    app.gateway.onOpen!('/finance/subscriptions');
    await app.settle();
    expect(find.text('Climbing gym'), findsOneWidget);

    // The summary of the day leads to the tab, not to a second one above it.
    app.gateway.onOpen!('/');
    await app.settle();
    expect(find.text('Climbing gym'), findsNothing);
    expect(find.byType(TodayPage, skipOffstage: false), findsOneWidget);
    expect(find.byType(Dock).hitTestable(), findsOneWidget);
    expect(app.container.read(routerProvider).canPop(), isFalse);
    await app.stop();
  });
}
