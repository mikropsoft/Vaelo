import 'package:flutter/widgets.dart';

import '../theme/theme.dart';

/// The light behind the glass: three soft glows and the arc of a rising sun.
class AuroraBackground extends StatelessWidget {
  const AuroraBackground({super.key, this.shift = 0, this.child});

  /// Moves the glows sideways; tabs use it for a gentle parallax.
  final double shift;
  final Widget? child;

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: CustomPaint(
      painter: _AuroraPainter(context.colors, shift),
      isComplex: true,
      child: child ?? const SizedBox.expand(),
    ),
  );
}

class _AuroraPainter extends CustomPainter {
  const _AuroraPainter(this.colors, this.shift);

  final VaeloColors colors;
  final double shift;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [colors.base, colors.baseEnd],
        ).createShader(rect),
    );

    final strength = colors.glow;
    void glow(Offset center, double radius, Color color) {
      if (strength == 0) return;
      final area = Rect.fromCircle(center: center, radius: radius);
      canvas.drawRect(
        area.intersect(rect),
        Paint()
          ..shader = RadialGradient(
            colors: [
              color.withValues(alpha: strength),
              color.withValues(alpha: strength * 0.42),
              color.withValues(alpha: 0),
            ],
            stops: const [0, 0.48, 1],
          ).createShader(area),
      );
    }

    final w = size.width;
    final h = size.height;
    final reach = w > h ? h : w;
    glow(Offset(w * (0.92 - shift * 0.10), h * 0.02), reach * 0.95, colors.aura.glowA);
    glow(Offset(w * (-0.05 + shift * 0.12), h * 0.38), reach * 0.85, colors.aura.glowB);
    glow(Offset(w * (0.85 + shift * 0.08), h * 0.88), reach * 0.90, colors.aura.glowC);

    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (var i = 0; i < 3; i++) {
      arc.color = colors.ink.withValues(alpha: (colors.isDark ? 0.05 : 0.045) - i * 0.012);
      canvas.drawCircle(
        Offset(w * (0.92 - shift * 0.10), h * 0.02),
        reach * (0.42 + i * 0.17),
        arc,
      );
    }
  }

  @override
  bool shouldRepaint(_AuroraPainter oldDelegate) =>
      oldDelegate.colors != colors || oldDelegate.shift != shift;
}
