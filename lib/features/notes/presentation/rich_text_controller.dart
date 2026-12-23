import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../../core/domain/hue.dart';
import '../../../core/theme/theme.dart';
import '../domain/rich_document.dart';

const _bullet = '• ';

/// A text controller that remembers formatting while the user types.
class RichTextController extends TextEditingController {
  RichTextController(this.document) : super(text: document.text);

  final RichDocument document;

  /// Marks switched on for the next typed characters, or null to follow the
  /// character before the caret.
  int? _typing;

  @override
  set value(TextEditingValue next) {
    if (next.text != document.text) {
      document.replaceText(
        next.text,
        insertMask: _typing ?? _maskBefore(selection.start),
        caret: next.selection.end,
      );
    } else if (next.selection != selection) {
      _typing = null;
    }
    super.value = next;
  }

  int _maskBefore(int offset) {
    if (offset <= 0 || offset > document.masks.length) return 0;
    if (document.text[offset - 1] == '\n') return 0;
    return document.masks[offset - 1];
  }

  bool isActive(TextMark mark) {
    final range = selection;
    if (!range.isValid) return false;
    if (range.isCollapsed) {
      return RichDocument.maskHas(_typing ?? _maskBefore(range.start), mark);
    }
    return document.isMarked(range.start, range.end, mark);
  }

  void toggle(TextMark mark) {
    final range = selection.isValid ? selection : TextSelection.collapsed(offset: text.length);
    if (mark == TextMark.heading || mark == TextMark.quote) {
      final lines = document.linesAround(range.start, range.end);
      final on = lines.start == lines.end
          ? !isActive(mark)
          : !document.isMarked(lines.start, lines.end, mark);
      final other = mark == TextMark.heading ? TextMark.quote : TextMark.heading;
      document.setMark(lines.start, lines.end, other, on: false);
      document.setMark(lines.start, lines.end, mark, on: on);
      _typing = on ? 1 << mark.index : 0;
    } else if (range.isCollapsed) {
      _typing = (_typing ?? _maskBefore(range.start)) ^ (1 << mark.index);
    } else {
      document.setMark(
        range.start,
        range.end,
        mark,
        on: !document.isMarked(range.start, range.end, mark),
      );
    }
    notifyListeners();
  }

  bool get inBulletLine {
    if (!selection.isValid) return false;
    final line = document.linesAround(selection.start, selection.start);
    return text.startsWith(_bullet, line.start);
  }

  /// Adds or removes the bullet of every selected line.
  void toggleBullets() {
    final range = selection.isValid ? selection : TextSelection.collapsed(offset: text.length);
    final block = document.linesAround(range.start, range.end);
    final lines = text.substring(block.start, block.end).split('\n');
    final remove = lines.every((l) => l.startsWith(_bullet));
    var next = text;
    var offset = block.start;
    var caret = range.end;
    for (final line in lines) {
      if (remove) {
        next = next.replaceRange(offset, offset + _bullet.length, '');
        value = TextEditingValue(
          text: next,
          selection: TextSelection.collapsed(offset: offset),
        );
        caret -= _bullet.length;
        offset += line.length - _bullet.length + 1;
      } else {
        final has = line.startsWith(_bullet);
        if (!has) {
          next = next.replaceRange(offset, offset, _bullet);
          value = TextEditingValue(
            text: next,
            selection: TextSelection.collapsed(offset: offset + _bullet.length),
          );
          caret += _bullet.length;
        }
        offset += line.length + (has ? 0 : _bullet.length) + 1;
      }
    }
    selection = TextSelection.collapsed(offset: caret.clamp(0, text.length));
  }

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    // Keyboards that build characters in steps underline what is still open.
    final open = withComposing && value.isComposingRangeValid
        ? value.composing
        : TextRange.empty;
    return TextSpan(
      style: style,
      children: [
        for (final run in document.runs)
          for (final part in _splitAt(run.start, run.end, open))
            TextSpan(
              text: document.text.substring(part.start, part.end),
              style: _partStyle(
                markStyle(context, run.mask),
                composing: part.start >= open.start && part.end <= open.end,
              ),
            ),
      ],
    );
  }

  static List<TextRange> _splitAt(int start, int end, TextRange open) {
    final cuts = [
      start,
      for (final cut in [open.start, open.end])
        if (cut > start && cut < end) cut,
      end,
    ];
    return [for (var i = 1; i < cuts.length; i++) TextRange(start: cuts[i - 1], end: cuts[i])];
  }

  static TextStyle? _partStyle(TextStyle? style, {required bool composing}) => !composing
      ? style
      : (style ?? const TextStyle()).copyWith(
          decoration: TextDecoration.combine([?style?.decoration, TextDecoration.underline]),
        );
}

TextStyle? markStyle(BuildContext context, int mask) {
  if (mask == 0) return null;
  final colors = context.colors;
  bool has(TextMark mark) => RichDocument.maskHas(mask, mark);
  final lines = [
    if (has(TextMark.underline)) TextDecoration.underline,
    if (has(TextMark.strike)) TextDecoration.lineThrough,
  ];
  final heading = has(TextMark.heading);
  return TextStyle(
    fontFamily: heading ? 'InterDisplay' : null,
    fontSize: heading ? 22 : null,
    letterSpacing: heading ? context.text.tracking(-0.5) : null,
    fontWeight: has(TextMark.bold) || heading ? FontWeight.w600 : null,
    fontStyle: has(TextMark.italic) || has(TextMark.quote) ? FontStyle.italic : null,
    color: has(TextMark.quote) ? colors.accent : null,
    backgroundColor: has(TextMark.highlight)
        ? colors.hue(Hue.gold).withValues(alpha: 0.34)
        : null,
    decoration: lines.isEmpty ? null : TextDecoration.combine(lines),
  );
}

/// Continues a bullet list on Enter and ends it on an empty bullet.
class BulletFormatter extends TextInputFormatter {
  const BulletFormatter();

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final caret = newValue.selection.end;
    final typedNewline =
        newValue.text.length == oldValue.text.length + 1 &&
        newValue.selection.isCollapsed &&
        caret > 0 &&
        newValue.text[caret - 1] == '\n';
    if (!typedNewline) return newValue;
    final lineStart = caret < 2 ? 0 : newValue.text.lastIndexOf('\n', caret - 2) + 1;
    final line = newValue.text.substring(lineStart, caret - 1);
    if (!line.startsWith(_bullet)) return newValue;
    if (line == _bullet) {
      return TextEditingValue(
        text: newValue.text.replaceRange(lineStart, caret, ''),
        selection: TextSelection.collapsed(offset: lineStart),
      );
    }
    return TextEditingValue(
      text: newValue.text.replaceRange(caret, caret, _bullet),
      selection: TextSelection.collapsed(offset: caret + _bullet.length),
    );
  }
}
