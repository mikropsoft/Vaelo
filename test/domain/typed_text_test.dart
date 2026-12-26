import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/l10n/l10n.dart';
import 'package:vaelo/core/utils/typed_text.dart';

void main() {
  test('digits of every keyboard count as digits', () {
    expect(asciiDigits('١٢٫٥'), '12.5');
    expect(asciiDigits('१२३'), '123');
    expect(asciiDigits('１２，５'), '12,5');
    expect(parseDecimal('٣٫٥'), 3.5);
  });

  test('a mark with three digits behind it groups thousands', () {
    expect(parseDecimal('1.250'), 1250);
    expect(parseDecimal('1,250'), 1250);
    expect(parseDecimal('1 250,50'), 1250.5);
    expect(parseDecimal('1.250.000'), 1250000);
    expect(parseDecimal('0,5'), 0.5);
    expect(parseDecimal('0,500'), 0.5, reason: 'nobody groups zero');
    expect(parseDecimal('.125'), 0.125);
    expect(parseDecimal('1.250', decimalMark: '.'), 1.25);
    expect(parseDecimal('1,250', decimalMark: '.'), 1250);
    expect(parseDecimal('1.250,125'), 1250.125);
    expect(parseDecimal(''), isNull);
    expect(parseDecimal(','), isNull);
  });

  test('numbers written by the app are read back as they were', () {
    for (final code in ['en', 'de', 'tr', 'ar', 'hi', 'fr']) {
      final formats = Formats(
        l10n: lookupAppLocalizations(Locale(code)),
        currency: 'USD',
        use24Hour: true,
      );
      for (final value in [0.125, 72.355, 0.25, 1250.0, 72.5, 10000.125, 95.0]) {
        final written = formats.numberInput(value);
        expect(formats.readNumber(written), value, reason: '$code: $written');
      }
    }
  });

  test('number fields refuse letters and keep the caret in place', () {
    final value = const DecimalFormatter().formatEditUpdate(
      TextEditingValue.empty,
      const TextEditingValue(text: '1a٢b3', selection: TextSelection.collapsed(offset: 3)),
    );
    expect(value.text, '123');
    expect(value.selection.end, 2);
  });

  test('a search ignores case, accents and letter variants', () {
    bool finds(String query, String text) => TextSearch(query).matches(text);
    expect(finds('istanbul', 'İstanbul'), isTrue);
    expect(finds('ISPARTA', 'Isparta gezisi'), isTrue);
    expect(finds('cafe', 'Café'), isTrue);
    expect(finds('Übung', 'die ubung'), isTrue);
    expect(finds('أحمد', 'احمد'), isTrue);
    expect(finds('купить', 'Купить хлеб'), isTrue);
    expect(finds('牛乳', '牛乳を買う'), isTrue);
    expect(finds('tea', 'coffee'), isFalse);
    expect(TextSearch('  ').isEmpty, isTrue);
  });

  test('every word of a search has to be somewhere, in any order', () {
    final item = Object();
    bool finds(String query, {String more = ''}) =>
        TextSearch(query)
            .finds(item, () => ['Call the dentist', 'Ask about Friday'], more: more);
    expect(finds('friday dentist'), isTrue);
    expect(finds('friday doctor'), isFalse);
    expect(finds('dentist health', more: 'Health'), isTrue, reason: 'its category');
    expect(finds('dentist health', more: 'Work'), isFalse, reason: 'which may change');
  });

  test('found words are marked where they stand', () {
    List<String> marks(String query, String text) => [
      for (final mark in TextSearch(query).marksIn(text)) text.substring(mark.start, mark.end),
    ];
    expect(marks('istanbul', 'Nach İstanbul'), ['İstanbul']);
    expect(marks('strasse', 'Die Straße'), ['Straße']);
    expect(marks('cafe', 'Cafe\u0301 und mehr'), ['Cafe\u0301']);
    expect(marks('an na', 'Banana'), ['anana']);
    expect(marks('b a', '😀 b a'), ['b', 'a']);
    expect(marks('x', 'none'), isEmpty);
  });

  test('a long text shows the part a search is about', () {
    final text = '${'word ' * 40}\n\nthe needle is here ${'more ' * 60}';
    final part = TextSearch('needle').excerpt(text)!;
    expect(part, startsWith('…'));
    expect(part, contains('the needle is here'));
    expect(part, endsWith('…'));
    expect(part.length, lessThan(125));
    expect(TextSearch('needle').excerpt('a needle'), 'a needle');
    expect(TextSearch('nothing').excerpt(text), isNull);
  });
}
