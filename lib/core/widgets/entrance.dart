import 'package:flutter/widgets.dart';

import '../theme/theme.dart';

/// Lets a list item rise into place, each a moment after the one before.
/// Plays once; later rebuilds and scrolling do not repeat it.
class Entrance extends StatefulWidget {
  const Entrance({super.key, this.index = 0, required this.child});

  final int index;
  final Widget child;

  @override
  State<Entrance> createState() => _EntranceState();
}

class _EntranceState extends State<Entrance> with SingleTickerProviderStateMixin {
  static const _step = 45;
  static const _length = 420;

  AnimationController? _controller;
  late CurvedAnimation _progress;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final delay = widget.index.clamp(0, 8) * _step;
    final total = delay + _length;
    final controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: total),
    );
    _controller = controller;
    _progress = CurvedAnimation(
      parent: controller,
      curve: Interval(delay / total, 1, curve: Motion.ease),
    );
    if (context.stillMotion || widget.index > 12) {
      controller.value = 1;
    } else {
      controller.forward();
    }
  }

  @override
  void dispose() {
    if (_controller case final controller?) {
      _progress.dispose();
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: _progress,
    child: AnimatedBuilder(
      animation: _progress,
      child: widget.child,
      builder: (context, child) =>
          Transform.translate(offset: Offset(0, 22 * (1 - _progress.value)), child: child),
    ),
  );
}
