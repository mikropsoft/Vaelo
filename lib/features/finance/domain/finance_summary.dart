import 'dart:math';

import '../../../core/domain/day.dart';
import 'finance.dart';
import 'money_months.dart';

enum BudgetLevel { calm, close, over }

class BudgetStatus {
  const BudgetStatus({required this.budget, required this.spent, this.carried = 0});
  final Budget budget;
  final int spent;

  /// What the month before left over.
  final int carried;

  int get limit => budget.amount + carried;
  double get ratio => limit == 0 ? 0 : spent / limit;
  int get remaining => limit - spent;

  BudgetLevel get level => switch (ratio) {
    > 1 => BudgetLevel.over,
    >= 0.85 => BudgetLevel.close,
    _ => BudgetLevel.calm,
  };
}

/// Money figures for a span of days.
///
/// Only ledger entries count as spending. A renewal becomes a ledger entry on
/// its due day; until then it is reported separately as [upcomingRenewals], so
/// no subscription is ever counted twice.
class FinanceSummary {
  FinanceSummary({
    required this.range,
    required Iterable<LedgerEntry> entries,
    Iterable<Subscription> subscriptions = const [],
  }) : entries = [
         for (final entry in entries)
           if (range.contains(entry.day)) entry,
       ] {
    for (final entry in this.entries) {
      if (entry.kind == EntryKind.income) {
        income += entry.amount;
      } else {
        expense += entry.amount;
        if (entry.subscriptionDue != null) subscriptionExpense += entry.amount;
        expenseByCategory.update(
          entry.categoryId,
          (v) => v + entry.amount,
          ifAbsent: () => entry.amount,
        );
      }
    }
    for (final sub in subscriptions) {
      if (sub.isIncome || sub.paused || sub.nextDue.isAfter(range.end)) continue;
      final calendar = RenewalCalendar(startDay: sub.startDay, cycle: sub.cycle);
      final from = Day.max(sub.nextDue, range.start);
      upcomingRenewals += sub.amount * calendar.within(DayRange(from, range.end)).length;
    }
  }

  final DayRange range;
  final List<LedgerEntry> entries;
  final Map<int?, int> expenseByCategory = {};
  int income = 0;
  int expense = 0;

  /// The part of [expense] that came from subscriptions.
  int subscriptionExpense = 0;

  /// Renewals still to come inside the range, not part of [expense].
  int upcomingRenewals = 0;

  int get net => income - expense;
  int get projectedExpense => expense + upcomingRenewals;

  int _spentOn(Budget budget) =>
      budget.categoryId == null ? expense : expenseByCategory[budget.categoryId] ?? 0;
}

/// How the budgets stand in the [month] called so. A month without a single
/// entry was not kept track of, so it leaves nothing over.
List<BudgetStatus> budgetStatuses(
  FinanceSummary month, {
  required Iterable<Budget> budgets,
  required Iterable<LedgerEntry> entries,
  required MoneyMonths months,
}) {
  final before = !months.carryOver
      ? null
      : FinanceSummary(
          range: months.of(months.monthOf(month.range.start.addDays(-1))),
          entries: entries,
        );
  final carries = before != null && before.entries.isNotEmpty;
  return [
    for (final budget in budgets)
      BudgetStatus(
        budget: budget,
        spent: month._spentOn(budget),
        carried: carries ? max(0, budget.amount - before._spentOn(budget)) : 0,
      ),
  ];
}

/// What everything that repeats adds up to, for one [kind] of money.
class SubscriptionTotals {
  SubscriptionTotals(Iterable<Subscription> subscriptions, {EntryKind kind = EntryKind.expense})
    : active = [
        for (final s in subscriptions)
          if (!s.paused && s.kind == kind) s,
      ];

  final List<Subscription> active;
  int get monthly => active.fold(0, (sum, s) => sum + s.perMonth);
  int get yearly => active.fold(0, (sum, s) => sum + s.perYear);
}
