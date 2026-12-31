import 'dart:typed_data';

import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';
import '../../../core/domain/money.dart';
import '../../../core/domain/photo.dart';
import 'account.dart';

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
    this.accountId,
    required this.createdAt,
    this.parts = const [],
    this.photos = const [],
  });

  /// Every photo makes the backups larger.
  static const maxPhotos = 5;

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

  /// Where the money lies, or null if that was not noted.
  final int? accountId;
  final DateTime createdAt;

  /// What of the amount belongs to other categories.
  final List<EntryPart> parts;

  /// The receipt.
  final List<EntryPhoto> photos;

  int get signedAmount => kind == EntryKind.income ? amount : -amount;

  /// The categories with what each of them gets, its own one first.
  Iterable<({int? categoryId, int amount})> get shares sync* {
    final own = parts.fold(amount, (left, part) => left - part.amount);
    if (own > 0 || parts.isEmpty) yield (categoryId: categoryId, amount: own);
    for (final part in parts) {
      yield (categoryId: part.categoryId, amount: part.amount);
    }
  }

  bool isIn(int? category) => shares.any((share) => share.categoryId == category);

  LedgerEntry holding({List<EntryPart>? parts, List<EntryPhoto>? photos}) => LedgerEntry(
    id: id,
    kind: kind,
    amount: amount,
    categoryId: categoryId,
    description: description,
    day: day,
    starred: starred,
    subscriptionId: subscriptionId,
    subscriptionDue: subscriptionDue,
    accountId: accountId,
    createdAt: createdAt,
    parts: parts ?? this.parts,
    photos: photos ?? this.photos,
  );
}

/// A piece of an entry that was spent on something else, such as the soap among
/// the groceries.
class EntryPart {
  const EntryPart({
    required this.id,
    required this.entryId,
    required this.categoryId,
    required this.amount,
  });

  final int id;
  final int entryId;
  final int? categoryId;
  final int amount;
}

typedef PartDraft = ({int? categoryId, int amount});

/// A picture of the receipt.
class EntryPhoto extends Photo {
  const EntryPhoto({
    required super.id,
    required this.entryId,
    required super.width,
    required super.height,
    required super.sortOrder,
  });

  final int entryId;
}

/// Payments from the bank whose text contains [words] belong to a category.
class CategoryRule {
  const CategoryRule({
    required this.id,
    required this.words,
    required this.categoryId,
    required this.createdAt,
  });

  final int id;
  final String words;
  final int categoryId;
  final DateTime createdAt;
}

class Budget {
  const Budget({
    required this.id,
    required this.categoryId,
    required this.amount,
    this.sinceDay,
    this.carried = 0,
  });
  final int id;

  /// Null for the overall monthly budget.
  final int? categoryId;
  final int amount;

  /// The first day of the month from which the [amount] applies, and what had
  /// been left over until then. A new limit never changes the past.
  final Day? sinceDay;
  final int carried;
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
    this.interval = 1,
    required this.categoryId,
    required this.hue,
    required this.startDay,
    required this.nextDue,
    this.untilDay,
    required this.reminderDays,
    required this.paused,
    this.accountId,
    required this.note,
    required this.createdAt,
  });

  final int id;
  final String name;
  final int amount;
  final EntryKind kind;
  final BillingCycle cycle;

  /// Every how many weeks, months, quarters or years it comes.
  final int interval;
  final int? categoryId;
  final Hue hue;

  /// First billing date; later renewals keep its day of month.
  final Day startDay;
  final Day nextDue;

  /// The last day on which it may come, such as the end of the instalments.
  final Day? untilDay;

  /// Days before a renewal to be reminded, or null.
  final int? reminderDays;
  final bool paused;
  final int? accountId;
  final String note;
  final DateTime createdAt;

  bool get isIncome => kind == EntryKind.income;

  /// Whether the last one has been booked.
  bool get isOver => untilDay != null && nextDue.isAfter(untilDay!);
  bool get isRunning => !paused && !isOver;

  RenewalCalendar get calendar =>
      RenewalCalendar(startDay: startDay, cycle: cycle, interval: interval, untilDay: untilDay);

  int get perMonth => (amount * _timesPerYear / 12 / interval).round();
  int get perYear => (amount * _timesPerYear / interval).round();

  int get _timesPerYear => switch (cycle) {
    BillingCycle.weekly => 52,
    BillingCycle.monthly => 12,
    BillingCycle.quarterly => 4,
    BillingCycle.yearly => 1,
  };
}

class RenewalCalendar {
  const RenewalCalendar({
    required this.startDay,
    required this.cycle,
    this.interval = 1,
    this.untilDay,
  });

  final Day startDay;
  final BillingCycle cycle;
  final int interval;
  final Day? untilDay;

  /// Whether nothing comes on [day] any more.
  bool isOverOn(Day day) => untilDay != null && day.isAfter(untilDay!);

  /// How many there are altogether, or null if it never ends.
  int? get times => untilDay == null ? null : within(DayRange(startDay, untilDay!)).length;

  /// The same, ending with the one called [count].
  RenewalCalendar ending(int count) => RenewalCalendar(
    startDay: startDay,
    cycle: cycle,
    interval: interval,
    untilDay: occurrence(count - 1),
  );

  /// The renewal [index] cycles after the first one. Counting from the start
  /// keeps the 31st from drifting to the 28th.
  Day occurrence(int index) => switch (cycle) {
    BillingCycle.weekly => startDay.addDays(7 * interval * index),
    BillingCycle.monthly => startDay.addMonths(interval * index),
    BillingCycle.quarterly => startDay.addMonths(3 * interval * index),
    BillingCycle.yearly => startDay.addMonths(12 * interval * index),
  };

  /// The next one as if there was no end.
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
      index = elapsed ~/ (longest * interval);
    }
    var candidate = occurrence(index);
    while (candidate.isBefore(day)) {
      candidate = occurrence(++index);
    }
    return candidate;
  }

  Day after(Day day) => firstOnOrAfter(day.addDays(1));

  Iterable<Day> within(DayRange range) sync* {
    final last = untilDay == null ? range.end : Day.min(range.end, untilDay!);
    var day = firstOnOrAfter(range.start);
    while (!day.isAfter(last)) {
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
    this.accountId,
    this.parts = const [],
    this.newPhotos = const [],
    this.droppedPhotos = const {},
  });

  final int? id;
  final EntryKind kind;
  final int amount;
  final int? categoryId;
  final String description;
  final Day day;
  final bool starred;
  final int? accountId;
  final List<PartDraft> parts;

  /// Pictures to add, and the ids of those to take out.
  final List<PhotoDraft> newPhotos;
  final Set<int> droppedPhotos;
}

class SubscriptionDraft {
  const SubscriptionDraft({
    this.id,
    required this.name,
    required this.amount,
    this.kind = EntryKind.expense,
    required this.cycle,
    this.interval = 1,
    this.categoryId,
    required this.hue,
    required this.startDay,
    this.untilDay,
    this.reminderDays,
    this.accountId,
    this.note = '',
  });

  final int? id;
  final String name;
  final int amount;
  final EntryKind kind;
  final BillingCycle cycle;
  final int interval;
  final int? categoryId;
  final Hue hue;
  final Day startDay;
  final Day? untilDay;
  final int? reminderDays;
  final int? accountId;
  final String note;
}

abstract interface class FinanceRepository {
  Stream<List<LedgerEntry>> watchEntries();
  Stream<List<Budget>> watchBudgets();
  Stream<List<Subscription>> watchSubscriptions();
  Stream<List<Account>> watchAccounts();
  Stream<List<Transfer>> watchTransfers();

  /// In the order they were made.
  Stream<List<CategoryRule>> watchRules();

  Future<int> saveEntry(LedgerDraft draft);

  /// Saves entries that come from elsewhere in one go and returns their ids.
  Future<List<int>> saveEntries(List<LedgerDraft> drafts);

  /// Takes [saveEntries] back.
  Future<void> removeEntries(List<int> ids);

  /// What the picture of a receipt shows, or null if it is gone.
  Future<Uint8List?> photo(int id);

  /// Sorts payments with [words] into a category, and no longer into the one
  /// they had.
  Future<void> setRule(String words, int categoryId);
  Future<void> deleteRule(int id);

  /// Moves the entry to the trash and returns its place there.
  Future<int?> deleteEntry(int id);

  /// Sets the monthly budget of a category, or the overall one when
  /// [categoryId] is null. Null [amount] removes it. It applies from the month
  /// that begins on [since], into which [carried] was left over.
  Future<void> setBudget({
    required int? categoryId,
    required int? amount,
    Day? since,
    int carried = 0,
  });

  /// What is left of all budgets is counted afresh from the month that begins
  /// on [since].
  Future<void> restartBudgets(Day since);

  Future<int> saveSubscription(SubscriptionDraft draft);
  Future<void> setSubscriptionPaused(int id, {required bool paused});

  /// Moves it to the trash and returns its place there.
  Future<int?> deleteSubscription(int id);

  Future<int> saveAccount(AccountDraft draft);
  Future<void> reorderAccounts(List<int> orderedIds);

  /// Moves it to the trash and returns its place there. Its entries stay, only
  /// without an account.
  Future<int?> deleteAccount(int id);

  Future<int> saveTransfer(TransferDraft draft);

  /// Moves it to the trash and returns its place there.
  Future<int?> deleteTransfer(int id);

  /// Books every renewal due up to today exactly once and moves the
  /// subscriptions to their next renewal. Returns how many were booked.
  Future<int> bookDueRenewals();
}
