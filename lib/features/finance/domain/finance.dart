import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';
import '../../../core/domain/money.dart';

enum EntryKind { income, expense }

/// One movement of money. Its amount counts in parts of [amountUnit].
class LedgerEntry {
  const LedgerEntry({
    required this.id,
    required this.kind,
    required this.amount,
    required this.categoryId,
    required this.description,
    required this.day,
    required this.starred,
    required this.subscriptionId,
    required this.subscriptionDue,
    required this.createdAt,
  });

  final int id;
  final EntryKind kind;
  final int amount;
  final int? categoryId;
  final String description;
  final Day day;

  /// Marked as important, which also puts it on the Life Timeline.
  final bool starred;
  final int? subscriptionId;

  /// The renewal this entry pays for. Unique per subscription, so a renewal
  /// can never be booked twice.
  final Day? subscriptionDue;
  final DateTime createdAt;

  int get signedAmount => kind == EntryKind.income ? amount : -amount;
}

class Budget {
  const Budget({required this.id, required this.categoryId, required this.amount});
  final int id;

  /// Null for the overall monthly budget.
  final int? categoryId;
  final int amount;
}

enum BillingCycle { weekly, monthly, quarterly, yearly }

/// Money that comes or goes on a schedule: a subscription, rent or a salary.
class Subscription {
  const Subscription({
    required this.id,
    required this.name,
    required this.amount,
    required this.kind,
    required this.cycle,
    required this.categoryId,
    required this.hue,
    required this.startDay,
    required this.nextDue,
    required this.reminderDays,
    required this.paused,
    required this.note,
    required this.createdAt,
  });

  final int id;
  final String name;
  final int amount;
  final EntryKind kind;
  final BillingCycle cycle;
  final int? categoryId;
  final Hue hue;

  /// First billing date; later renewals keep its day of month.
  final Day startDay;
  final Day nextDue;

  /// Days before a renewal to be reminded, or null.
  final int? reminderDays;
  final bool paused;
  final String note;
  final DateTime createdAt;

  bool get isIncome => kind == EntryKind.income;

  int get perMonth => switch (cycle) {
    BillingCycle.weekly => (amount * 52 / 12).round(),
    BillingCycle.monthly => amount,
    BillingCycle.quarterly => (amount / 3).round(),
    BillingCycle.yearly => (amount / 12).round(),
  };

  int get perYear => switch (cycle) {
    BillingCycle.weekly => amount * 52,
    BillingCycle.monthly => amount * 12,
    BillingCycle.quarterly => amount * 4,
    BillingCycle.yearly => amount,
  };
}

class RenewalCalendar {
  const RenewalCalendar({required this.startDay, required this.cycle});

  final Day startDay;
  final BillingCycle cycle;

  /// The renewal [index] cycles after the first one. Counting from the start
  /// keeps the 31st from drifting to the 28th.
  Day occurrence(int index) => switch (cycle) {
    BillingCycle.weekly => startDay.addDays(7 * index),
    BillingCycle.monthly => startDay.addMonths(index),
    BillingCycle.quarterly => startDay.addMonths(3 * index),
    BillingCycle.yearly => startDay.addMonths(12 * index),
  };

  Day firstOnOrAfter(Day day) {
    var index = 0;
    if (day.isAfter(startDay)) {
      final elapsed = day.difference(startDay);
      final longest = switch (cycle) {
        BillingCycle.weekly => 7,
        BillingCycle.monthly => 31,
        BillingCycle.quarterly => 92,
        BillingCycle.yearly => 366,
      };
      index = elapsed ~/ longest;
    }
    var candidate = occurrence(index);
    while (candidate.isBefore(day)) {
      candidate = occurrence(++index);
    }
    return candidate;
  }

  Day after(Day day) => firstOnOrAfter(day.addDays(1));

  Iterable<Day> within(DayRange range) sync* {
    var day = firstOnOrAfter(range.start);
    while (!day.isAfter(range.end)) {
      yield day;
      day = after(day);
    }
  }
}

class LedgerDraft {
  const LedgerDraft({
    this.id,
    required this.kind,
    required this.amount,
    this.categoryId,
    this.description = '',
    required this.day,
    this.starred = false,
  });

  final int? id;
  final EntryKind kind;
  final int amount;
  final int? categoryId;
  final String description;
  final Day day;
  final bool starred;
}

class SubscriptionDraft {
  const SubscriptionDraft({
    this.id,
    required this.name,
    required this.amount,
    this.kind = EntryKind.expense,
    required this.cycle,
    this.categoryId,
    required this.hue,
    required this.startDay,
    this.reminderDays,
    this.note = '',
  });

  final int? id;
  final String name;
  final int amount;
  final EntryKind kind;
  final BillingCycle cycle;
  final int? categoryId;
  final Hue hue;
  final Day startDay;
  final int? reminderDays;
  final String note;
}

abstract interface class FinanceRepository {
  Stream<List<LedgerEntry>> watchEntries();
  Stream<List<Budget>> watchBudgets();
  Stream<List<Subscription>> watchSubscriptions();

  Future<int> saveEntry(LedgerDraft draft);
  Future<void> setStarred(int id, {required bool starred});

  /// Moves the entry to the trash and returns its place there.
  Future<int?> deleteEntry(int id);

  /// Sets the monthly budget of a category, or the overall one when
  /// [categoryId] is null. Null [amount] removes it.
  Future<void> setBudget({required int? categoryId, required int? amount});

  Future<int> saveSubscription(SubscriptionDraft draft);
  Future<void> setSubscriptionPaused(int id, {required bool paused});

  /// Moves it to the trash and returns its place there.
  Future<int?> deleteSubscription(int id);

  /// Books every renewal due up to today exactly once and moves the
  /// subscriptions to their next renewal. Returns how many were booked.
  Future<int> bookDueRenewals();
}
