import 'package:collection/collection.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../../core/domain/hue.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/clock.dart';
import '../domain/note_links.dart';
import '../domain/rich_document.dart';

const _bullet = '• ';

/// The document at one moment.
class _Step {
  _Step(RichDocument document, this.selection)
    : text = document.text,
      masks = Uint8List.fromList(document.masks);

  final String text;
  final Uint8List masks;
  final TextSelection selection;

  bool isSameAs(RichDocument document) =>
      text == document.text && const ListEquality<int>().equals(masks, document.masks);
}

/// A text controller that remembers formatting while the user types, and what
/// was there before.
class RichTextController extends TextEditingController {
  RichTextController(this.document, {this._clock = DateTime.now}) : super(text: document.text);

  /// How far back it goes.
  static const _maxSteps = 100;

  /// Typing without a longer pause is undone in one go.
  static const _pause = Duration(seconds: 1);

  final RichDocument document;
  final Clock _clock;
  final _past = <_Step>[];
  final _future = <_Step>[];

  /// Whether the last edit was typing, and when it was.
  ({bool longer, DateTime at})? _lastTyped;
  bool _inOneStep = false;

  bool get canUndo => _past.isNotEmpty;
  bool get canRedo => _future.isNotEmpty;

  /// Marks switched on for the next typed characters, or null to follow the
  /// character before the caret.
  int? _typing;

  void undo() => _travel(_past, _future);
  void redo() => _travel(_future, _past);

  void _travel(List<_Step> from, List<_Step> to) {
    if (from.isEmpty) return;
    to.add(_Step(document, selection));
    final step = from.removeLast();
    document.restore(step.text, step.masks);
    _typing = null;
    _lastTyped = null;
    super.value = TextEditingValue(
      text: step.text,
      selection: step.selection.isValid
          ? step.selection
          : TextSelection.collapsed(offset: step.text.length),
    );
    // Nothing else tells about formatting that has changed on its own.
    notifyListeners();
  }

  /// Goes on with [other] in place of what is here now.
  void show(RichDocument other) => _asOneStep(() {
    document.restore(other.text, other.masks);
    _typing = null;
    super.value = TextEditingValue(
      text: other.text,
      selection: TextSelection.collapsed(offset: other.text.length),
    );
    notifyListeners();
  });

  /// Makes everything that [change] does one step.
  void _asOneStep(VoidCallback change) {
    final before = _Step(document, selection);
    _inOneStep = true;
    change();
    _inOneStep = false;
    _lastTyped = null;
    if (!before.isSameAs(document)) _keep(before);
  }

  void _keep(_Step step) {
    _future.clear();
    _past.add(step);
    if (_past.length > _maxSteps) _past.removeAt(0);
  }

  void _keepBeforeTyping(TextEditingValue next) {
    if (_inOneStep) return;
    final now = _clock();
    final longer = next.text.length > document.text.length;
    final last = _lastTyped;
    // Pasting and cutting change more than a word at once.
    final small = (next.text.length - document.text.length).abs() <= 24;
    final goesOn =
        small &&
        last != null &&
        last.longer == longer &&
        now.difference(last.at).abs() < _pause;
    if (!goesOn) _keep(_Step(document, selection));
    _lastTyped = small ? (longer: longer, at: now) : null;
  }

  @override
  set value(TextEditingValue next) {
    if (next.text != document.text) {
      _keepBeforeTyping(next);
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

  void toggle(TextMark mark) => _asOneStep(() => _toggle(mark));

  void _toggle(TextMark mark) {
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
  void toggleBullets() => _asOneStep(_toggleBullets);

  void _toggleBullets() {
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
    final links = _links;
    final cuts = [
      open.start,
      open.end,
      for (final link in links) ...[link.start, link.end],
    ];
    final linkColor = context.colors.accent;
    return TextSpan(
      style: style,
      children: [
        for (final run in document.runs)
          for (final part in _splitAt(run.start, run.end, cuts))
            TextSpan(
              text: document.text.substring(part.start, part.end),
              style: _partStyle(
                links.any((link) => part.start >= link.start && part.end <= link.end)
                    ? (markStyle(context, run.mask) ?? const TextStyle()).copyWith(
                        color: linkColor,
                      )
                    : markStyle(context, run.mask),
                composing: part.start >= open.start && part.end <= open.end,
              ),
            ),
      ],
    );
  }

  /// Looking for them takes longer than drawing, and is needed only once for
  /// each text.
  List<TextLink> get _links {
    if (!identical(_linkedText, document.text)) {
      _linkedText = document.text;
      _foundLinks = linksIn(document.text);
    }
    return _foundLinks;
  }

  String? _linkedText;
  List<TextLink> _foundLinks = const [];

  static List<TextRange> _splitAt(int start, int end, List<int> places) {
    final cuts = [
      start,
      ...{
        for (final cut in places)
          if (cut > start && cut < end) cut,
      }.toList()..sort(),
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
