import 'package:flutter/widgets.dart';

import '../theme/theme.dart';

/// Lets the keys of a keyboard reach [child] and press it, and draws a ring
/// around it meanwhile.
class KeyTarget extends StatefulWidget {
  const KeyTarget({super.key, required this.onActivate, required this.child, this.radius = 14});

  /// Null while there is nothing to press.
  final VoidCallback? onActivate;
  final Widget child;
  final double radius;

  @override
  State<KeyTarget> createState() => _KeyTargetState();
}

class _KeyTargetState extends State<KeyTarget> {
  final _node = _KeyNode();
  bool _ring = false;

  @override
  void dispose() {
    _node.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FocusableActionDetector(
    enabled: widget.onActivate != null,
    focusNode: _node,
    includeFocusSemantics: false,
    onShowFocusHighlight: (shown) => setState(() => _ring = shown),
    actions: {
      ActivateIntent: CallbackAction<ActivateIntent>(
        onInvoke: (_) => widget.onActivate?.call(),
      ),
    },
    child: CustomPaint(
      foregroundPainter: _ring ? _RingPainter(context.colors.accent, widget.radius) : null,
      child: widget.child,
    ),
  );
}

/// Buttons are only stops on the way while a keyboard is used. With fingers,
/// the next stop after a text field is the next text field.
class _KeyNode extends FocusNode {
  @override
  bool get skipTraversal =>
      super.skipTraversal || FocusManager.instance.highlightMode == FocusHighlightMode.touch;

  // Focus reads the value above and would store it for good.
  @override
  set skipTraversal(bool value) {}
}

class _RingPainter extends CustomPainter {
  const _RingPainter(this.color, this.radius);

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) => canvas.drawRRect(
    RRect.fromRectAndRadius((Offset.zero & size).inflate(2), Radius.circular(radius + 2)),
    Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5,
  );

  @override
  bool shouldRepaint(_RingPainter old) => color != old.color || radius != old.radius;
}
