import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/notifications/notification_id.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/features/focus/domain/focus.dart';
import 'package:vaelo/features/focus/presentation/focus_controller.dart';

import '../support/app_harness.dart';

final _now = DateTime(2026, 7, 22, 14, 20);

/// The stopwatch, rhythms with a name, and sessions written down by hand.
void main() {
  setUpAll(loadFonts);
  FocusSession session(AppHarness app) => app.container.read(sessionsProvider).value!.single;

  testWidgets('the stopwatch counts up until it is stopped', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/focus');
    await app.tap(find.text('Stopwatch'));
    await app.tap(find.text('Start focusing'));
    expect(app.container.read(activeFocusProvider).value!.isOpen, isTrue);
    expect(
      app.gateway.scheduled,
      isNot(contains(FocusController.endNoticeId(FocusPhase.focus))),
      reason: 'there is no end to be told about',
    );
    expect(app.gateway.countdowns[NotificationId.focusLive], _now);
    app.now = _now.add(const Duration(minutes: 47));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('47:00'), findsOneWidget);
    await app.tap(find.text('Finish now'));
    await app.dismissCelebrations();
    expect((session(app).elapsedSeconds, session(app).completed), (47 * 60, true));
    expect(find.text('Start short break'), findsOneWidget);
    await app.stop();
  });

  testWidgets('a rhythm gets a name and is back with one tap', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/focus');
    await app.tap(find.text('Rhythm'));
    await app.tap(find.bySemanticsLabel('Increase').first);
    final name = find.byType(EditableText).last;
    await app.tap(name);
    await tester.enterText(name, 'Reading');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await app.settle();
    await app.tap(find.text('Done'));
    FocusPlan plan() => app.container.read(settingsProvider).focusPlan;
    expect(plan().focusMinutes, 30);
    await app.tap(find.text('50 · 10'));
    expect((plan().focusMinutes, plan().shortBreakMinutes), (50, 10));
    await app.tap(find.text('Reading'));
    expect((plan().focusMinutes, plan().shortBreakMinutes), (30, 5));
    await app.stop();
  });

  testWidgets('a forgotten session is written down and corrected', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/focus/history');
    await app.tap(find.bySemanticsLabel('Add a session'));
    await app.tap(find.text('Save'));
    await app.dismissCelebrations();
    expect(session(app).startedAt.toLocal(), DateTime(2026, 7, 22, 13, 55));
    await app.tap(find.text('Focus').last);
    await app.tap(find.bySemanticsLabel('Increase'));
    expect(find.text('This session would end in the future'), findsOneWidget);
    await app.tap(find.bySemanticsLabel('Decrease'));
    await app.tap(find.bySemanticsLabel('Decrease'));
    await app.tap(find.text('Save'));
    expect(session(app).elapsedSeconds, 20 * 60);
    await app.stop();
  });
}
