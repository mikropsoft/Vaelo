import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

import '../theme/theme.dart';
import '../utils/typed_text.dart';

/// Grows the height of a control with one line of text. It has room to spare for
/// large text, but not for the largest.
extension TextRoom on BuildContext {
  double roomy(double height) =>
      height * math.max(1, MediaQuery.textScalerOf(this).scale(16) / 16 / 1.3);
}

/// Text that shrinks a little on narrow screens instead of losing its end or
/// breaking inside a word. Languages differ a lot in length, so every short
/// label in a tight place is one of these.
class FitText extends StatelessWidget {
  const FitText(
    this.text, {
    super.key,
    this.style,
    this.strutStyle,
    this.maxLines = 1,
    this.smallest = 8,
    this.textAlign = TextAlign.start,
    this.textScaler,
    this.search,
  }) : _wordsOnly = false;

  /// For titles people typed: only long words shrink them, long texts are cut.
  const FitText.words(
    this.text, {
    super.key,
    this.style,
    this.maxLines,
    this.smallest = 9,
    this.textAlign = TextAlign.start,
  }) : _wordsOnly = true,
       strutStyle = null,
       textScaler = null,
       search = null;

  final String text;
  final TextStyle? style;
  final StrutStyle? strutStyle;

  /// Null for as many lines as it takes. Then only long words shrink it.
  final int? maxLines;

  /// The font size below which the text is cut rather than made smaller.
  final double smallest;
  final TextAlign textAlign;
  final TextScaler? textScaler;

  /// Its words stand out where they are found.
  final TextSearch? search;
  final bool _wordsOnly;

  static List<TextSpan> _marked(BuildContext context, String text, TextSearch search) {
    final colors = context.colors;
    final style = TextStyle(
      color: colors.ink,
      fontWeight: FontWeight.w700,
      backgroundColor: colors.accent.withValues(alpha: 0.22),
    );
    final parts = <TextSpan>[];
    var at = 0;
    for (final (:start, :end) in search.marksIn(text)) {
      parts
        ..add(TextSpan(text: text.substring(at, start)))
        ..add(TextSpan(text: text.substring(start, end), style: style));
      at = end;
    }
    return parts..add(TextSpan(text: text.substring(at)));
  }

  @override
  Widget build(BuildContext context) {
    final style = DefaultTextStyle.of(context).style.merge(this.style);
    final scaler = textScaler ?? MediaQuery.textScalerOf(context);
    return _Fit(
      maxLines: _wordsOnly ? null : maxLines,
      leastScale: math.min(1, smallest / scaler.scale(style.fontSize ?? 14)),
      alignment: switch (textAlign) {
        TextAlign.center => Alignment.topCenter,
        TextAlign.end || TextAlign.right => AlignmentDirectional.topEnd,
        _ => AlignmentDirectional.topStart,
      }.resolve(Directionality.of(context)),
      child: Text.rich(
        TextSpan(
          text: search == null ? text : null,
          children: search == null ? null : _marked(context, text, search!),
        ),
        style: style,
        strutStyle: strutStyle,
        maxLines: maxLines,
        // Without a limit of lines an ellipsis would keep only the first one.
        overflow: maxLines == null ? TextOverflow.clip : TextOverflow.ellipsis,
        textAlign: textAlign,
        textWidthBasis: TextWidthBasis.longestLine,
        textScaler: scaler,
      ),
    );
  }
}

class _Fit extends SingleChildRenderObjectWidget {
  const _Fit({
    required this.maxLines,
    required this.leastScale,
    required this.alignment,
    required Text super.child,
  });

  final int? maxLines;
  final double leastScale;
  final Alignment alignment;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderFit(maxLines, leastScale, alignment);

  @override
  void updateRenderObject(BuildContext context, _RenderFit object) => object
    ..maxLines = maxLines
    ..leastScale = leastScale
    ..alignment = alignment;
}

final _eastAsian = RegExp('[\u3000-\u30ff\u3400-\u9fff\uac00-\ud7af\uff00-\uffef]');

/// The least width at which no word breaks in the middle. The engine takes
/// text without spaces for a single word when it fits on one line, but Chinese,
/// Japanese and Korean may break almost anywhere, so they are laid out narrowly.
double longestWord(TextPainter painter) {
  painter.layout(maxWidth: _eastAsian.hasMatch(painter.plainText) ? 1 : double.infinity);
  return painter.minIntrinsicWidth;
}

class _RenderFit extends RenderProxyBox {
  _RenderFit(this._maxLines, this._leastScale, this._alignment);

  int? _maxLines;
  set maxLines(int? value) {
    if (value == _maxLines) return;
    _maxLines = value;
    markNeedsLayout();
  }

  double _leastScale;
  set leastScale(double value) {
    if (value == _leastScale) return;
    _leastScale = value;
    markNeedsLayout();
  }

  Alignment _alignment;
  set alignment(Alignment value) {
    if (value == _alignment) return;
    _alignment = value;
    markNeedsLayout();
  }

  double _scale = 1;

  /// Measures the text without its limit of lines.
  final _measure = TextPainter(textDirection: TextDirection.ltr);

  RenderParagraph get _text => child! as RenderParagraph;

  @override
  void dispose() {
    _measure.dispose();
    super.dispose();
  }

  void _prepare() => _measure
    ..text = _text.text
    ..textDirection = _text.textDirection
    ..textScaler = _text.textScaler
    ..strutStyle = _text.strutStyle
    ..locale = _text.locale;

  double get _word => longestWord(_measure);

  /// The largest scale at which every word fits and no line is missing.
  double _scaleFor(double width) {
    if (!width.isFinite) return 1;
    _prepare();
    _measure.layout();
    final line = _measure.maxIntrinsicWidth;
    if (line <= width) return 1;
    final lines = _maxLines;
    if (lines == 1) return math.max(_leastScale, width / line);
    final word = _word;
    var scale = word <= width ? 1.0 : math.max(_leastScale, width / word);
    if (lines == null) return scale;
    while (scale > _leastScale) {
      _measure.layout(maxWidth: width / scale);
      if (_measure.computeLineMetrics().length <= lines) break;
      scale = math.max(_leastScale, scale - 0.04);
    }
    return scale;
  }

  static BoxConstraints _room(BoxConstraints constraints, double scale) =>
      // A hair more, so that rounding never breaks the line that just fits.
      BoxConstraints(maxWidth: constraints.maxWidth / scale + (scale < 1 ? 0.1 : 0));

  @override
  void performLayout() {
    _scale = _scaleFor(constraints.maxWidth);
    child!.layout(_room(constraints, _scale), parentUsesSize: true);
    size = constraints.constrain(child!.size * _scale);
  }

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    final scale = _scaleFor(constraints.maxWidth);
    return constraints.constrain(child!.getDryLayout(_room(constraints, scale)) * scale);
  }

  @override
  double computeMinIntrinsicWidth(double height) {
    _prepare();
    return _word * _leastScale;
  }

  @override
  double computeMinIntrinsicHeight(double width) =>
      getDryLayout(BoxConstraints(maxWidth: width)).height;

  @override
  double computeMaxIntrinsicHeight(double width) => computeMinIntrinsicHeight(width);

  Offset get _shift => _alignment.alongOffset(size - child!.size * _scale as Offset);

  @override
  double? computeDistanceToActualBaseline(TextBaseline baseline) {
    final distance = child!.getDistanceToActualBaseline(baseline);
    return distance == null ? null : distance * _scale + _shift.dy;
  }

  @override
  double? computeDryBaseline(BoxConstraints constraints, TextBaseline baseline) {
    final scale = _scaleFor(constraints.maxWidth);
    final distance = child!.getDryBaseline(_room(constraints, scale), baseline);
    return distance == null ? null : distance * scale;
  }

  Matrix4 get _transform {
    final shift = _shift;
    return Matrix4.translationValues(shift.dx, shift.dy, 0)
      ..scaleByDouble(_scale, _scale, 1, 1);
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (_scale == 1) {
      context.paintChild(child!, offset + _shift);
    } else {
      layer = context.pushTransform(
        needsCompositing,
        offset,
        _transform,
        super.paint,
        oldLayer: layer as TransformLayer?,
      );
    }
  }

  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) =>
      transform.multiply(_transform);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      result.addWithPaintTransform(
        transform: _transform,
        position: position,
        hitTest: (result, position) => super.hitTestChildren(result, position: position),
      );
}

/// A title and what belongs to it: side by side, or below each other where the
/// words are too long for one line.
class SplitRow extends StatelessWidget {
  const SplitRow({
    super.key,
    required this.start,
    this.end,
    this.minHeight = 0,
    this.lineGap = 4,
  });

  final Widget start;
  final Widget? end;
  final double minHeight;

  /// Room between the two when they stand below each other.
  final double lineGap;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(minHeight: minHeight),
    child: Align(
      alignment: AlignmentDirectional.centerStart,
      heightFactor: 1,
      child: OverflowBar(
        alignment: MainAxisAlignment.spaceBetween,
        spacing: 10,
        overflowSpacing: lineGap,
        children: [start, ?end],
      ),
    ),
  );
}

/// Words with an amount beside them, or below them on narrow screens with large
/// text. All rows of a list change together, so that the amounts stay aligned.
class AmountRow extends StatelessWidget {
  const AmountRow({super.key, required this.child, required this.amount});

  final Widget child;
  final Widget? amount;

  static bool isBelow(BuildContext context) =>
      MediaQuery.sizeOf(context).width < MediaQuery.textScalerOf(context).scale(290);

  @override
  Widget build(BuildContext context) {
    final amount = this.amount;
    if (amount == null) return child;
    if (isBelow(context)) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [child, const SizedBox(height: 2), amount],
      );
    }
    return Row(
      children: [
        Expanded(child: child),
        const SizedBox(width: 12),
        amount,
      ],
    );
  }
}

/// A round chart with words beside it, or below it where they would have too
/// little room.
class FigureRow extends StatelessWidget {
  const FigureRow({super.key, required this.size, required this.figure, required this.child});

  /// The width of [figure].
  final double size;
  final Widget figure;
  final Widget child;

  static const _gap = 20.0;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final room = MediaQuery.textScalerOf(context).scale(122);
      if (box.maxWidth - size - _gap < room) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(child: figure),
            const SizedBox(height: 16),
            child,
          ],
        );
      }
      return Row(
        children: [
          figure,
          const SizedBox(width: _gap),
          Expanded(child: child),
        ],
      );
    },
  );
}
