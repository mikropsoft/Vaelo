import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/l10n/l10n.dart';

Formats _formats(String code, {String currency = 'EUR', bool use24Hour = false}) => Formats(
  l10n: lookupAppLocalizations(parseLocale(code)),
  currency: currency,
  use24Hour: use24Hour,
);

void main() {
  final day = Day(2026, 5, 7);

  test('every language writes dates, times and money', () {
    for (final language in languages) {
      final formats = _formats(language.code);
      for (final text in [
        formats.fullDate(day),
        formats.monthYear(day),
        formats.month(day),
        formats.shortWeekday(day),
        formats.narrowWeekday(1),
        formats.time(13 * 60 + 5),
        formats.hour(13),
        formats.money(1234560),
        formats.compactMoney(123456000),
        formats.year(day),
        formats.narrowMonth(day),
        formats.plainWeekday(5),
        formats.percentGain(0.12),
        formats.duration(95),
      ]) {
        expect(text.trim(), isNotEmpty, reason: language.code);
      }
    }
  });

  test('months bend inside a sentence where the language asks for it', () {
    expect(_formats('ru').month(day), 'мая');
    expect(_formats('pl').month(day), 'maja');
    expect(_formats('fi').month(day), 'toukokuu');
    expect(_formats('de').month(day), 'Mai');
  });

  test('dates that stand alone begin with a capital', () {
    expect(_formats('fr').monthYear(day), 'Mai 2026');
    expect(_formats('es').weekday(day), 'Jueves');
  });

  test('the clock follows the language unless 24 hours are chosen', () {
    expect(_formats('de').time(13 * 60 + 5), '13:05');
    expect(_formats('en').time(13 * 60 + 5), contains('PM'));
    expect(_formats('en', use24Hour: true).time(13 * 60 + 5), '13:05');
    expect(_formats('tr').clock24, isTrue);
    expect(_formats('en').clock24, isFalse);
  });

  test('a sign stays beside its number in right-to-left text', () {
    expect(_formats('ar').percentGain(0.12), contains('\u200E+1'));
    expect(_formats('de').money(-5000), startsWith('−'));
  });

  test('currencies without cents show none', () {
    expect(_formats('ja', currency: 'JPY').money(1200000), isNot(contains('.')));
    expect(_formats('ja', currency: 'JPY').amountInput(1200000), '1200');
  });

  test('spreadsheets get the marks they expect in each language', () {
    expect(_formats('en').columnMark, ',');
    expect(_formats('en').amountCell(1234500), '1234.50');
    expect(_formats('de').columnMark, ';');
    expect(_formats('de').amountCell(1234500), '1234,50');
    expect(_formats('tr').columnMark, ';');
  });

  test('lists use the comma of their script', () {
    expect(_formats('ar').comma, '، ');
    expect(_formats('zh_Hant').comma, '、');
    expect(_formats('hu').comma, ', ');
  });
}
