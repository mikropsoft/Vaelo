import 'dart:ui';

import 'package:flutter/widgets.dart';

import '../theme/theme.dart';
import 'pressable.dart';

/// A pane of frosted glass with a lit rim.
///
/// [blur] frosts whatever moves underneath. Panels that rest directly on the
/// smooth background leave it off, which looks the same and costs far less.
class GlassPanel extends StatelessWidget {
  const GlassPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.radius = Corner.panel,
    this.tint,
    this.strong = false,
    this.blur = false,
    this.shadow = true,
    this.fill,
    this.onTap,
    this.onLongPress,
    this.semanticLabel,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  /// Washes the panel with a color, strongest at the top left.
  final Color? tint;
  final bool strong;
  final bool blur;
  final bool shadow;
  final Color? fill;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final shape = BorderRadius.circular(radius);
    final base = fill ?? (strong ? colors.glassStrong : colors.glass);
    final wash = tint;

    Widget panel = CustomPaint(
      foregroundPainter: GlassRim(colors: colors, radius: radius),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: shape,
          color: wash == null ? base : null,
          gradient: wash == null
              ? null
              : LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.alphaBlend(wash.withValues(alpha: colors.isDark ? 0.26 : 0.20), base),
                    Color.alphaBlend(wash.withValues(alpha: colors.isDark ? 0.07 : 0.05), base),
                  ],
                ),
        ),
        child: Padding(padding: padding, child: child),
      ),
    );

    if (blur && !context.reducedEffects) {
      panel = ClipRRect(
        borderRadius: shape,
        child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22), child: panel),
      );
    }
    if (shadow) {
      panel = CustomPaint(painter: _GlassShadow(colors.shadow, radius), child: panel);
    }
    if (onTap == null && onLongPress == null) return panel;
    return Pressable(
      onTap: onTap,
      onLongPress: onLongPress,
      semanticLabel: semanticLabel,
      scale: 0.98,
      child: panel,
    );
  }
}

/// A soft shadow that stays outside: glass is translucent, so anything drawn
/// behind it would show through as a second edge.
class _GlassShadow extends CustomPainter {
  const _GlassShadow(this.color, this.radius);

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final corner = Radius.circular(radius.clamp(0, size.shortestSide / 2).toDouble());
    canvas.save();
    canvas.clipPath(
      Path()
        ..fillType = PathFillType.evenOdd
        ..addRect(rect.inflate(60))
        ..addRRect(RRect.fromRectAndRadius(rect, corner)),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect.deflate(6).translate(0, 12), corner),
      Paint()
        ..color = color
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 13),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_GlassShadow old) => old.color != color || old.radius != radius;
}

/// A hairline that catches the light at the top left and fades out.
class GlassRim extends CustomPainter {
  const GlassRim({required this.colors, required this.radius});

  final VaeloColors colors;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final corner = Radius.circular(radius.clamp(0, size.shortestSide / 2).toDouble());
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect.deflate(0.5), corner),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colors.edge,
            colors.edgeSoft,
            colors.edge.withValues(alpha: colors.edge.a * 0.45),
          ],
          stops: const [0, 0.55, 1],
        ).createShader(rect),
    );
    if (!colors.isDark) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, corner),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.6
          ..color = colors.hairline,
      );
    }
  }

  @override
  bool shouldRepaint(GlassRim oldDelegate) =>
      oldDelegate.colors != colors || oldDelegate.radius != radius;
}
