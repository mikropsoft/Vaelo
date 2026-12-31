import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/core/widgets/overlays.dart';
import 'package:vaelo/features/calendar/domain/calendar_event.dart';
import 'package:vaelo/features/calendar/presentation/time_grid.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';
import 'package:vaelo/features/tasks/domain/task.dart';

import '../support/app_harness.dart';

final _now = DateTime(2026, 7, 22, 14, 20);

/// The hours of a day, and pages that use the width of a tablet.
void main() {
  setUpAll(loadFonts);

  Finder block(String title) => find.bySemanticsLabel(RegExp('^$title, '));

  Future<void> fill(AppHarness app) => app.tester.runAsync(() async {
    final events = app.container.read(eventRepositoryProvider);
    for (final (title, start, end) in [
      ('Review', 600, 690),
      ('Call', 660, 720),
      ('Lunch', 780, 840),
      ('Holiday', null, null),
    ]) {
      await events.save(
        EventDraft(
          title: title,
          startDay: Day(2026, 7, 22),
          endDay: Day(2026, 7, 22),
          startMinutes: start,
          endMinutes: end,
          hue: Hue.sky,
        ),
      );
    }
    final tasks = app.container.read(taskRepositoryProvider);
    await tasks.save(TaskDraft(title: 'Water', dueDay: Day(2026, 7, 22), dueMinutes: 1430));
    await tasks.save(TaskDraft(title: 'Tidy', dueDay: Day(2026, 7, 22)));
  });

  testWidgets('a day shows its hours and what overlaps', (tester) async {
    final app = await AppHarness.start(tester, now: _now, size: const Size(411, 2600));
    await fill(app);
    await app.dismissCelebrations();
    await app.go('/calendar');
    await app.tap(find.text('Day'));
    final (review, call, lunch) = (
      tester.getRect(block('Review')),
      tester.getRect(block('Call')),
      tester.getRect(block('Lunch')),
    );
    expect(review.right, lessThanOrEqualTo(call.left));
    expect(call.top, greaterThan(review.top));
    expect(call.top, lessThan(review.bottom), reason: 'they overlap');
    expect(lunch.width, greaterThan(1.9 * review.width), reason: 'it has the time to itself');
    expect(tester.getSize(block('Water')).height, greaterThanOrEqualTo(47.5));
    expect(find.text('All day'), findsWidgets);
    expect(block('Holiday'), findsNothing);
    expect(find.text('Holiday'), findsOneWidget);
    expect(find.text('Any time'), findsOneWidget);
    expect(find.text('Tidy'), findsOneWidget);

    // Between eleven and twelve lies nothing on the right side.
    await tester.tapAt(Offset(lunch.center.dx, lunch.bottom + 40));
    await app.settle();
    expect(find.byType(VSheet), findsOneWidget);
    expect(find.textContaining('2:30'), findsWidgets);
    await app.go('/calendar?view=day');
    await app.tap(block('Lunch'));
    expect(find.text('Edit event'), findsOneWidget);

    await app.go('/calendar?view=day');
    await app.tap(find.bySemanticsLabel('Next day'));
    expect(find.text('Thu, Jul 23'), findsOneWidget);
    expect(block('Lunch'), findsNothing);
    expect(find.byType(TimeGrid), findsOneWidget);
    await app.stop();
  });

  testWidgets('a swipe turns the page of the calendar', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    Future<void> swipe(double by) async {
      await tester.drag(find.text('16').first, Offset(by, 0));
      await app.settle();
    }

    await app.go('/calendar');
    await swipe(-150);
    expect(find.text('August 2026'), findsOneWidget);
    await swipe(150);
    expect(find.text('July 2026'), findsOneWidget);
    await swipe(-30);
    expect(find.text('July 2026'), findsOneWidget, reason: 'too short to be meant');

    await app.go('/calendar?view=day');
    await tester.drag(find.text('24').first, const Offset(-150, 0));
    await app.settle();
    expect(find.text('Thu, Jul 23'), findsOneWidget);

    await app.go('/journal');
    await tester.drag(find.text('16').first, const Offset(-150, 0));
    await app.settle();
    expect(find.text('July 2026'), findsOneWidget, reason: 'nobody has lived August yet');
    await app.stop();
  });

  testWidgets('pages turn the other way where words run to the left', (tester) async {
    final app = await AppHarness.start(
      tester,
      now: _now,
      settings: AppSettings().having(Setting.onboarded, true).having(Setting.localeCode, 'ar'),
    );
    await app.go('/calendar');
    final formats = app.container.read(formatsProvider);
    await tester.drag(find.text('16').first, const Offset(150, 0));
    await app.settle();
    expect(find.text(formats.monthYear(Day(2026, 8, 1))), findsOneWidget);
    await app.stop();
  });

  testWidgets('a tablet shows two columns, a phone one', (tester) async {
    Future<double> gap(Size size) async {
      final app = await AppHarness.start(tester, now: _now, samples: true, size: size);
      await app.go('/statistics');
      final first = tester.getTopLeft(find.text('Productivity score'));
      final second = tester.getTopLeft(find.text('Growth over time'));
      await app.go('/calendar');
      final month = tester.getRect(find.text('July 2026'));
      final day = tester.getRect(find.text('Wednesday, July 22'));
      expect(day.left > month.right, second.dx > first.dx, reason: 'the same everywhere');
      await app.stop();
      return second.dy - first.dy;
    }

    expect(await gap(const Size(1280, 800)), lessThan(40));
    expect(await gap(const Size(411, 1400)), greaterThan(80));
  });
}
