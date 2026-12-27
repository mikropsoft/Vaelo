import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/providers/providers.dart';
import '../domain/account.dart';
import '../domain/finance.dart';
import '../domain/finance_summary.dart';
import '../domain/money_months.dart';

final moneyMonthsProvider = Provider<MoneyMonths>(
  (ref) => ref.watch(settingsProvider.select((s) => s.moneyMonths)),
);

/// The first of the calendar month that names the current one.
final moneyMonthProvider = Provider<Day>(
  (ref) => ref.watch(moneyMonthsProvider).monthOf(ref.watch(todayProvider)),
);

/// The figures of one month, from the same ledger every other screen uses.
final monthSummaryProvider = Provider.family<FinanceSummary, Day>(
  (ref, month) => FinanceSummary(
    range: ref.watch(moneyMonthsProvider).of(month),
    entries: ref.watch(entriesProvider).value ?? const [],
    subscriptions: ref.watch(subscriptionsProvider).value ?? const [],
  ),
);

final monthBudgetsProvider = Provider.family<List<BudgetStatus>, Day>(
  (ref, month) => budgetStatuses(
    ref.watch(monthSummaryProvider(month)),
    budgets: ref.watch(budgetsProvider).value ?? const [],
    entries: ref.watch(entriesProvider).value ?? const [],
    months: ref.watch(moneyMonthsProvider),
  ),
);

final subscriptionTotalsProvider = Provider<SubscriptionTotals>(
  (ref) => SubscriptionTotals(ref.watch(subscriptionsProvider).value ?? const <Subscription>[]),
);

final accountByIdProvider = Provider<Map<int, Account>>(
  (ref) => {
    for (final account in ref.watch(accountsProvider).value ?? const <Account>[])
      account.id: account,
  },
);

final accountBalancesProvider = Provider<AccountBalances>(
  (ref) => AccountBalances(
    accounts: ref.watch(accountsProvider).value ?? const [],
    entries: ref.watch(entriesProvider).value ?? const [],
    transfers: ref.watch(transfersProvider).value ?? const [],
    today: ref.watch(todayProvider),
  ),
);

/// The account that new entries begin with.
final usualAccountProvider = Provider<int?>(
  (ref) => usualAccount(
    ref.watch(accountsProvider).value ?? const [],
    ref.watch(entriesProvider).value ?? const [],
  ),
);

/// Keeps money figures in line below each other.
const tabularFigures = [FontFeature.tabularFigures()];
