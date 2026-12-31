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
/// that repeats or has three digits after it only groups thousands, unless
/// nothing but zeros is in front, other marks do the grouping, or it is the
/// [decimalMark] of the user's language.
double? parseDecimal(String raw, {String? decimalMark}) {
  final text = asciiDigits(raw).replaceAll(RegExp('[^0-9.,]'), '');
  final mark = text.lastIndexOf(RegExp('[.,]'));
  if (mark < 0) return double.tryParse(text);
  final grouped = text.substring(0, mark);
  final whole = grouped.replaceAll(RegExp('[.,]'), '');
  final rest = text.substring(mark + 1);
  final decimal =
      !grouped.contains(text[mark]) &&
      (rest.length != 3 ||
          whole.length < grouped.length ||
          !whole.contains(RegExp('[1-9]')) ||
          text[mark] == decimalMark);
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

/// The folded texts of each item, kept as long as the item lives. A search
/// folds them only once that way, not again with every letter.
final _keys = Expando<String>();

/// What a search field asks for. Every word must be somewhere.
class TextSearch {
  TextSearch(String query)
    : _words = searchKey(query).split(_gap).where((word) => word.isNotEmpty).toSet();

  static final _gap = RegExp(r'\s+');

  final Set<String> _words;

  bool get isEmpty => _words.isEmpty;

  bool matches(String text) => _isIn(searchKey(text), '');

  /// Whether the words are in the [texts] of [item], which never change. [more]
  /// belongs to it as well but may change, such as the name of its category.
  bool finds(Object item, Iterable<String> Function() texts, {String more = ''}) =>
      isEmpty ||
      _isIn(_keys[item] ??= searchKey(texts().join('\n')), more.isEmpty ? '' : searchKey(more));

  bool _isIn(String key, String more) =>
      _words.every((word) => key.contains(word) || more.contains(word));

  /// Where the words are in [text], from first to last and without overlaps.
  List<({int start, int end})> marksIn(String text) {
    if (isEmpty || text.isEmpty) return const [];
    // Folding may change how long a text is, so every part remembers its place.
    final key = StringBuffer();
    final places = <int>[];
    var at = 0;
    for (final rune in text.runes) {
      final folded = searchKey(String.fromCharCode(rune));
      key.write(folded);
      places.addAll(List.filled(folded.length, at));
      at += rune > 0xFFFF ? 2 : 1;
    }
    places.add(at);
    final whole = '$key';
    final found = <({int start, int end})>[];
    for (final word in _words) {
      for (final match in word.allMatches(whole)) {
        var end = match.end;
        // Accents of their own belong to the letter before them.
        while (end < places.length - 1 && places[end] == places[match.end - 1]) {
          end++;
        }
        found.add((start: places[match.start], end: places[end]));
      }
    }
    found.sort((a, b) => a.start.compareTo(b.start));
    final marks = <({int start, int end})>[];
    for (final mark in found) {
      if (marks.isNotEmpty && mark.start <= marks.last.end) {
        final last = marks.removeLast();
        marks.add((start: last.start, end: mark.end > last.end ? mark.end : last.end));
      } else {
        marks.add(mark);
      }
    }
    return marks;
  }

  /// The part of [text] around the first word found in it, on one line. Null if
  /// there is none.
  String? excerpt(String text) {
    final line = text.replaceAll(_gap, ' ').trim();
    final marks = marksIn(line);
    if (marks.isEmpty) return null;
    final first = marks.first.start;
    var from = 0;
    if (first > 30) {
      final space = line.indexOf(' ', first - 30);
      from = space < 0 || space >= first ? first : space + 1;
    }
    final to = line.length > from + 120 ? line.lastIndexOf(' ', from + 120) : line.length;
    final end = to <= marks.first.end ? line.length : to;
    return '${from > 0 ? '…' : ''}${line.substring(from, end)}${end < line.length ? '…' : ''}';
  }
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
  'α': 'ά',
  'ε': 'έ',
  'η': 'ή',
  'ι': 'ίϊΐ',
  'ο': 'ό',
  'σ': 'ς',
  'υ': 'ύϋΰ',
  'ω': 'ώ',
  'е': 'ё', 'и': 'й', 'г': 'ґ',
  'ا': 'أإآٱ', 'ي': 'ىئ', 'ه': 'ة', 'و': 'ؤ',
};
