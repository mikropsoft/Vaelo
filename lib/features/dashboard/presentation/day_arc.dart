import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/progress.dart';

/// The day as the path of the sun: the bright part is what is done, and the
/// small sun shows how far the day itself has moved.
class DayArc extends StatelessWidget {
  const DayArc({
    super.key,
    required this.completion,
    required this.dayProgress,
    required this.child,
    required this.semanticLabel,
  });

  final double completion;
  final double dayProgress;
  final Widget child;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) => Semantics(
    label: semanticLabel,
    value: context.fmt.percent(completion),
    child: AspectRatio(
      aspectRatio: 1.95,
      child: AnimatedValue(
        value: completion.clamp(0, 1).toDouble(),
        builder: (context, value) => AnimatedValue(
          value: dayProgress,
          builder: (context, sun) => CustomPaint(
            painter: _ArcPainter(
              colors: context.colors,
              done: value,
              sun: sun,
              mirrored: Directionality.of(context) == TextDirection.rtl,
            ),
            child: Align(alignment: const Alignment(0, 0.92), child: child),
          ),
        ),
      ),
    ),
  );
}

class _ArcPainter extends CustomPainter {
  const _ArcPainter({
    required this.colors,
    required this.done,
    required this.sun,
    required this.mirrored,
  });

  final VaeloColors colors;
  final double done;
  final double sun;

  /// Whether the sun rises on the right, where right-to-left reading begins.
  final bool mirrored;

  static const _stroke = 15.0;

  @override
  void paint(Canvas canvas, Size size) {
    if (mirrored) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }
    final radius = math.min(size.width / 2 - 14, size.height - 24);
    final center = Offset(size.width / 2, size.height - 8);
    final rect = Rect.fromCircle(center: center, radius: radius);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      rect,
      math.pi,
      math.pi,
      false,
      paint..color = colors.ink.withValues(alpha: colors.isDark ? 0.09 : 0.07),
    );

    final inner = Paint()
      ..color = colors.inkFaint.withValues(alpha: 0.55)
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 1.6;
    for (var i = 0; i <= 24; i++) {
      final angle = math.pi + math.pi * i / 24;
      final direction = Offset(math.cos(angle), math.sin(angle));
      final from = radius - _stroke / 2 - 9;
      canvas.drawLine(
        center + direction * from,
        center + direction * (from - (i % 6 == 0 ? 7 : 3.5)),
        inner,
      );
    }

    if (done > 0) {
      canvas.drawArc(
        rect,
        math.pi,
        math.pi * done,
        false,
        paint
          ..color = colors.aura.end
          ..shader = LinearGradient(colors: [colors.aura.start, colors.aura.end])
              .createShader(rect),
      );
    }

    final angle = math.pi + math.pi * sun;
    final spot = center + Offset(math.cos(angle), math.sin(angle)) * radius;
    canvas.drawCircle(
      spot,
      17,
      Paint()
        ..color = colors.aura.start.withValues(alpha: 0.5)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9),
    );
    canvas.drawCircle(spot, 11, Paint()..color = colors.base);
    canvas.drawCircle(
      spot,
      7.5,
      Paint()..color = colors.isDark ? colors.aura.start : colors.aura.end,
    );
  }

  @override
  bool shouldRepaint(_ArcPainter old) =>
      old.done != done || old.sun != sun || old.colors != colors || old.mirrored != mirrored;
}
