import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../domain/hue.dart';
import '../l10n/l10n.dart';
import '../theme/theme.dart';
import 'fit_text.dart';

class ChartPoint {
  const ChartPoint(this.label, this.value, {this.detail});

  /// Axis label; an empty one is skipped.
  final String label;
  final double value;

  /// What the tooltip calls this point, when longer than [label].
  final String? detail;
}

class ChartGoal {
  const ChartGoal(this.value, this.label);
  final double value;
  final String label;
}

double _niceCeiling(double max) {
  if (max <= 0) return 1;
  final magnitude = math.pow(10, (math.log(max) / math.ln10).floor()).toDouble();
  for (final step in [1, 1.5, 2, 3, 4, 5, 6, 8, 10]) {
    if (max <= step * magnitude) return step * magnitude;
  }
  return 10 * magnitude;
}

/// Shared frame of the bar and line charts: axis, touch and tooltip.
class _PlotFrame extends StatefulWidget {
  const _PlotFrame({
    required this.points,
    required this.height,
    required this.format,
    required this.axisFormat,
    required this.semanticLabel,
    required this.maxValue,
    required this.painter,
    required this.centered,
    this.goal,
  });

  final List<ChartPoint> points;
  final double height;
  final String Function(double) format;
  final String Function(double) axisFormat;
  final String semanticLabel;
  final double maxValue;
  final CustomPainter Function(double t, int? selected, double axisWidth) painter;

  /// Whether points sit in the middle of their slot, as bars do.
  final bool centered;
  final ChartGoal? goal;

  @override
  State<_PlotFrame> createState() => _PlotFrameState();
}

class _PlotFrameState extends State<_PlotFrame> {
  int? _selected;

  static const _axisHeight = 24.0;

  /// Charts start at the reading side, so time runs the way the text does.
  bool get _mirrored => Directionality.of(context) == TextDirection.rtl;

  double _axisWidth(BuildContext context) {
    final painter = TextPainter(
      text: TextSpan(text: widget.axisFormat(widget.maxValue), style: context.text.micro),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    )..layout();
    final width = painter.width + 10;
    painter.dispose();
    return width;
  }

  double _xOf(int index, double plotWidth, double axis) {
    final count = widget.points.length;
    if (widget.centered) return axis + plotWidth * (index + 0.5) / count;
    return axis + (count == 1 ? plotWidth / 2 : plotWidth * index / (count - 1));
  }

  void _select(Offset position, double plotWidth, double axis) {
    if (widget.points.isEmpty) return;
    final x = _mirrored ? plotWidth + axis - position.dx : position.dx;
    var best = 0;
    for (var i = 1; i < widget.points.length; i++) {
      if ((_xOf(i, plotWidth, axis) - x).abs() < (_xOf(best, plotWidth, axis) - x).abs()) {
        best = i;
      }
    }
    if (best != _selected) setState(() => _selected = best);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final axis = _axisWidth(context);
    final selected = (_selected ?? -1) < widget.points.length ? _selected : null;
    return Semantics(
      label: widget.semanticLabel,
      value: [
        for (final p in widget.points)
          if (p.value != 0) '${p.detail ?? p.label}: ${widget.format(p.value)}',
      ].join(context.fmt.comma),
      child: ExcludeSemantics(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final plotWidth = width - axis;
            final plotHeight = widget.height - _axisHeight;
            final labelled = widget.points.where((p) => p.label.isNotEmpty).length;
            // The points of a line reach the edges, where labels have less room.
            final slot = labelled == 0
                ? 40.0
                : plotWidth / labelled * (widget.centered || labelled == 1 ? 1 : 0.76);
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapDown: (d) => _select(d.localPosition, plotWidth, axis),
              onHorizontalDragUpdate: (d) => _select(d.localPosition, plotWidth, axis),
              onHorizontalDragEnd: (_) => setState(() => _selected = null),
              child: SizedBox(
                height: widget.height,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    for (final share in const [0.0, 0.5, 1.0])
                      PositionedDirectional(
                        start: 0,
                        top: plotHeight * (1 - share) - 7,
                        child: Text(
                          widget.axisFormat(widget.maxValue * share),
                          style: context.text.micro.copyWith(fontWeight: FontWeight.w500),
                        ),
                      ),
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 0,
                      height: plotHeight,
                      child: TweenAnimationBuilder<double>(
                        key: ValueKey(widget.points.length),
                        tween: Tween(begin: 0, end: 1),
                        duration: context.stillMotion ? Duration.zero : Motion.reveal,
                        curve: Motion.ease,
                        builder: (context, t, _) => Transform.flip(
                          flipX: _mirrored,
                          child: CustomPaint(
                            painter: widget.painter(t, selected, axis),
                            size: Size.infinite,
                          ),
                        ),
                      ),
                    ),
                    if (widget.goal case final goal? when goal.value <= widget.maxValue)
                      PositionedDirectional(
                        end: 0,
                        bottom: _axisHeight + plotHeight * goal.value / widget.maxValue + 2,
                        child: Text(
                          goal.label,
                          style: context.text.micro.copyWith(color: colors.inkSoft),
                        ),
                      ),
                    for (final (index, point) in widget.points.indexed)
                      if (point.label.isNotEmpty)
                        PositionedDirectional(
                          start: (_xOf(index, plotWidth, axis) - slot / 2)
                              .clamp(axis - 6, math.max(axis - 6, width - slot + 4))
                              .toDouble(),
                          width: slot,
                          top: plotHeight + 7,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 1.5),
                            child: FitText(
                              point.label,
                              smallest: 7,
                              textAlign: widget.centered || widget.points.length == 1
                                  ? TextAlign.center
                                  : index == 0
                                  ? TextAlign.start
                                  : index == widget.points.length - 1
                                  ? TextAlign.end
                                  : TextAlign.center,
                              style: context.text.micro.copyWith(
                                fontWeight: index == selected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: index == selected ? colors.ink : colors.inkFaint,
                              ),
                            ),
                          ),
                        ),
                    if (selected != null)
                      _tooltip(context, selected, _xOf(selected, plotWidth, axis), width),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _tooltip(BuildContext context, int index, double x, double width) {
    final colors = context.colors;
    final point = widget.points[index];
    return Positioned(
      left: 0,
      right: 0,
      top: -14,
      child: IgnorePointer(
        child: Align(
          alignment: AlignmentDirectional((x / width * 2 - 1).clamp(-1, 1).toDouble(), 0),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.sheet.withValues(alpha: 0.98),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colors.hairline),
              boxShadow: [
                BoxShadow(color: colors.shadow, blurRadius: 14, offset: const Offset(0, 5)),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: widget.format(point.value),
                      style: context.text.label.copyWith(fontWeight: FontWeight.w600),
                    ),
                    TextSpan(
                      text: '  ${point.detail ?? point.label}',
                      style: context.text.caption,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class BarChart extends StatelessWidget {
  const BarChart({
    super.key,
    required this.points,
    required this.format,
    required this.semanticLabel,
    this.axisFormat,
    this.color,
    this.goal,
    this.height = 170,
    this.maxValue,
  });

  final List<ChartPoint> points;
  final String Function(double) format;
  final String Function(double)? axisFormat;
  final String semanticLabel;
  final Color? color;
  final ChartGoal? goal;
  final double height;

  /// Fixes the top of the scale, for example at 100 %.
  final double? maxValue;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final highest = points.fold(goal?.value ?? 0.0, (m, p) => math.max(m, p.value));
    final top = maxValue ?? _niceCeiling(highest);
    return _PlotFrame(
      points: points,
      goal: goal,
      height: height,
      format: format,
      axisFormat: axisFormat ?? format,
      semanticLabel: semanticLabel,
      maxValue: top,
      centered: true,
      painter: (t, selected, axis) => _BarPainter(
        points: points,
        top: top,
        t: t,
        selected: selected,
        axis: axis,
        color: color ?? colors.hue(Hue.dawn),
        grid: colors.hairline,
        goal: goal,
        goalInk: colors.inkSoft,
      ),
    );
  }
}

void _paintGrid(Canvas canvas, Size size, double axis, Color color) {
  final paint = Paint()
    ..color = color
    ..strokeWidth = 1;
  for (final share in const [0.0, 0.5, 1.0]) {
    final y = size.height * (1 - share);
    canvas.drawLine(Offset(axis, y), Offset(size.width, y), paint);
  }
}

class _BarPainter extends CustomPainter {
  const _BarPainter({
    required this.points,
    required this.top,
    required this.t,
    required this.selected,
    required this.axis,
    required this.color,
    required this.grid,
    required this.goal,
    required this.goalInk,
  });

  final List<ChartPoint> points;
  final double top;
  final double t;
  final int? selected;
  final double axis;
  final Color color;
  final Color grid;
  final ChartGoal? goal;
  final Color goalInk;

  @override
  void paint(Canvas canvas, Size size) {
    _paintGrid(canvas, size, axis, grid);
    if (points.isEmpty) return;
    final slot = (size.width - axis) / points.length;
    final width = math.min(22.0, math.max(3.0, slot - math.max(2, slot * 0.38)));
    for (final (index, point) in points.indexed) {
      if (point.value <= 0) continue;
      final height = math.max(2.0, size.height * (point.value / top).clamp(0, 1) * t);
      final left = axis + slot * (index + 0.5) - width / 2;
      final radius = Radius.circular(math.min(5, width / 2));
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(left, size.height - height, width, height),
          topLeft: radius,
          topRight: radius,
        ),
        Paint()
          ..color = selected == null || selected == index
              ? color
              : color.withValues(alpha: 0.38),
      );
    }
    if (goal case final goal? when goal.value <= top) {
      final y = size.height * (1 - goal.value / top);
      final dash = Paint()
        ..color = goalInk
        ..strokeWidth = 1.5;
      for (var x = axis; x < size.width; x += 10) {
        canvas.drawLine(Offset(x, y), Offset(math.min(x + 6, size.width), y), dash);
      }
    }
  }

  @override
  bool shouldRepaint(_BarPainter old) =>
      old.t != t ||
      old.selected != selected ||
      old.points != points ||
      old.color != color ||
      old.grid != grid ||
      old.axis != axis ||
      old.goal?.value != goal?.value ||
      old.top != top;
}

class LineChart extends StatelessWidget {
  const LineChart({
    super.key,
    required this.points,
    required this.format,
    required this.semanticLabel,
    this.axisFormat,
    this.color,
    this.height = 170,
    this.maxValue,
  });

  final List<ChartPoint> points;
  final String Function(double) format;
  final String Function(double)? axisFormat;
  final String semanticLabel;
  final Color? color;
  final double height;
  final double? maxValue;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final top = maxValue ?? _niceCeiling(points.fold(0.0, (m, p) => math.max(m, p.value)));
    return _PlotFrame(
      points: points,
      height: height,
      format: format,
      axisFormat: axisFormat ?? format,
      semanticLabel: semanticLabel,
      maxValue: top,
      centered: false,
      painter: (t, selected, axis) => _LinePainter(
        points: points,
        top: top,
        t: t,
        selected: selected,
        axis: axis,
        color: color ?? colors.hue(Hue.dawn),
        grid: colors.hairline,
        ring: colors.base,
      ),
    );
  }
}

class _LinePainter extends CustomPainter {
  const _LinePainter({
    required this.points,
    required this.top,
    required this.t,
    required this.selected,
    required this.axis,
    required this.color,
    required this.grid,
    required this.ring,
  });

  final List<ChartPoint> points;
  final double top;
  final double t;
  final int? selected;
  final double axis;
  final Color color;
  final Color grid;
  final Color ring;

  @override
  void paint(Canvas canvas, Size size) {
    _paintGrid(canvas, size, axis, grid);
    if (points.isEmpty) return;
    final width = size.width - axis;
    Offset at(int i) => Offset(
      axis + (points.length == 1 ? width / 2 : width * i / (points.length - 1)),
      size.height * (1 - (points[i].value / top).clamp(0, 1) * t),
    );

    final line = Path()..moveTo(at(0).dx, at(0).dy);
    for (var i = 1; i < points.length; i++) {
      line.lineTo(at(i).dx, at(i).dy);
    }
    final area = Path.from(line)
      ..lineTo(at(points.length - 1).dx, size.height)
      ..lineTo(at(0).dx, size.height)
      ..close();
    canvas.drawPath(area, Paint()..color = color.withValues(alpha: 0.12 * t));
    canvas.drawPath(
      line,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    final marked = selected ?? points.length - 1;
    if (selected != null) {
      canvas.drawLine(
        Offset(at(marked).dx, 0),
        Offset(at(marked).dx, size.height),
        Paint()
          ..color = color.withValues(alpha: 0.5)
          ..strokeWidth = 1,
      );
    }
    canvas.drawCircle(at(marked), 6.5, Paint()..color = ring);
    canvas.drawCircle(at(marked), 4.5, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_LinePainter old) =>
      old.t != t ||
      old.selected != selected ||
      old.points != points ||
      old.color != color ||
      old.grid != grid ||
      old.axis != axis ||
      old.top != top;
}

class DonutSlice {
  const DonutSlice(this.value, this.color);
  final double value;
  final Color color;
}

/// Shares of a whole. The legend with names and values belongs beside it.
class DonutChart extends StatelessWidget {
  const DonutChart({
    super.key,
    required this.slices,
    required this.semanticLabel,
    this.size = 148,
    this.child,
  });

  final List<DonutSlice> slices;
  final String semanticLabel;
  final double size;
  final Widget? child;

  @override
  Widget build(BuildContext context) => Semantics(
    label: semanticLabel,
    child: TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: context.stillMotion ? Duration.zero : Motion.reveal,
      curve: Motion.ease,
      builder: (context, t, child) =>
          CustomPaint(painter: _DonutPainter(slices, t, context.colors.hairline), child: child),
      child: SizedBox.square(
        dimension: size,
        child: Center(
          child: Padding(padding: EdgeInsets.all(size * 0.17), child: child),
        ),
      ),
    ),
  );
}

class _DonutPainter extends CustomPainter {
  const _DonutPainter(this.slices, this.t, this.track);

  final List<DonutSlice> slices;
  final double t;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.width * 0.12;
    final rect = (Offset.zero & size).deflate(stroke / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    final total = slices.fold(0.0, (sum, s) => sum + s.value);
    if (total <= 0) {
      canvas.drawArc(rect, 0, math.pi * 2, false, paint..color = track);
      return;
    }
    final gap = slices.length < 2 ? 0.0 : 2.4 / (rect.width / 2);
    var start = -math.pi / 2;
    for (final slice in slices) {
      final sweep = math.pi * 2 * slice.value / total * t;
      if (sweep > gap) {
        canvas.drawArc(rect, start + gap / 2, sweep - gap, false, paint..color = slice.color);
      }
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(_DonutPainter old) =>
      old.t != t || old.slices != slices || old.track != track;
}
