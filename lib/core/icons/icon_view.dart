import 'package:flutter/widgets.dart';
import 'package:path_parsing/path_parsing.dart';

import '../theme/theme.dart';
import 'v_icons.dart';

export 'v_icons.dart';

class VIconView extends StatelessWidget {
  const VIconView(this.icon, {super.key, this.size = 22, this.color, this.semanticLabel});

  final VIcon icon;
  final double size;
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final painted = CustomPaint(
      size: Size.square(size),
      painter: _IconPainter(
        icon,
        color ?? context.colors.ink,
        mirrored: icon.pointsSideways && Directionality.of(context) == TextDirection.rtl,
      ),
    );
    return semanticLabel == null
        ? ExcludeSemantics(child: painted)
        : Semantics(label: semanticLabel, image: true, child: painted);
  }
}

class _IconPainter extends CustomPainter {
  const _IconPainter(this.icon, this.color, {required this.mirrored});

  final VIcon icon;
  final Color color;
  final bool mirrored;

  static final _cache = <String, Path>{};

  static Path _path(String data) => _cache.putIfAbsent(data, () {
    final proxy = _PathBuilder();
    writeSvgPathDataToPath(data, proxy);
    return proxy.path;
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (mirrored) canvas.translate(size.width, 0);
    canvas.scale((mirrored ? -1 : 1) * size.width / 24, size.height / 24);
    if (icon.glow case final glow?) {
      canvas.drawPath(
        _path(glow),
        Paint()..color = icon.solid ? color : color.withValues(alpha: color.a * 0.22),
      );
    }
    if (icon.strokes.isEmpty) return;
    canvas.drawPath(
      _path(icon.strokes),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.65 * icon.weight
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_IconPainter oldDelegate) =>
      oldDelegate.icon != icon ||
      oldDelegate.color != color ||
      oldDelegate.mirrored != mirrored;
}

class _PathBuilder extends PathProxy {
  final path = Path();

  @override
  void moveTo(double x, double y) => path.moveTo(x, y);

  @override
  void lineTo(double x, double y) => path.lineTo(x, y);

  @override
  void cubicTo(double x1, double y1, double x2, double y2, double x3, double y3) =>
      path.cubicTo(x1, y1, x2, y2, x3, y3);

  @override
  void close() => path.close();
}
