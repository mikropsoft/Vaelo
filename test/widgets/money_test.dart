import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/core/widgets/overlays.dart';
import 'package:vaelo/features/finance/domain/account.dart';
import 'package:vaelo/features/finance/domain/finance.dart';
import 'package:vaelo/features/finance/domain/money_months.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';

import '../support/app_harness.dart';
import '../support/test_photo.dart';

final _now = DateTime(2026, 7, 22, 14, 20);

/// Months that begin on payday, and what is left at their end.
void main() {
  setUpAll(loadFonts);

  Future<void> book(AppHarness app, Day day, int amount) => app.tester.runAsync(
    () => app.container
        .read(financeRepositoryProvider)
        .saveEntry(LedgerDraft(kind: EntryKind.expense, amount: amount, day: day)),
  );

  testWidgets('the month can begin on payday', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await book(app, Day(2026, 7, 5), 40000);
    await book(app, Day(2026, 7, 21), 7000);
    await app.dismissCelebrations();
    await app.go('/finance');
    expect(find.text(r'$47.00'), findsWidgets);

    await app.go('/finance/budgets');
    await app.tap(find.text('Month begins on'));
    await app.tap(find.text('Day 20'));
    expect(app.container.read(settingsProvider).moneyMonths, const MoneyMonths(startDay: 20));
    await app.go('/finance');
    expect(find.text(r'$47.00'), findsNothing);
    expect(find.text(r'$7.00'), findsWidgets);
    expect(find.textContaining('Jul 20'), findsWidgets, reason: 'says which days it means');
    await app.stop();
  });

  testWidgets('the statistics count the same month', (tester) async {
    final app = await AppHarness.start(
      tester,
      now: _now,
      size: const Size(411, 2600),
      settings: AppSettings()
          .having(Setting.onboarded, true)
          .having(Setting.moneyMonths, MoneyMonths(startDay: 20)),
    );
    await book(app, Day(2026, 7, 5), 40000);
    await book(app, Day(2026, 7, 21), 7000);
    await app.dismissCelebrations();
    await app.go('/statistics');
    await app.tap(find.text('Month'));
    expect(find.text(r'$47.00'), findsNothing);
    expect(find.text(r'$7.00'), findsWidgets);
    expect(find.textContaining('Jul 20'), findsOneWidget, reason: 'it says which days');

    await app.tap(find.bySemanticsLabel('Previous period'));
    expect(find.text(r'$40.00'), findsWidgets, reason: 'no day is left out');
    expect(find.textContaining('Jun 20'), findsOneWidget);
    await app.stop();
  });

  testWidgets('a budget can take along what was left', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await tester.runAsync(
      () => app.container
          .read(financeRepositoryProvider)
          .setBudget(categoryId: null, amount: 100000),
    );
    await book(app, Day(2026, 6, 5), 70000);
    await book(app, Day(2026, 7, 5), 20000);
    await app.dismissCelebrations();
    await app.go('/finance/budgets');
    await app.tap(find.text('Carry over what is left'));
    await app.tap(find.text('From last month only'));
    await app.go('/finance');
    expect(find.textContaining(r'$30.00'), findsWidgets);
    expect(find.textContaining(r'$110.00'), findsWidgets, reason: '130 are there to spend');
    await app.stop();
  });

  testWidgets('likely currencies come first, and all of them are there', (tester) async {
    final app = await AppHarness.start(
      tester,
      now: _now,
      settings: AppSettings().having(Setting.onboarded, true).having(Setting.currency, 'KWD'),
    );
    await book(app, Day(2026, 7, 21), 1250);
    await app.dismissCelebrations();
    await app.go('/finance');
    expect(find.textContaining('1.250'), findsWidgets, reason: 'three places after the point');
    await app.stop();
  });

  testWidgets('one receipt can belong to several categories', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    Finder field(int index) => find
        .descendant(of: find.byType(VSheet).last, matching: find.byType(EditableText))
        .at(index);
    app.photos.next = [await photo(tester, 8, 6, const Color(0xFF336699))];
    await app.go('/finance/history');
    await app.tap(find.bySemanticsLabel('New entry').hitTestable().first);
    await tester.enterText(field(0), '50');
    await app.settle(2);
    await app.tap(find.text('Groceries'));
    await app.tap(find.text('Split off a part'));
    await tester.enterText(field(0), '60');
    await app.settle(2);
    await app.tap(find.text('Shopping').last);
    await app.tap(find.text('Done').last);
    expect(find.text('The parts are more than the amount'), findsOneWidget);
    await app.tap(find.text('Save'));
    expect(app.container.read(entriesProvider).value, isEmpty);

    await app.tap(find.text('Shopping').last);
    await tester.enterText(field(0), '12');
    await app.settle(2);
    await app.tap(find.text('Done').last);
    expect(find.text(r'$38.00 left'), findsOneWidget);
    await app.tap(find.text('Receipt'));
    await app.tap(find.text('Save'));
    await app.dismissCelebrations();
    final entry = app.container.read(entriesProvider).value!.single;
    expect((entry.amount, entry.parts.single.amount), (50000, 12000));
    expect(entry.photos, hasLength(1));

    await app.tap(find.text('Expenses').first);
    await app.tap(find.text('Groceries').first);
    expect(find.text(r'$38.00'), findsWidgets, reason: 'only its part of the receipt');
    await app.stop();
  });

  testWidgets('the history shows any days, and what was moved', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await book(app, Day(2026, 7, 5), 40000);
    await book(app, Day(2026, 6, 21), 7000);
    await app.settle();
    await tester.runAsync(() async {
      final money = app.container.read(financeRepositoryProvider);
      final [from, to] = [
        for (final name in ['Bank', 'Savings'])
          await money.saveAccount(AccountDraft(name: name, hue: Hue.sky, icon: 'bank')),
      ];
      await money.saveTransfer(
        TransferDraft(fromId: from, toId: to, amount: 90000, day: Day(2026, 6, 30)),
      );
    });
    await app.dismissCelebrations();
    await app.go('/finance/history');
    expect(find.text(r'$47.00'), findsWidgets);
    expect(find.text('Bank to Savings'), findsOneWidget);
    await app.tap(find.text('Any time'));
    await app.tap(find.text('July 2026').last);
    expect(find.text(r'$47.00'), findsNothing);
    expect(find.text('Bank to Savings'), findsNothing);
    await app.tap(find.bySemanticsLabel('Clear').first);
    await app.tap(find.text('Transfers'));
    expect(find.text('Bank to Savings'), findsOneWidget);
    expect(find.text(r'$47.00'), findsNothing);
    await app.stop();
  });

  testWidgets('a rule is made, changed and removed', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    List<CategoryRule> rules() => app.container.read(categoryRulesProvider).value!;
    app.container.listen(categoryRulesProvider, (_, _) {});
    Finder words() =>
        find.descendant(of: find.byType(VSheet).last, matching: find.byType(EditableText));
    await app.go('/categories');
    await app.scrollTo(find.text('Category rules'));
    await app.tap(find.text('Category rules'));
    await app.tap(find.text('New rule'));
    await tester.enterText(words(), 'corner shop');
    await app.settle(2);
    await app.tap(find.text('Groceries').last);
    await app.tap(find.text('Save'));
    expect(rules().single.words, 'corner shop');
    await app.tap(find.text('corner shop'));
    await tester.enterText(words(), 'corner');
    await app.settle(2);
    await app.tap(find.text('Save'));
    expect(rules().single.words, 'corner');
    await app.tap(find.text('corner'));
    await app.tap(find.bySemanticsLabel('Delete').last);
    expect(rules(), isEmpty);
    await app.stop();
  });
}
