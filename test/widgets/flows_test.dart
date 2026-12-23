import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/core/widgets/controls.dart';
import 'package:vaelo/features/achievements/presentation/unlock_watcher.dart';
import 'package:vaelo/features/focus/presentation/focus_controller.dart';
import 'package:vaelo/features/review/presentation/review_notes.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';

import '../support/app_harness.dart';

final _now = DateTime(2026, 7, 22, 14, 20);

void main() {
  setUpAll(loadFonts);
  Finder label(String text) => find.bySemanticsLabel(text);
  Finder field(int index) => find.byType(EditableText).hitTestable().at(index);

  /// Badges earned along the way open on top; close them like a user would.
  Future<void> dismissCelebrations(AppHarness app) async {
    await app.settle();
    while (app.container.read(celebrationProvider).isNotEmpty) {
      await app.tap(find.text('Continue').last);
    }
  }

  testWidgets('first start leads through setup to an empty day', (tester) async {
    final app = await AppHarness.start(tester, now: _now, settings: const AppSettings());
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
    final app = await AppHarness.start(tester, now: _now, settings: const AppSettings());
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
    await dismissCelebrations(app);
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
    await dismissCelebrations(app);
    expect(snapshot.read().value!.notes.single.note.plainText, 'Pasted in one go');

    await app.go('/journal/2026-07-22');
    await tester.enterText(field(0), 'A walk in the sun');
    await tester.binding.handlePopRoute();
    await dismissCelebrations(app);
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
      app.gateway.scheduled[FocusController.endNoticeId]!.when,
      _now.add(const Duration(minutes: 25)),
    );

    app.now = _now.add(const Duration(minutes: 10));
    await app.tap(find.text('Pause'));
    expect(app.gateway.scheduled, isNot(contains(FocusController.endNoticeId)));
    app.now = _now.add(const Duration(minutes: 40));
    await app.tap(find.text('Resume'));
    expect(find.text('15:00'), findsWidgets);
    expect(
      app.gateway.scheduled[FocusController.endNoticeId]!.when,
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
    await dismissCelebrations(app);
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

  testWidgets('spending beyond a budget warns once', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await tester.runAsync(() async {
      await app.container
          .read(financeRepositoryProvider)
          .setBudget(categoryId: null, amount: 5000);
    });
    await app.settle();
    await app.go('/finance');
    for (final amount in ['60', '15.50']) {
      await app.tap(label('New entry').first);
      await tester.enterText(field(0), amount);
      await app.tap(find.text('Save'));
      await dismissCelebrations(app);
    }
    expect(find.text(r'$75.50'), findsWidgets);
    expect(app.gateway.shown.length, 1);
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
    await app.stop();
  });
}
