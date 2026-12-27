import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/l10n/l10n.dart';
import 'package:vaelo/core/utils/old_text.dart';
import 'package:vaelo/features/finance/domain/finance.dart';
import 'package:vaelo/features/finance/domain/statement.dart';

/// Files as banks let people download them.
void main() {
  final fmt = Formats(
    l10n: lookupAppLocalizations(parseLocale('en')),
    currency: 'EUR',
    use24Hour: true,
  );
  const months = {'jul': 7, 'july': 7, 'temmuz': 7, 'may': 5};

  List<(String, int, String)> read(
    String text, {
    bool monthFirst = false,
    StatementPlan Function(StatementPlan plan)? change,
  }) {
    final statement = Statement.read(text, months: months)!;
    final guess = StatementPlan.guess(statement, months: months, monthFirst: monthFirst)!;
    return [
      for (final draft in (change?.call(guess) ?? guess).read(
        statement,
        amountOf: fmt.readAmount,
        months: months,
      ))
        (
          draft.day.iso,
          (draft.kind == EntryKind.income ? draft.amount : -draft.amount) ~/ 10,
          draft.description,
        ),
    ];
  }

  test('a German file with a few lines about the account in front', () {
    expect(
      read('''
Kontoauszug;12345678
Zeitraum:;01.07.2026 - 31.07.2026

Buchungstag;Wertstellung;Vorgang;Verwendungszweck;Betrag;Währung
03.07.2026;03.07.2026;Lastschrift;"REWE SAGT DANKE; 4711";-23,45;EUR
01.07.2026;02.07.2026;Gutschrift;Gehalt Juli;2.500,00;EUR
Kontostand;;;;2.476,55;EUR
'''),
      [('2026-07-03', -2345, 'REWE SAGT DANKE; 4711'), ('2026-07-01', 250000, 'Gehalt Juli')],
    );
  });

  test('an American file, where the month comes first', () {
    const file = '''
"Date","Description","Amount","Balance"
"07/13/2026","STARBUCKS #123 ""SEATTLE""","-4.50","995.50"
"07/02/2026","PAYROLL","1,000.00","1,000.00"
''';
    expect(read(file), [
      ('2026-07-13', -450, 'STARBUCKS #123 "SEATTLE"'),
      ('2026-07-02', 100000, 'PAYROLL'),
    ]);
  });

  test('a British file with one column for each direction', () {
    expect(
      read('''
Date,Type,Description,Paid out,Paid in,Balance
03 Jul 2026,VIS,TESCO STORES,£12.30,,£487.70
02-July-26,CR,A SMITH,,£50.00,£500.00
'''),
      [('2026-07-03', -1230, 'TESCO STORES'), ('2026-07-02', 5000, 'A SMITH')],
    );
  });

  test('a Turkish file with the currency behind the amount', () {
    expect(
      read('''
Tarih;Açıklama;Tutar;Bakiye
03/07/2026 14:20;MİGROS İSTANBUL;-1.234,56 TL;5.000,00 TL
05 Temmuz 2026;HAVALE;150,00 TL;6.234,56 TL
'''),
      [('2026-07-03', -123456, 'MİGROS İSTANBUL'), ('2026-07-05', 15000, 'HAVALE')],
    );
  });

  test('a card that lists purchases above zero', () {
    const file = '2026-07-03\tBakery\t4.20\n2026-07-04\tBookshop\t18.00\n';
    expect(read(file), [('2026-07-03', -420, 'Bakery'), ('2026-07-04', -1800, 'Bookshop')]);
    expect(read(file, change: (plan) => plan.copyWith(flipped: false)).first.$2, 420);
  });

  test('less common ways to write a minus', () {
    final amounts = read('''
Date,Text,Amount
2026-07-01,a,(12.50)
2026-07-02,b,12.50-
2026-07-03,c,−3.00
2026-07-04,d,€ -7.00
2026-07-05,e,+8.00
''').map((payment) => payment.$2);
    expect(amounts, [-1250, -1250, -300, -700, 800]);
  });

  test('other columns can be chosen, and what makes no sense is left out', () {
    const file = '''
Booked;Valued;Shop;Note;Amount
04.05.2026;06.05.2026;Baker;Bread and two rolls;-3,00
05.05.2026;07.05.2026;Baker;Cake;0,00
''';
    expect(read(file), [('2026-05-04', -300, 'Bread and two rolls')]);
    expect(
      read(
        file,
        change: (plan) => plan.copyWith(day: 1, description: () => 2, monthFirst: true),
      ),
      [('2026-06-05', -300, 'Baker')],
    );
    expect(read(file, change: (plan) => plan.copyWith(description: () => null)).single.$3, '');
    expect(read(file, change: (plan) => plan.copyWith(amount: 3)), isEmpty);
  });

  test('the order in a date is only asked where it is in doubt', () {
    bool doubt(String days) =>
        Statement.read(days.split(' ').map((day) => '$day;Shop;-1,00').join('\n'))!
            .orderMatters(0);
    expect(doubt('04/05/2026 05/06/2026'), isTrue);
    expect(doubt('04/05/2026 25/06/2026'), isFalse);
    expect(doubt('05/05/2026 06/06/2026'), isFalse);
    expect(doubt('2026-05-04'), isFalse);
  });

  test('columns are named after their title and show an example', () {
    final statement = Statement.read('Day;Shop\n2026-05-04;\n2026-05-05;Baker')!;
    expect(statement.titles, ['Day', 'Shop']);
    expect(statement.example(1), 'Baker');
    expect(Statement.read('2026-05-04;Baker\n2026-05-05;Shoes')!.titles, isNull);
  });

  test('files that are something else are turned down', () {
    for (final file in [
      '',
      'Hello',
      'a,b,c\n1,2,3',
      '{"version": 5}',
      '\u0000PK\u0003;\u0004',
    ]) {
      expect(Statement.read(file), isNull, reason: file);
    }
    final statement = Statement.read('2026-05-04;Baker\n2026-05-05;Shoes')!;
    expect(StatementPlan.guess(statement), isNull, reason: 'no amounts');
  });

  group('what is already there', () {
    final day = Day(2026, 7, 3);
    LedgerDraft draft(int amount, String text, {EntryKind kind = EntryKind.expense}) =>
        LedgerDraft(kind: kind, amount: amount, day: day, description: text);
    LedgerEntry entry(int id, LedgerDraft of, {int? category}) => LedgerEntry(
      id: id,
      kind: of.kind,
      amount: of.amount,
      categoryId: category,
      description: of.description,
      day: of.day,
      starred: false,
      subscriptionId: null,
      subscriptionDue: null,
      accountId: null,
      createdAt: DateTime(2026, 7, 3),
    );

    test('is not added again, but two equal payments are two', () {
      final coffee = draft(450, 'Coffee');
      final known = [entry(1, draft(450, 'COFFEE'))];
      expect(newPayments([coffee, coffee], known), [coffee]);
      expect(newPayments([coffee], known), isEmpty);
      final other = [draft(451, 'Coffee'), draft(450, 'Coffee', kind: EntryKind.income)];
      expect(newPayments(other, known), other);
    });

    test('tells the category of the same shop', () {
      final guess = CategoryGuess([
        entry(2, draft(100, 'REWE 4711'), category: 8),
        entry(1, draft(100, 'Rewe 12'), category: 7),
        entry(3, draft(100, 'Baker')),
        entry(4, draft(100, '4711'), category: 9),
      ]);
      expect(guess.of(EntryKind.expense, 'rewe #99'), 8, reason: 'the newest counts');
      expect(guess.of(EntryKind.income, 'rewe #99'), isNull);
      expect(guess.of(EntryKind.expense, 'Baker'), isNull);
      expect(guess.of(EntryKind.expense, '1234'), isNull);
    });
  });

  group('the letters of a file', () {
    String text(List<int> bytes, [String language = 'en']) =>
        readOldText(Uint8List.fromList(bytes), language: language);

    test('are read in UTF-8 and UTF-16', () {
      expect(text(utf8.encode('Größe ı 日本')), 'Größe ı 日本');
      expect(text([0xEF, 0xBB, 0xBF, ...utf8.encode('Tarih')]), 'Tarih');
      expect(text([0xFF, 0xFE, 0x31, 0x01]), 'ı');
      expect(text([0xFE, 0xFF, 0x01, 0x31]), 'ı');
      expect(text([]), '');
    });

    test('are read in the old code page of the language', () {
      expect(text([0x47, 0xF6, 0xDF, 0x80], 'de'), 'Göß€');
      expect(text([0xDE, 0xFD, 0xF0], 'tr'), 'Şığ');
      expect(text([0xB9, 0xE6, 0xF3], 'pl'), 'ąćó');
      expect(text([0xCF, 0xF0, 0xE8], 'ru'), 'При');
      expect(text([0xC1, 0xE1], 'el'), 'Αα');
    });
  });
}
