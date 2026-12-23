import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../theme/theme.dart';

/// Gives its child a soft press animation, haptics and button semantics.
class Pressable extends StatefulWidget {
  const Pressable({
    super.key,
    required this.onTap,
    required this.child,
    this.onLongPress,
    this.semanticLabel,
    this.selected,
    this.scale = 0.965,
    this.haptic = true,
    this.excludeChildSemantics = false,
  });

  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Widget child;
  final String? semanticLabel;
  final bool? selected;
  final double scale;
  final bool haptic;

  /// Announces only [semanticLabel], not the content.
  final bool excludeChildSemantics;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _down = false;

  bool get _enabled => widget.onTap != null || widget.onLongPress != null;

  void _set(bool down) {
    // Letting go always counts: a button may be switched off while it is held.
    if (_down != down && (_enabled || !down)) setState(() => _down = down);
  }

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    enabled: _enabled,
    selected: widget.selected,
    label: widget.semanticLabel,
    excludeSemantics: widget.excludeChildSemantics,
    onTap: widget.excludeChildSemantics ? widget.onTap : null,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _set(true),
      onTapUp: (_) => _set(false),
      onTapCancel: () => _set(false),
      onTap: widget.onTap == null
          ? null
          : () {
              if (widget.haptic) HapticFeedback.selectionClick();
              widget.onTap!();
            },
      onLongPress: widget.onLongPress == null
          ? null
          : () {
              _set(false);
              HapticFeedback.mediumImpact();
              widget.onLongPress!();
            },
      child: AnimatedScale(
        scale: _down ? widget.scale : 1,
        duration: _down ? const Duration(milliseconds: 90) : Motion.base,
        curve: _down ? Curves.easeOut : Motion.spring,
        child: widget.child,
      ),
    ),
  );
}
