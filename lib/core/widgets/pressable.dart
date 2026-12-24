import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../theme/theme.dart';
import 'key_target.dart';

/// Fingers need this much room, whatever the size of what they see.
const touchSize = 48.0;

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
    this.radius = 14,
  });

  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Widget child;
  final String? semanticLabel;
  final bool? selected;
  final double scale;
  final bool haptic;

  /// The corners of what is pressed, for the ring around it.
  final double radius;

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

  void _tap() {
    if (widget.haptic) HapticFeedback.selectionClick();
    widget.onTap!();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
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
      onTap: widget.onTap == null ? null : _tap,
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
        child: KeyTarget(
          onActivate: widget.onTap == null ? null : _tap,
          radius: widget.radius,
          child: widget.child,
        ),
      ),
    ),
  );
}
