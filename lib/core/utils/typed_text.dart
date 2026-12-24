import 'package:flutter/services.dart';

/// Digits of the scripts Vaelo's languages are typed in, as offsets to ASCII.
String asciiDigits(String text) {
  if (!text.codeUnits.any((unit) => unit >= 0x0660)) return text;
  return String.fromCharCodes([
    for (final unit in text.codeUnits)
      switch (unit) {
        >= 0x0660 && <= 0x0669 => unit - 0x0660 + 0x30,
        >= 0x06F0 && <= 0x06F9 => unit - 0x06F0 + 0x30,
        >= 0x0966 && <= 0x096F => unit - 0x0966 + 0x30,
        >= 0xFF10 && <= 0xFF19 => unit - 0xFF10 + 0x30,
        0x066B || 0xFF0E => 0x2E,
        0x066C || 0x060C || 0xFF0C => 0x2C,
        _ => unit,
      },
  ]);
}

/// Reads a number typed with either a dot or a comma as decimal mark. A mark
/// that repeats or has three digits after it only groups thousands, unless it
/// is the [decimalMark] of the user's language.
double? parseDecimal(String raw, {String? decimalMark}) {
  final text = asciiDigits(raw).replaceAll(RegExp('[^0-9.,]'), '');
  final mark = text.lastIndexOf(RegExp('[.,]'));
  if (mark < 0) return double.tryParse(text);
  final whole = text.substring(0, mark).replaceAll(RegExp('[.,]'), '');
  final rest = text.substring(mark + 1);
  final decimal =
      text.indexOf(text[mark]) == mark && (rest.length <= 2 || text[mark] == decimalMark);
  return double.tryParse(decimal ? '$whole.$rest' : '$whole$rest');
}

/// Lets only numbers through and turns every keyboard's digits into ASCII.
class DecimalFormatter extends TextInputFormatter {
  const DecimalFormatter();

  static final _other = RegExp('[^0-9.,]');

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final text = asciiDigits(newValue.text);
    if (!text.contains(_other)) {
      return text == newValue.text ? newValue : newValue.copyWith(text: text);
    }
    String clean(String part) => part.replaceAll(_other, '');
    final caret = newValue.selection.end < 0 ? text.length : newValue.selection.end;
    return TextEditingValue(
      text: clean(text),
      selection: TextSelection.collapsed(offset: clean(text.substring(0, caret)).length),
    );
  }
}

/// Folds case, accents and letter variants, so that a search for "istanbul"
/// finds "İstanbul" and "cafe" finds "Café".
String searchKey(String text) {
  final lower = text.toLowerCase();
  if (!lower.codeUnits.any((unit) => unit > 0x7F)) return lower;
  final folded = StringBuffer();
  for (final rune in lower.runes) {
    if (_isMark(rune)) continue;
    folded.write(_folds[rune] ?? String.fromCharCode(rune));
  }
  return folded.toString();
}

/// What a search field asks for.
class TextSearch {
  TextSearch(String query) : _needle = searchKey(query.trim());

  final String _needle;

  bool get isEmpty => _needle.isEmpty;

  bool matches(String text) => searchKey(text).contains(_needle);
}

bool _isMark(int rune) =>
    rune >= 0x0300 && rune <= 0x036F ||
    rune >= 0x064B && rune <= 0x0652 ||
    rune == 0x0640 ||
    rune == 0x0670;

final Map<int, String> _folds = {
  for (final MapEntry(key: plain, value: variants) in _variants.entries)
    for (final rune in variants.runes) rune: plain,
};

const _variants = {
  'a': 'àáâãäåāăąǎạảấầẩẫậắằẳẵặ', 'ae': 'æ', 'c': 'çćĉċč', 'd': 'ďđð', //
  'e': 'èéêëēĕėęěẹẻẽếềểễệ', 'g': 'ĝğġģ', 'h': 'ĥħ', 'i': 'ìíîïĩīĭįıỉị',
  'j': 'ĵ', 'k': 'ķ', 'l': 'ĺļľŀł', 'n': 'ñńņňŋ',
  'o': 'òóôõöøōŏőơọỏốồổỗộớờởỡợ', 'oe': 'œ', 'r': 'ŕŗř', 's': 'śŝşšș',
  'ss': 'ß', 't': 'ţťŧțþ', 'u': 'ùúûüũūŭůűųưụủứừửữự', 'w': 'ŵẁẃẅ',
  'y': 'ýÿŷỳỵỷỹ', 'z': 'źżž',
  'α': 'ά', 'ε': 'έ', 'η': 'ή', 'ι': 'ίϊΐ', 'ο': 'ό', 'σ': 'ς', 'υ': 'ύϋΰ', 'ω': 'ώ',
  'е': 'ё', 'и': 'й', 'г': 'ґ',
  'ا': 'أإآٱ', 'ي': 'ىئ', 'ه': 'ة', 'و': 'ؤ',
};
