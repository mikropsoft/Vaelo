import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../l10n/l10n.dart';
import '../theme/theme.dart';

/// Animates from the previous value whenever [value] changes.
class AnimatedValue extends StatelessWidget {
  const AnimatedValue({
    super.key,
    required this.value,
    required this.builder,
    this.duration = Motion.reveal,
  });

  final double value;
  final Duration duration;
  final Widget Function(BuildContext context, double value) builder;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: value),
    duration: context.stillMotion ? Duration.zero : duration,
    curve: Motion.ease,
    builder: (context, v, _) => builder(context, v),
  );
}

class ProgressRing extends StatelessWidget {
  const ProgressRing({
    super.key,
    required this.value,
    this.size = 64,
    this.stroke = 7,
    this.colors,
    this.child,
    this.semanticLabel,
  });

  final double value;
  final double size;
  final double stroke;

  /// Start and end of the arc; defaults to the accent.
  final (Color, Color)? colors;
  final Widget? child;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = context.colors;
    final (start, end) = colors ?? (theme.aura.start, theme.aura.end);
    return Semantics(
      label: semanticLabel,
      value: context.fmt.percent(value),
      child: AnimatedValue(
        value: value.clamp(0, 1).toDouble(),
        builder: (context, v) => CustomPaint(
          painter: _RingPainter(
            value: v,
            stroke: stroke,
            track: theme.ink.withValues(alpha: theme.isDark ? 0.10 : 0.08),
            start: start,
            end: end,
          ),
          child: SizedBox.square(
            dimension: size,
            child: Center(
              // Large text shrinks to the room inside the ring.
              child: child == null
                  ? null
                  : Padding(
                      padding: EdgeInsets.all(stroke * 1.4),
                      child: FittedBox(fit: BoxFit.scaleDown, child: child),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.value,
    required this.stroke,
    required this.track,
    required this.start,
    required this.end,
  });

  final double value;
  final double stroke;
  final Color track;
  final Color start;
  final Color end;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(stroke / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, math.pi * 2, false, paint..color = track);
    if (value <= 0) return;
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate(-math.pi / 2);
    canvas.translate(-size.width / 2, -size.height / 2);
    paint
      ..color = end
      ..shader = SweepGradient(
        colors: [start, end, start],
        stops: const [0, 0.92, 1],
      ).createShader(rect);
    canvas.drawArc(rect, 0, math.pi * 2 * value, false, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.value != value ||
      old.stroke != stroke ||
      old.start != start ||
      old.end != end ||
      old.track != track;
}

class ProgressBar extends StatelessWidget {
  const ProgressBar({
    super.key,
    required this.value,
    this.color,
    this.height = 8,
    this.semanticLabel,
  });

  final double value;
  final Color? color;
  final double height;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fill = color;
    return Semantics(
      label: semanticLabel,
      value: context.fmt.percent(value),
      child: SizedBox(
        height: height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.ink.withValues(alpha: colors.isDark ? 0.10 : 0.08),
            borderRadius: BorderRadius.circular(height),
          ),
          child: AnimatedValue(
            value: value.clamp(0, 1).toDouble(),
            builder: (context, v) => Align(
              alignment: AlignmentDirectional.centerStart,
              child: FractionallySizedBox(
                widthFactor: v,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(height),
                    gradient: fill == null
                        ? LinearGradient(
                            begin: AlignmentDirectional.centerStart,
                            end: AlignmentDirectional.centerEnd,
                            colors: [colors.aura.start, colors.aura.end],
                          )
                        : null,
                    color: fill,
                  ),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
