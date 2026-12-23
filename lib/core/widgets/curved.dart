import 'package:flutter/widgets.dart';

/// Hands [builder] a curved version of [parent] and releases it again.
///
/// Routes build their transition anew on every frame. A `CurvedAnimation`
/// created there would leave one more listener on the route each time.
class Curved extends StatefulWidget {
  const Curved({
    super.key,
    required this.parent,
    required this.curve,
    this.reverseCurve,
    required this.builder,
  });

  final Animation<double> parent;
  final Curve curve;
  final Curve? reverseCurve;
  final Widget Function(Animation<double> curved) builder;

  @override
  State<Curved> createState() => _CurvedState();
}

class _CurvedState extends State<Curved> {
  late CurvedAnimation _curved = _create();

  CurvedAnimation _create() => CurvedAnimation(
    parent: widget.parent,
    curve: widget.curve,
    reverseCurve: widget.reverseCurve,
  );

  @override
  void didUpdateWidget(Curved oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.parent == widget.parent) return;
    _curved.dispose();
    _curved = _create();
  }

  @override
  void dispose() {
    _curved.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(_curved);
}
