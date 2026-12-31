import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/core/widgets/overlays.dart';
import 'package:vaelo/features/achievements/presentation/unlock_watcher.dart';
import 'package:vaelo/features/journal/domain/journal.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';

import '../support/app_harness.dart';

final _now = DateTime(2026, 7, 22, 14, 20);

/// What lies on top of the pages: sheets, messages and celebrations.
void main() {
  setUpAll(loadFonts);
  Finder label(String text) => find.bySemanticsLabel(text);
  Finder field(int index) => find.byType(EditableText).hitTestable().at(index);

  testWidgets('a sheet follows the finger and returns to its place', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/tasks');
    await app.tap(label('New task').last);
    await tester.enterText(field(0), 'Half written');
    final sheet = find.byType(VSheet);
    final top = tester.getTopLeft(sheet).dy;
    final height = tester.getSize(sheet).height;
    final finger = await tester.startGesture(Offset(200, top + 14));
    for (var i = 0; i < 40; i++) {
      await finger.moveBy(Offset(0, height * 0.5 / 40));
      await tester.pump(const Duration(milliseconds: 40));
    }
    // The first few points only decide that this is a drag.
    expect(tester.getTopLeft(sheet).dy - top, closeTo(height * 0.5, 24));
    await tester.pump(const Duration(milliseconds: 400));
    await finger.up();
    await app.settle();
    await app.tap(find.text('Cancel').last);
    await app.settle();
    expect(tester.getTopLeft(sheet).dy, closeTo(top, 1));
    expect(find.text('Half written'), findsOneWidget);
    await app.stop();
  });

  testWidgets('a second tap on a tab leads back to its top', (tester) async {
    final app = await AppHarness.start(tester, now: _now, samples: true);
    await app.dismissCelebrations();
    await app.go('/tasks');
    double top() => tester
        .state<ScrollableState>(
          find
              .descendant(
                of: find.byType(CustomScrollView).hitTestable(),
                matching: find.byType(Scrollable),
              )
              .first,
        )
        .position
        .pixels;
    await tester.drag(find.byType(CustomScrollView).hitTestable(), const Offset(0, -300));
    await app.settle();
    final scrolled = top();
    expect(scrolled, greaterThan(100));

    await app.tap(label('Habits').hitTestable().last);
    await app.tap(label('Tasks').hitTestable().last);
    expect(top(), scrolled, reason: 'another tab keeps its place');
    await app.tap(label('Tasks').hitTestable().last);
    expect(top(), 0);
    await app.stop();
  });

  testWidgets('the way back closes a celebration and leaves the page', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/notes');
    app.container.read(celebrationProvider.notifier).add(const LevelCelebration(2, from: 1));
    await app.settle();
    expect(find.text('Continue'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await app.settle();
    expect(find.text('Continue'), findsNothing);
    expect(app.container.read(celebrationProvider), isEmpty);
    expect(label('New note'), findsWidgets, reason: 'the notes are still open');
    await app.stop();
  });

  testWidgets('celebrations can be switched off', (tester) async {
    final app = await AppHarness.start(
      tester,
      now: _now,
      settings: AppSettings()
          .having(Setting.onboarded, true)
          .having(Setting.celebrations, false),
    );
    await tester.runAsync(
      () => app.container
          .read(journalRepositoryProvider)
          .save(JournalDraft(day: Day.of(_now), highlight: 'First words')),
    );
    await app.settle(30);
    expect(app.container.read(snapshotProvider).value!.unlocks, isNotEmpty);
    expect(find.text('Continue'), findsNothing);
    await app.go('/settings');
    await app.scrollTo(find.text('Celebrations'));
    await app.tap(find.text('Celebrations'));
    expect(app.container.read(settingsProvider).celebrations, isTrue);
    await app.stop();
  });

  testWidgets('undo says why something cannot come back', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    final day = Day.of(_now);
    final journal = app.container.read(journalRepositoryProvider);
    await tester.runAsync(() => journal.save(JournalDraft(day: day, highlight: 'Old words')));
    await app.dismissCelebrations();
    await app.go('/journal');
    await app.go('/journal/${day.iso}');
    await app.tap(label('Delete'));
    await app.tap(find.text('Delete').last);
    await tester.runAsync(() => journal.setMood(day, Mood.good));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text('Undo'));
    await app.settle();
    expect(
      find.text('There is already an entry for this day. Delete that one first.'),
      findsOneWidget,
    );
    await app.go('/settings/trash');
    expect(find.bySemanticsLabel(RegExp('^Restore: ')), findsOneWidget);
    await app.stop();
  });
}
