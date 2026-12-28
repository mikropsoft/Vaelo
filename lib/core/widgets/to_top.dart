import 'package:flutter/widgets.dart';

import '../theme/theme.dart';

/// Asks the page below a [ToTopScope] to show its beginning.
class ToTopSignal extends ChangeNotifier {
  void send() => notifyListeners();
}

class ToTopScope extends InheritedWidget {
  const ToTopScope({super.key, required this.signal, required super.child});

  final ToTopSignal signal;

  @override
  bool updateShouldNotify(ToTopScope old) => old.signal != signal;
}

/// Scrolls [child] back to its beginning when the [ToTopScope] around it asks.
class ToTop extends StatefulWidget {
  const ToTop({super.key, this.controller, required this.child});

  /// The one of [child], or null if it scrolls with that of the route.
  final ScrollController? controller;
  final Widget child;

  @override
  State<ToTop> createState() => _ToTopState();
}

class _ToTopState extends State<ToTop> {
  ToTopSignal? _signal;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final signal = context.dependOnInheritedWidgetOfExactType<ToTopScope>()?.signal;
    if (signal == _signal) return;
    _signal?.removeListener(_scroll);
    _signal = signal?..addListener(_scroll);
  }

  @override
  void dispose() {
    _signal?.removeListener(_scroll);
    super.dispose();
  }

  void _scroll() {
    final controller = widget.controller ?? PrimaryScrollController.maybeOf(context);
    if (controller == null || !controller.hasClients) return;
    context.stillMotion
        ? controller.jumpTo(0)
        : controller.animateTo(0, duration: Motion.slow, curve: Motion.ease);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
