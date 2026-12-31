import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/base_providers.dart';
import '../domain/account.dart';
import '../domain/finance.dart';
import 'drift_finance_repository.dart';

final financeRepositoryProvider = Provider<FinanceRepository>(
  (ref) => DriftFinanceRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final entriesProvider = StreamProvider<List<LedgerEntry>>(
  (ref) => ref.watch(financeRepositoryProvider).watchEntries(),
);
final budgetsProvider = StreamProvider<List<Budget>>(
  (ref) => ref.watch(financeRepositoryProvider).watchBudgets(),
);
final subscriptionsProvider = StreamProvider<List<Subscription>>(
  (ref) => ref.watch(financeRepositoryProvider).watchSubscriptions(),
);
final accountsProvider = StreamProvider<List<Account>>(
  (ref) => ref.watch(financeRepositoryProvider).watchAccounts(),
);
final categoryRulesProvider = StreamProvider<List<CategoryRule>>(
  (ref) => ref.watch(financeRepositoryProvider).watchRules(),
);
final transfersProvider = StreamProvider<List<Transfer>>(
  (ref) => ref.watch(financeRepositoryProvider).watchTransfers(),
);
