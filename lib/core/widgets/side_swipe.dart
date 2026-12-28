import 'package:flutter/widgets.dart';

/// Goes on or back with a swipe to the side, like turning a page. Which side
/// leads on follows the direction of reading. For screen readers and precise
/// hands there have to be buttons that do the same.
class SideSwipe extends StatefulWidget {
  const SideSwipe({super.key, required this.onStep, required this.child});

  /// Gets 1 for the way on and -1 for the way back.
  final ValueChanged<int> onStep;
  final Widget child;

  @override
  State<SideSwipe> createState() => _SideSwipeState();
}

class _SideSwipeState extends State<SideSwipe> {
  static const _distance = 56.0;
  static const _speed = 320.0;

  double _moved = 0;

  void _end(DragEndDetails details) {
    final speed = details.primaryVelocity ?? 0;
    final way = speed.abs() >= _speed
        ? speed
        : _moved.abs() >= _distance
        ? _moved
        : 0;
    if (way == 0) return;
    final leftToRight = Directionality.of(context) == TextDirection.ltr;
    widget.onStep((way < 0) == leftToRight ? 1 : -1);
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    excludeFromSemantics: true,
    onHorizontalDragStart: (_) => _moved = 0,
    onHorizontalDragUpdate: (details) => _moved += details.primaryDelta ?? 0,
    onHorizontalDragEnd: _end,
    child: widget.child,
  );
}
