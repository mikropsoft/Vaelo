import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

/// The Vaelo sign: two panes of light folding into a V, with the sun rising
/// between them. Drawn in a 100 by 100 box, the same shape as the app icon.
class VaeloMark extends StatelessWidget {
  const VaeloMark({super.key, this.size = 72});

  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: CustomPaint(size: Size.square(size), painter: const _MarkPainter()),
  );
}

class _MarkPainter extends CustomPainter {
  const _MarkPainter();

  static const _box = Rect.fromLTWH(0, 0, 100, 100);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 100);
    canvas.clipRRect(RRect.fromRectAndRadius(_box, const Radius.circular(27)));
    canvas.drawRect(
      _box,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF22303F), Color(0xFF0B0F15)],
        ).createShader(_box),
    );
    canvas.drawRect(
      _box,
      Paint()
        ..shader = ui.Gradient.radial(
          const Offset(50, 33),
          46,
          const [Color(0x9EFF8A5C), Color(0x2EFF7A59), Color(0x00FF7A59)],
          const [0, 0.55, 1],
        ),
    );
    paintVaeloSign(canvas);
  }

  @override
  bool shouldRepaint(_MarkPainter oldDelegate) => false;
}

/// The sign without its background, in the same 100 by 100 box.
void paintVaeloSign(Canvas canvas) {
  Paint pane(Offset from, Color start, Color end) => Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 13.5
    ..strokeCap = StrokeCap.round
    ..shader = ui.Gradient.linear(from, Offset(from.dx < 50 ? 52 : 48, 78), [start, end]);
  const foot = Offset(50, 73.5);
  canvas
    ..drawLine(
      const Offset(27.5, 40),
      foot,
      pane(const Offset(24, 34), const Color(0xFFFFB98A), const Color(0xFFFF6B45)),
    )
    ..drawLine(
      const Offset(72.5, 40),
      foot,
      pane(const Offset(76, 34), const Color(0xF5FFFFFF), const Color(0x9EFFD9C4)),
    )
    ..drawCircle(
      const Offset(50, 31),
      11.2,
      Paint()
        ..shader = ui.Gradient.linear(const Offset(50, 19), const Offset(50, 43), const [
          Color(0xFFFFE9C9),
          Color(0xFFFF9A66),
        ]),
    );
}
