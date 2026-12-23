import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/features/categories/domain/category.dart';
import 'package:vaelo/features/finance/domain/finance.dart';
import 'package:vaelo/features/finance/domain/finance_summary.dart';

import '../support/test_vault.dart';

Future<int> _music(TestVault v, {Day? start, int? id, int amount = 1000}) async =>
    v.finance.saveSubscription(
      SubscriptionDraft(
        id: id,
        name: 'Music',
        amount: amount,
        cycle: BillingCycle.monthly,
        categoryId: await v.category(CategoryModule.expense, 'subscriptions'),
        hue: Hue.leaf,
        startDay: start ?? Day(2026, 1, 5),
      ),
    );

/// A vault that added the subscription in January and is opened in March.
Future<(TestVault, int)> _sinceJanuary() async {
  final v = TestVault(DateTime(2026, 1, 5, 9));
  final id = await _music(v);
  v.now = DateTime(2026, 3, 11, 9, 30);
  await v.finance.bookDueRenewals();
  return (v, id);
}

void main() {
  test('adding a running subscription does not invent past payments', () async {
    final v = TestVault();
    await _music(v);
    expect(await v.finance.watchEntries().first, isEmpty);
    expect((await v.finance.watchSubscriptions().first).single.nextDue, Day(2026, 4, 5));
  });

  test('renewals are booked exactly once', () async {
    final (v, _) = await _sinceJanuary();
    for (var i = 0; i < 4; i++) {
      await v.finance.bookDueRenewals();
    }
    final entries = await v.finance.watchEntries().first;
    expect(entries.map((e) => e.subscriptionDue!.iso).toSet(), {
      '2026-01-05',
      '2026-02-05',
      '2026-03-05',
    });
    expect(entries.length, 3);
    final sub = (await v.finance.watchSubscriptions().first).single;
    expect(sub.nextDue, Day(2026, 4, 5));
  });

  test('a subscription never counts twice in a month', () async {
    final (v, _) = await _sinceJanuary();
    await _music(v, start: Day(2026, 3, 20), amount: 500);
    await v.finance.saveEntry(
      LedgerDraft(kind: EntryKind.expense, amount: 2500, day: v.today, description: 'Food'),
    );
    await v.finance.saveEntry(
      LedgerDraft(kind: EntryKind.income, amount: 100000, day: v.today),
    );
    FinanceSummary month(DateTime at, List<LedgerEntry> e, List<Subscription> s) =>
        FinanceSummary(range: DayRange.month(Day.of(at)), entries: e, subscriptions: s);

    var summary = month(
      v.now,
      await v.finance.watchEntries().first,
      await v.finance.watchSubscriptions().first,
    );
    expect(summary.expense, 3500);
    expect(summary.subscriptionExpense, 1000);
    expect(summary.upcomingRenewals, 500);
    expect(summary.projectedExpense, 4000);
    expect(summary.net, 96500);

    // Once the renewal is due it moves from "upcoming" to "spent".
    v.now = DateTime(2026, 3, 21, 8);
    await v.finance.bookDueRenewals();
    summary = month(
      v.now,
      await v.finance.watchEntries().first,
      await v.finance.watchSubscriptions().first,
    );
    expect(summary.expense, 4000);
    expect(summary.upcomingRenewals, 0);
    expect(summary.projectedExpense, 4000);
  });

  test('editing a subscription does not book old renewals again', () async {
    final (v, id) = await _sinceJanuary();
    await _music(v, id: id, amount: 1200);
    final entries = await v.finance.watchEntries().first;
    expect(entries.length, 3);
    expect(entries.every((e) => e.amount == 1000), isTrue, reason: 'history keeps its price');
    v.now = DateTime(2026, 4, 6);
    await v.finance.bookDueRenewals();
    final latest = (await v.finance.watchEntries().first).firstWhere(
      (e) => e.day == Day(2026, 4, 5),
    );
    expect(latest.amount, 1200);
  });

  test('a paused subscription books nothing for the pause', () async {
    final (v, id) = await _sinceJanuary();
    await v.finance.setSubscriptionPaused(id, paused: true);
    v.now = DateTime(2026, 6, 10);
    await v.finance.bookDueRenewals();
    expect((await v.finance.watchEntries().first).length, 3);
    await v.finance.setSubscriptionPaused(id, paused: false);
    expect((await v.finance.watchEntries().first).length, 3);
    expect((await v.finance.watchSubscriptions().first).single.nextDue, Day(2026, 7, 5));
  });

  test('deleting a subscription keeps what was already paid', () async {
    final (v, id) = await _sinceJanuary();
    await v.finance.deleteSubscription(id);
    final entries = await v.finance.watchEntries().first;
    expect(entries.length, 3);
    expect(entries.every((e) => e.subscriptionDue != null), isTrue);
  });

  test('yearly and monthly costs agree', () async {
    final v = TestVault();
    await _music(v);
    await v.finance.saveSubscription(
      SubscriptionDraft(
        name: 'Magazine',
        amount: 6000,
        cycle: BillingCycle.yearly,
        hue: Hue.sky,
        startDay: Day(2026, 2, 1),
      ),
    );
    final totals = SubscriptionTotals(await v.finance.watchSubscriptions().first);
    expect(totals.monthly, 1500);
    expect(totals.yearly, 18000);
  });

  test('budgets are set, replaced and removed', () async {
    final v = TestVault();
    final food = await v.category(CategoryModule.expense, 'groceries');
    await v.finance.setBudget(categoryId: food, amount: 5000);
    await v.finance.setBudget(categoryId: food, amount: 6000);
    await v.finance.setBudget(categoryId: null, amount: 90000);
    await v.finance.setBudget(categoryId: null, amount: 80000);
    final budgets = await v.finance.watchBudgets().first;
    expect({for (final b in budgets) b.categoryId: b.amount}, {food: 6000, null: 80000});
    await v.finance.setBudget(categoryId: food, amount: null);
    expect((await v.finance.watchBudgets().first).length, 1);
  });
}
