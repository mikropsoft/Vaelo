import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/features/finance/domain/account.dart';
import 'package:vaelo/features/finance/domain/finance.dart';
import 'package:vaelo/features/finance/domain/finance_summary.dart';
import 'package:vaelo/features/finance/domain/money_filter.dart';
import 'package:vaelo/features/finance/domain/statement.dart';

void main() {
  final day = Day(2026, 7, 3);
  LedgerEntry entry(
    int id,
    int amount, {
    String text = '',
    int? category,
    int? account,
    EntryKind kind = EntryKind.expense,
    List<(int?, int)> parts = const [],
  }) => LedgerEntry(
    id: id,
    kind: kind,
    amount: amount,
    categoryId: category,
    description: text,
    day: day.addDays(id),
    starred: false,
    subscriptionId: null,
    subscriptionDue: null,
    accountId: account,
    createdAt: DateTime(2026),
    parts: [
      for (final (category, amount) in parts)
        EntryPart(id: 0, entryId: id, categoryId: category, amount: amount),
    ],
  );

  final all = [
    entry(1, 23450, text: 'Market', category: 1, parts: [(2, 3450)]),
    entry(2, 23000, text: 'Cinema', category: 3, account: 7),
    entry(3, 500000, text: 'Salary', kind: EntryKind.income),
  ];
  final moved = [
    Transfer(
      id: 1,
      fromId: 7,
      toId: 8,
      amount: 23000,
      day: day,
      description: 'Savings',
      createdAt: DateTime(2026),
    ),
  ];
  List<int> ids(MoneyFilter filter) => [for (final e in filter.entries(all)) e.id];
  int transfers(MoneyFilter filter) =>
      filter.transfers(moved, accountName: (id) => id == 7 ? 'Purse' : 'Bank').length;

  test('an amount finds what costs as much', () {
    expect(MoneyFilter.looksLikeAmount('23.45'), isTrue);
    expect(MoneyFilter.looksLikeAmount('23 books'), isFalse);
    expect(ids(const MoneyFilter(query: '23.45', asked: 23450)), [1]);
    expect(ids(const MoneyFilter(query: '23', asked: 23000)), [1, 2]);
    expect(transfers(const MoneyFilter(query: '23', asked: 23000)), 1);
  });

  test('days, accounts and kinds narrow the list down', () {
    expect(ids(const MoneyFilter(show: MoneyShow.incomes)), [3]);
    expect(ids(const MoneyFilter(show: MoneyShow.transfers)), isEmpty);
    expect(ids(MoneyFilter(range: DayRange(day, day.addDays(2)))), [1, 2]);
    expect(ids(const MoneyFilter(accountId: 7)), [2]);
    expect(transfers(const MoneyFilter(accountId: 8)), 1);
    expect(transfers(const MoneyFilter(accountId: 9)), 0);
    expect(transfers(const MoneyFilter(show: MoneyShow.expenses)), 0);
    expect(transfers(const MoneyFilter(query: 'purse')), 1);
  });

  test('a split entry counts with its part of the category', () {
    const soap = MoneyFilter(show: MoneyShow.expenses, categoryId: 2);
    final found = soap.entries(all);
    expect(found.map((e) => e.id), [1]);
    expect(totalsOf(found, amountOf: soap.amountOf).expense, 3450);
    expect(const MoneyFilter(categoryId: 1).amountOf(all.first), 20000);
  });

  test('rules come before what was paid earlier, and split entries teach nothing', () {
    final guess = CategoryGuess(
      [
        entry(1, 1000, text: 'REWE 123', category: 1),
        entry(2, 1000, text: 'IKEA', category: 5, parts: [(6, 100)]),
      ],
      rules: const [(words: 'Rewe City', kind: EntryKind.expense, categoryId: 9)],
    );
    expect(guess.of(EntryKind.expense, 'rewe 456'), 1);
    expect(guess.of(EntryKind.expense, 'Thank you REWE CITY 8'), 9);
    expect(guess.of(EntryKind.income, 'Thank you REWE CITY 8'), isNull);
    expect(guess.of(EntryKind.expense, 'Ikea'), isNull);
  });
}
