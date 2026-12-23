import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/providers/providers.dart';
import '../domain/finance.dart';
import '../domain/finance_summary.dart';

/// The figures of one month, from the same ledger every other screen uses.
final monthSummaryProvider = Provider.family<FinanceSummary, Day>(
  (ref, month) => FinanceSummary(
    range: DayRange.month(month),
    entries: ref.watch(entriesProvider).value ?? const [],
    subscriptions: ref.watch(subscriptionsProvider).value ?? const [],
  ),
);

final subscriptionTotalsProvider = Provider<SubscriptionTotals>(
  (ref) => SubscriptionTotals(ref.watch(subscriptionsProvider).value ?? const <Subscription>[]),
);

/// Keeps money figures in line below each other.
const tabularFigures = [FontFeature.tabularFigures()];
