import 'dart:math';

import '../../../core/domain/day.dart';
import 'finance.dart';
import 'money_months.dart';

enum BudgetLevel { calm, close, over }

class BudgetStatus {
  const BudgetStatus({required this.budget, required this.spent, this.carried = 0});
  final Budget budget;
  final int spent;

  /// What earlier months left over.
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

/// What [entries] brought in and took out together.
({int income, int expense}) totalsOf(
  Iterable<LedgerEntry> entries, {
  int Function(LedgerEntry entry)? amountOf,
}) {
  var (income, expense) = (0, 0);
  for (final entry in entries) {
    final amount = amountOf?.call(entry) ?? entry.amount;
    if (entry.kind == EntryKind.income) {
      income += amount;
    } else {
      expense += amount;
    }
  }
  return (income: income, expense: expense);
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
        for (final (:categoryId, :amount) in entry.shares) {
          expenseByCategory.update(categoryId, (v) => v + amount, ifAbsent: () => amount);
        }
      }
    }
    for (final sub in subscriptions) {
      if (sub.isIncome || !sub.isRunning || sub.nextDue.isAfter(range.end)) continue;
      final from = Day.max(sub.nextDue, range.start);
      upcomingRenewals += sub.amount * sub.calendar.within(DayRange(from, range.end)).length;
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

/// How the budgets stand in the [month] called so.
List<BudgetStatus> budgetStatuses(
  FinanceSummary month, {
  required Iterable<Budget> budgets,
  required Iterable<LedgerEntry> entries,
  required MoneyMonths months,
}) {
  final name = months.monthOf(month.range.start);
  final past = _PastMonths(entries, months);
  return [
    for (final budget in budgets)
      BudgetStatus(
        budget: budget,
        spent: month._spentOn(budget),
        carried: past.leftBefore(name, budget),
      ),
  ];
}

/// Finds out what the months before have left over. Debts are not carried on,
/// they only use up what was left earlier. A month without a single entry was
/// not kept track of, so it adds nothing.
class _PastMonths {
  _PastMonths(this._entries, this._months);

  final Iterable<LedgerEntry> _entries;
  final MoneyMonths _months;
  final _known = <Day, FinanceSummary>{};

  int leftBefore(Day month, Budget budget) {
    if (_months.carryOver == CarryOver.off) return 0;
    final last = month.addMonths(-1);
    final since = switch (budget.sinceDay) {
      final day? => _months.monthOf(day),
      null => last,
    };
    if (since.isAfter(last)) return since == month ? budget.carried : 0;
    if (_months.carryOver == CarryOver.last) return max(0, _change(last, budget));
    var left = budget.carried;
    for (var at = since; !at.isAfter(last); at = at.addMonths(1)) {
      left = max(0, left + _change(at, budget));
    }
    return left;
  }

  int _change(Day month, Budget budget) {
    final figures = _known[month] ??= FinanceSummary(
      range: _months.of(month),
      entries: _entries,
    );
    return figures.entries.isEmpty ? 0 : budget.amount - figures._spentOn(budget);
  }
}

/// What everything that repeats adds up to, for one [kind] of money.
class SubscriptionTotals {
  SubscriptionTotals(Iterable<Subscription> subscriptions, {EntryKind kind = EntryKind.expense})
    : active = [
        for (final s in subscriptions)
          if (s.isRunning && s.kind == kind) s,
      ];

  final List<Subscription> active;
  int get monthly => active.fold(0, (sum, s) => sum + s.perMonth);
  int get yearly => active.fold(0, (sum, s) => sum + s.perYear);
}
