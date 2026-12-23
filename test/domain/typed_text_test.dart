import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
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
    expect(parseDecimal(''), isNull);
    expect(parseDecimal(','), isNull);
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
}
