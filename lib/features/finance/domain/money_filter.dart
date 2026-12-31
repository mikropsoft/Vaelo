import '../../../core/domain/day.dart';
import '../../../core/domain/money.dart';
import '../../../core/utils/typed_text.dart';
import 'account.dart';
import 'finance.dart';

/// Which movements of money a list shows.
enum MoneyShow {
  all,
  expenses,
  incomes,
  transfers;

  /// The only kind of entries it has, or null.
  EntryKind? get kind => switch (this) {
    expenses => EntryKind.expense,
    incomes => EntryKind.income,
    _ => null,
  };
}

/// What the history of money is narrowed down to.
class MoneyFilter {
  const MoneyFilter({
    this.show = MoneyShow.all,
    this.categoryId,
    this.accountId,
    this.range,
    this.query = '',
    this.asked,
  });

  final MoneyShow show;
  final int? categoryId;
  final int? accountId;
  final DayRange? range;
  final String query;

  /// The [query] as an amount, if it is one.
  final int? asked;

  bool get isEmpty =>
      show == MoneyShow.all &&
      categoryId == null &&
      accountId == null &&
      range == null &&
      query.trim().isEmpty;

  /// Whether [query] can only be meant as an amount.
  static bool looksLikeAmount(String query) => _amount.hasMatch(asciiDigits(query.trim()));
  static final _amount = RegExp(r'^\d[\d.,\s]*$');

  /// A whole number also finds what comes after its decimal mark.
  bool _isAsked(int amount) => switch (asked) {
    null => false,
    final asked =>
      amount == asked || asked % amountUnit == 0 && amount ~/ amountUnit == asked ~/ amountUnit,
  };

  /// [categoryNames] lets the query find the names of categories as well.
  List<LedgerEntry> entries(
    Iterable<LedgerEntry> all, {
    String Function(LedgerEntry entry)? categoryNames,
  }) {
    if (show == MoneyShow.transfers) return const [];
    final search = TextSearch(query);
    return [
      for (final entry in all)
        if ((show.kind == null || entry.kind == show.kind) &&
            (categoryId == null || entry.isIn(categoryId)) &&
            (accountId == null || entry.accountId == accountId) &&
            (range?.contains(entry.day) ?? true) &&
            (_isAsked(entry.amount) ||
                search.finds(
                  entry,
                  () => [entry.description],
                  more: categoryNames?.call(entry) ?? '',
                )))
          entry,
    ];
  }

  List<Transfer> transfers(
    Iterable<Transfer> all, {
    required String Function(int? accountId) accountName,
  }) {
    if (show.kind != null || categoryId != null) return const [];
    final search = TextSearch(query);
    return [
      for (final transfer in all)
        if ((accountId == null || transfer.fromId == accountId || transfer.toId == accountId) &&
            (range?.contains(transfer.day) ?? true) &&
            (_isAsked(transfer.amount) ||
                search.finds(
                  transfer,
                  () => [transfer.description],
                  more: '${accountName(transfer.fromId)}\n${accountName(transfer.toId)}',
                )))
          transfer,
    ];
  }

  /// What of [entry] counts here: only a part if it was split.
  int amountOf(LedgerEntry entry) => categoryId == null
      ? entry.amount
      : entry.shares
            .where((share) => share.categoryId == categoryId)
            .fold(0, (sum, share) => sum + share.amount);
}
