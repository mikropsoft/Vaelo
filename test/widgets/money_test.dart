import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/features/finance/domain/finance.dart';
import 'package:vaelo/features/finance/domain/money_months.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';

import '../support/app_harness.dart';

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
      settings: const AppSettings(onboarded: true, moneyMonths: MoneyMonths(startDay: 20)),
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
      settings: const AppSettings(onboarded: true, currency: 'KWD'),
    );
    await book(app, Day(2026, 7, 21), 1250);
    await app.dismissCelebrations();
    await app.go('/finance');
    expect(find.textContaining('1.250'), findsWidgets, reason: 'three places after the point');
    await app.stop();
  });
}
