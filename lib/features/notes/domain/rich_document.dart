import 'dart:convert';

import 'note.dart';

enum TextMark { bold, italic, underline, strike, highlight, heading, quote }

/// Text with formatting, kept as one bit mask per UTF-16 unit.
///
/// That makes edits trivial to get right; runs of equal masks are only built
/// for storage and painting.
class RichDocument {
  RichDocument({this.text = '', List<int>? masks})
    : masks = masks ?? List.filled(text.length, 0, growable: true) {
    assert(this.masks.length == text.length);
  }

  /// Reads a stored body. Anything that is not a document becomes plain text.
  factory RichDocument.decode(String raw) {
    if (raw.isEmpty) return RichDocument();
    try {
      final json = jsonDecode(raw);
      if (json is! Map<String, dynamic> || json['text'] is! String) {
        return RichDocument(text: raw);
      }
      final document = RichDocument(text: json['text'] as String);
      for (final span in json['spans'] as List<dynamic>? ?? const []) {
        final [start as int, end as int, marks as String] = span as List<dynamic>;
        final mask = marks
            .split(' ')
            .expand((name) => TextMark.values.where((m) => m.name == name))
            .fold(0, (bits, mark) => bits | 1 << mark.index);
        for (
          var i = start.clamp(0, document.text.length);
          i < end && i < document.text.length;
          i++
        ) {
          document.masks[i] = mask;
        }
      }
      return document;
    } on Object {
      return RichDocument(text: raw);
    }
  }

  String text;
  final List<int> masks;

  /// How often the text or its marks have changed.
  int get changes => _changes;
  int _changes = 0;

  String encode() => jsonEncode({
    'text': text,
    'spans': [
      for (final run in runs)
        if (run.mask != 0) [run.start, run.end, marksOf(run.mask).map((m) => m.name).join(' ')],
    ],
  });

  static Iterable<TextMark> marksOf(int mask) =>
      TextMark.values.where((m) => mask & (1 << m.index) != 0);

  static bool maskHas(int mask, TextMark mark) => mask & (1 << mark.index) != 0;

  /// Stretches of equal formatting. A character of two units, such as an
  /// emoji, is never split, because half of one cannot be drawn.
  Iterable<({int start, int end, int mask})> get runs sync* {
    var start = 0;
    for (var i = 1; i <= masks.length; i++) {
      if (i == masks.length || masks[i] != masks[start] && !_isSecondHalf(i)) {
        yield (start: start, end: i, mask: masks[start]);
        start = i;
      }
    }
  }

  bool _isSecondHalf(int offset) => text.codeUnitAt(offset) & 0xFC00 == 0xDC00;

  /// Adopts [next] after an edit. Kept characters keep their formatting and
  /// new ones get [insertMask]. [caret] is the end of the selection in [next];
  /// it settles where a repeated character was typed.
  void replaceText(String next, {required int insertMask, int? caret}) {
    if (next == text) return;
    _changes++;
    final shorter = text.length < next.length ? text.length : next.length;
    var suffix = 0;
    final maxSuffix = caret == null || caret < 0 ? shorter : next.length - caret;
    while (suffix < shorter &&
        suffix < maxSuffix &&
        text.codeUnitAt(text.length - 1 - suffix) ==
            next.codeUnitAt(next.length - 1 - suffix)) {
      suffix++;
    }
    var prefix = 0;
    while (prefix < shorter - suffix && text.codeUnitAt(prefix) == next.codeUnitAt(prefix)) {
      prefix++;
    }
    masks.replaceRange(
      prefix,
      text.length - suffix,
      List.filled(next.length - prefix - suffix, insertMask),
    );
    text = next;
  }

  /// Goes back to an earlier state.
  void restore(String text, List<int> masks) {
    assert(text.length == masks.length);
    _changes++;
    this.text = text;
    this.masks.replaceRange(0, this.masks.length, masks);
  }

  /// Whether every character of the range carries [mark].
  bool isMarked(int start, int end, TextMark mark) {
    if (start >= end) return false;
    for (var i = start; i < end; i++) {
      if (!maskHas(masks[i], mark)) return false;
    }
    return true;
  }

  void setMark(int start, int end, TextMark mark, {required bool on}) {
    final bit = 1 << mark.index;
    var changed = false;
    for (var i = start; i < end; i++) {
      final next = on ? masks[i] | bit : masks[i] & ~bit;
      changed = changed || next != masks[i];
      masks[i] = next;
    }
    if (changed) _changes++;
  }

  /// Grows a range to whole lines, for headings, quotes and lists.
  ({int start, int end}) linesAround(int start, int end) {
    final from = start == 0 ? 0 : text.lastIndexOf('\n', start - 1) + 1;
    final to = text.indexOf('\n', end);
    return (start: from, end: to < 0 ? text.length : to);
  }
}

const _bullet = '• ';

/// The lines of [document] as items of a list. What is struck through is done.
List<NoteCheckDraft> checksOf(RichDocument document) {
  final checks = <NoteCheckDraft>[];
  var start = 0;
  for (final line in document.text.split('\n')) {
    final bullet = line.startsWith(_bullet) ? _bullet.length : 0;
    final content = line.substring(bullet).trim();
    final end = start + line.length;
    if (content.isNotEmpty) {
      checks.add(
        NoteCheckDraft(
          content: content,
          done: document.isMarked(start + bullet, end, TextMark.strike),
        ),
      );
    }
    start = end + 1;
  }
  return checks;
}

/// The way back from [checksOf].
RichDocument documentOf(List<NoteCheckDraft> checks) {
  final document = RichDocument(
    text: [
      for (final check in checks)
        if (check.content.trim() case final content when content.isNotEmpty) '$_bullet$content',
    ].join('\n'),
  );
  var start = 0;
  for (final check in checks) {
    final length = check.content.trim().length;
    if (length == 0) continue;
    final from = start + _bullet.length;
    if (check.done) document.setMark(from, from + length, TextMark.strike, on: true);
    start = from + length + 1;
  }
  return document;
}
