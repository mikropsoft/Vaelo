import 'package:collection/collection.dart';

import '../../../core/domain/day.dart';
import '../../../core/utils/typed_text.dart';
import 'finance.dart';

/// A list of payments as banks let their customers download it. No two banks
/// agree on the columns, so what they mean is guessed, and the user can say
/// otherwise.
class Statement {
  const Statement._(this.titles, this.rows);

  /// The names of the columns, or null if the file has none.
  final List<String>? titles;

  /// All of them equally long.
  final List<List<String>> rows;

  int get columns => rows.first.length;

  /// What the column says about the first payment that has it.
  String example(int column) =>
      rows.map((row) => row[column]).firstWhereOrNull((cell) => cell.isNotEmpty) ?? '';

  /// Whether the dates in [column] make sense with the day first and with the
  /// month first.
  bool orderMatters(int column) {
    final short = rows
        .map((row) => _yearLast.firstMatch(asciiDigits(row[column])))
        .nonNulls
        .map((match) => (int.parse(match[1]!), int.parse(match[2]!)));
    return short.any((date) => date.$1 != date.$2) &&
        short.every((date) => date.$1 <= 12 && date.$2 <= 12);
  }

  /// Null if there is no table with dates in [text].
  static Statement? read(String text, {Map<String, int> months = const {}}) {
    List<List<String>>? best;
    var most = 0;
    for (final mark in const [';', ',', '\t', '|']) {
      final rows = _split(text, mark);
      // Banks like to begin with a few lines about the account.
      final width = _usualWidth(rows);
      if (width < 2) continue;
      final table = rows.where((row) => row.length == width).toList();
      final cells = table.length * width;
      if (cells > most) {
        most = cells;
        best = table;
      }
    }
    if (best == null) return null;
    bool dated(List<String> row) => row.any((cell) => looksLikeDate(cell, months));
    final first = best.indexWhere(dated);
    if (first < 0) return null;
    final titles = first == 0 ? null : best[first - 1];
    return Statement._(titles, best.skip(first).where(dated).toList());
  }

  static int _usualWidth(List<List<String>> rows) {
    final widths = groupBy(rows, (row) => row.length)..remove(1);
    return maxBy(widths.entries, (e) => e.value.length * (e.key + 1))?.key ?? 0;
  }

  static List<List<String>> _split(String text, String mark) {
    final rows = <List<String>>[];
    var row = <String>[];
    var cell = StringBuffer();
    var quoted = false;
    void endCell() {
      row.add('$cell'.trim());
      cell = StringBuffer();
    }

    void endRow() {
      endCell();
      if (row.any((cell) => cell.isNotEmpty)) rows.add(row);
      row = [];
    }

    for (var i = 0; i < text.length; i++) {
      final letter = text[i];
      if (quoted) {
        if (letter != '"') {
          cell.write(letter);
        } else if (i + 1 < text.length && text[i + 1] == '"') {
          cell.write('"');
          i++;
        } else {
          quoted = false;
        }
      } else if (letter == '"' && '$cell'.trim().isEmpty) {
        cell = StringBuffer();
        quoted = true;
      } else if (letter == mark) {
        endCell();
      } else if (letter == '\n' || letter == '\r') {
        endRow();
      } else {
        cell.write(letter);
      }
    }
    if (row.isNotEmpty || cell.isNotEmpty) endRow();
    return rows;
  }

  static bool looksLikeDate(String cell, [Map<String, int> months = const {}]) =>
      dateOf(cell, months: months, monthFirst: false) != null ||
      dateOf(cell, months: months, monthFirst: true) != null;

  static final _yearFirst = RegExp(r'^(\d{4})[-./ ]?(\d{2})[-./ ]?(\d{2})(?:\D.*)?$');
  static final _yearLast = RegExp(r'^(\d{1,2})[-./ ](\d{1,2})[-./ ](\d{4}|\d{2})(?:[ ,T].*)?$');
  static final _named = RegExp(
    r'^(\d{1,2})[-. ]+(\p{L}+)[-., ]+(\d{4}|\d{2})(?:[ ,T].*)?$',
    unicode: true,
  );

  static Day? dateOf(
    String cell, {
    Map<String, int> months = const {},
    bool monthFirst = false,
  }) {
    final text = asciiDigits(cell.trim());
    int part(RegExpMatch match, int group) => int.parse(match[group]!);
    int fullYear(int year) => year < 100 ? 2000 + year : year;
    if (_yearFirst.firstMatch(text) case final match?) {
      return _valid(part(match, 1), part(match, 2), part(match, 3));
    }
    if (_yearLast.firstMatch(text) case final match?) {
      final (day, month) = monthFirst
          ? (part(match, 2), part(match, 1))
          : (part(match, 1), part(match, 2));
      return _valid(fullYear(part(match, 3)), month, day);
    }
    if (_named.firstMatch(text) case final match?) {
      final month = months[searchKey(match[2]!)];
      if (month != null) return _valid(fullYear(part(match, 3)), month, part(match, 1));
    }
    return null;
  }

  static Day? _valid(int year, int month, int day) {
    if (year < 1970 || year > 2100 || month < 1 || month > 12 || day < 1) return null;
    return day > Day.daysInMonth(year, month) ? null : Day(year, month, day);
  }
}

/// Which column of a [Statement] says what.
class StatementPlan {
  const StatementPlan({
    required this.day,
    required this.amount,
    this.income,
    this.description,
    this.monthFirst = false,
    this.flipped = false,
  });

  /// What the content of [statement] suggests. Null without any amounts.
  static StatementPlan? guess(
    Statement statement, {
    Map<String, int> months = const {},
    bool monthFirst = false,
  }) {
    final rows = statement.rows;
    List<String> column(int i) => [for (final row in rows) row[i]];
    double share(int i, bool Function(String cell) test) {
      final filled = column(i).where((cell) => cell.isNotEmpty).toList();
      return filled.isEmpty ? 0 : filled.where(test).length / filled.length;
    }

    final all = [for (var i = 0; i < statement.columns; i++) i];
    final dates = [
      for (final i in all)
        if (share(i, (cell) => Statement.looksLikeDate(cell, months)) > 0.9) i,
    ];
    if (dates.isEmpty) return null;
    final numbers = [
      for (final i in all)
        if (!dates.contains(i) && share(i, _isAmount) > 0.9) i,
    ];
    // Numbers of accounts and receipts have no decimals.
    final exact = numbers.where((i) => column(i).any(_hasDecimals)).toList();
    final amounts = exact.isEmpty ? numbers : exact;
    if (amounts.isEmpty) return null;
    final texts = [
      for (final i in all)
        if (!dates.contains(i) && !numbers.contains(i)) i,
    ];

    // Some banks have a column for what goes out and one for what comes in.
    int? spent, income;
    for (final (a, b) in [
      for (final a in amounts)
        for (final b in amounts)
          if (a < b) (a, b),
    ]) {
      if (rows.every((row) => _isNothing(row[a]) != _isNothing(row[b]))) {
        (spent, income) = (a, b);
        break;
      }
    }
    final amount = spent ?? amounts.firstWhereOrNull((i) => column(i).any(_isBelowZero));
    return StatementPlan(
      day: dates.first,
      amount: amount ?? amounts.first,
      income: income,
      // What tells the most about a payment is what differs the most.
      description: maxBy(
        texts,
        (i) => column(i).toSet().fold(0, (sum, cell) => sum + cell.length),
      ),
      monthFirst: readsMonthFirst(column(dates.first), usual: monthFirst),
      // A list of nothing but amounts above zero is one of things bought.
      flipped: amount == null,
    );
  }

  final int day;

  /// Everything, or only what was spent if [income] has a column of its own.
  final int amount;
  final int? income;
  final int? description;

  /// Whether 03/04 is the fourth of March.
  final bool monthFirst;

  /// Whether amounts above zero were spent.
  final bool flipped;

  StatementPlan copyWith({
    int? day,
    int? amount,
    int? Function()? income,
    int? Function()? description,
    bool? monthFirst,
    bool? flipped,
  }) => StatementPlan(
    day: day ?? this.day,
    amount: amount ?? this.amount,
    income: income == null ? this.income : income(),
    description: description == null ? this.description : description(),
    monthFirst: monthFirst ?? this.monthFirst,
    flipped: flipped ?? this.flipped,
  );

  static final _shortDate = RegExp(r'^(\d{1,2})[-./ ](\d{1,2})[-./ ]\d');

  /// Whether the [dates] begin with the month, or as [usual] if both would do.
  static bool readsMonthFirst(List<String> dates, {required bool usual}) {
    for (final date in dates) {
      final match = _shortDate.firstMatch(asciiDigits(date));
      if (match == null) continue;
      if (int.parse(match[1]!) > 12) return false;
      if (int.parse(match[2]!) > 12) return true;
    }
    return usual;
  }

  static final _amountShape = RegExp(
    r"^[(\-+−]?\s*[^\d\s,.()]{0,4}\s*[\-−]?\d[\d.,' \u00A0\u202F’]*\s*[^\d\s,.()]{0,4}\s*[)\-−]?$",
  );
  static final _below = RegExp(r'^[(\-−]|[\-−]\d|[\-−]$');
  static final _decimals = RegExp(r'[.,]\d{1,2}(?!\d)');
  static final _digit = RegExp(r'[1-9]');

  static bool _isAmount(String cell) => _amountShape.hasMatch(asciiDigits(cell));
  static bool _isBelowZero(String cell) => _below.hasMatch(cell.trim());
  static bool _hasDecimals(String cell) => _decimals.hasMatch(asciiDigits(cell));
  static bool _isNothing(String cell) => !_digit.hasMatch(asciiDigits(cell));

  /// The payments in [statement]. Rows that make no sense are left out.
  List<LedgerDraft> read(
    Statement statement, {
    required int? Function(String number) amountOf,
    Map<String, int> months = const {},
    int? accountId,
  }) {
    final drafts = <LedgerDraft>[];
    for (final row in statement.rows) {
      final date = Statement.dateOf(row[day], months: months, monthFirst: monthFirst);
      if (date == null) continue;
      final received = switch (income) {
        final column? when !_isNothing(row[column]) => row[column],
        _ => null,
      };
      final cell = received ?? row[amount];
      if (!_isAmount(cell) || _isNothing(cell)) continue;
      final value = amountOf(cell) ?? 0;
      if (value == 0) continue;
      final comesIn = income != null ? received != null : _isBelowZero(cell) == flipped;
      final text = description == null ? '' : row[description!];
      drafts.add(
        LedgerDraft(
          kind: comesIn ? EntryKind.income : EntryKind.expense,
          amount: value,
          day: date,
          description: shortText(text.replaceAll(RegExp(r'\s+'), ' ')),
          accountId: accountId,
        ),
      );
    }
    return drafts;
  }

  Map<String, dynamic> toJson() => {
    'day': day,
    'amount': amount,
    'income': income,
    'description': description,
    'monthFirst': monthFirst,
    'flipped': flipped,
  };

  /// Null if [json] is not about a table with so many [columns].
  static StatementPlan? fromJson(Map<String, dynamic> json, {required int columns}) {
    final plan = StatementPlan(
      day: json['day'] as int,
      amount: json['amount'] as int,
      income: json['income'] as int?,
      description: json['description'] as int?,
      monthFirst: json['monthFirst'] as bool,
      flipped: json['flipped'] as bool,
    );
    final used = [plan.day, plan.amount, ?plan.income, ?plan.description];
    return used.every((column) => column >= 0 && column < columns) ? plan : null;
  }
}

/// The start of a description that is longer than an entry can hold.
String shortText(String text) {
  const most = 120;
  if (text.length <= most) return text;
  // Never through the middle of a letter that takes two units.
  final end = text.codeUnitAt(most - 1) & 0xFC00 == 0xD800 ? most - 1 : most;
  return text.substring(0, end).trimRight();
}

/// [found] without what is already there. Two equal payments on one day are
/// two payments, as long as only one of them is known.
List<LedgerDraft> newPayments(List<LedgerDraft> found, Iterable<LedgerEntry> known) {
  Object key(Day day, EntryKind kind, int amount, String text) =>
      (day, kind, amount, searchKey(text));
  final left = <Object, int>{};
  for (final entry in known) {
    final id = key(entry.day, entry.kind, entry.amount, entry.description);
    left[id] = (left[id] ?? 0) + 1;
  }
  final fresh = <LedgerDraft>[];
  for (final draft in found) {
    final id = key(draft.day, draft.kind, draft.amount, draft.description);
    final same = left[id] ?? 0;
    if (same == 0) {
      fresh.add(draft);
    } else {
      left[id] = same - 1;
    }
  }
  return fresh;
}

/// Knows which category a payment belongs to: from what the user has said, or
/// else from what payments of the same kind had before.
class CategoryGuess {
  CategoryGuess(Iterable<LedgerEntry> known, {Iterable<KindRule> rules = const []})
    : _rules = [
        for (final rule in rules)
          if (searchKey(rule.words).trim() case final words when words.isNotEmpty)
            (words: words, kind: rule.kind, categoryId: rule.categoryId),
      ] {
    for (final entry in known.sortedBy<num>((e) => e.id)) {
      if (entry.parts.isNotEmpty) continue;
      final key = _key(entry.kind, entry.description);
      if (entry.categoryId case final category? when key != null) _byText[key] = category;
    }
  }

  final List<KindRule> _rules;
  final _byText = <(EntryKind, String), int>{};

  /// Banks add numbers of shops, cards and receipts to the name.
  static final _other = RegExp(r'[^\p{L}]+', unicode: true);

  static (EntryKind, String)? _key(EntryKind kind, String text) {
    final words = searchKey(text).replaceAll(_other, ' ').trim();
    return words.isEmpty ? null : (kind, words);
  }

  int? of(EntryKind kind, String description) {
    final text = searchKey(description);
    for (final rule in _rules) {
      if (rule.kind == kind && text.contains(rule.words)) return rule.categoryId;
    }
    return _byText[_key(kind, description)];
  }
}

/// A [CategoryRule] and what kind of money its category is for.
typedef KindRule = ({String words, EntryKind kind, int categoryId});
