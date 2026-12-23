import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/theme/theme.dart';
import '../domain/achievement.dart';
import 'achievement_labels.dart';

/// A scalloped medal in the colors of its group.
class BadgeMedal extends StatelessWidget {
  const BadgeMedal({
    super.key,
    required this.badge,
    required this.earned,
    this.progress = 0,
    this.size = 72,
  });

  final Achievement badge;
  final bool earned;
  final double progress;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final color = colors.hue(groupHue(badge.group));
    return CustomPaint(
      painter: _MedalPainter(
        color: color,
        earned: earned,
        progress: earned ? 1 : progress,
        rest: colors.ink.withValues(alpha: colors.isDark ? 0.08 : 0.07),
        shine: const Color(0xFFFFFFFF).withValues(alpha: colors.isDark ? 0.28 : 0.5),
      ),
      child: SizedBox.square(
        dimension: size,
        child: Center(
          child: VIconView(
            badgeIcon(badge),
            size: size * 0.38,
            color: earned ? const Color(0xFFFFFFFF) : colors.inkFaint,
          ),
        ),
      ),
    );
  }
}

class _MedalPainter extends CustomPainter {
  const _MedalPainter({
    required this.color,
    required this.earned,
    required this.progress,
    required this.rest,
    required this.shine,
  });

  final Color color;
  final bool earned;
  final double progress;
  final Color rest;
  final Color shine;

  Path _scallop(Offset center, double radius) {
    const waves = 10;
    const steps = 120;
    final path = Path();
    for (var i = 0; i <= steps; i++) {
      final angle = i / steps * math.pi * 2 - math.pi / 2;
      final r = radius * (1 + 0.045 * math.cos(angle * waves));
      final point = center + Offset(math.cos(angle), math.sin(angle)) * r;
      i == 0 ? path.moveTo(point.dx, point.dy) : path.lineTo(point.dx, point.dy);
    }
    return path..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2;
    final rect = Offset.zero & size;
    if (earned) {
      final shape = _scallop(center, radius * 0.93);
      canvas.drawPath(
        shape,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.lerp(color, const Color(0xFFFFFFFF), 0.18)!,
              Color.lerp(color, const Color(0xFF000000), 0.28)!,
            ],
          ).createShader(rect),
      );
      canvas.drawPath(
        _scallop(center, radius * 0.77),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = size.width * 0.018
          ..color = shine,
      );
      return;
    }
    canvas.drawPath(_scallop(center, radius * 0.93), Paint()..color = rest);
    if (progress > 0) {
      canvas.drawArc(
        rect.deflate(size.width * 0.16),
        -math.pi / 2,
        math.pi * 2 * progress,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeWidth = size.width * 0.045
          ..color = color.withValues(alpha: 0.75),
      );
    }
  }

  @override
  bool shouldRepaint(_MedalPainter old) =>
      old.earned != earned || old.progress != progress || old.color != color;
}
