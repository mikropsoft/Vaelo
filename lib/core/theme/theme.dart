import 'package:flutter/widgets.dart';

import '../../features/achievements/domain/achievement.dart' show Aura;
import 'colors.dart';
import 'tokens.dart';
import 'typography.dart';

export 'colors.dart';
export 'tokens.dart';
export 'typography.dart';

class VaeloTheme extends InheritedWidget {
  VaeloTheme({
    super.key,
    required this.colors,
    required this.reducedEffects,
    this.script = Script.latin,
    required super.child,
  }) : text = VaeloText(colors, script);

  final VaeloColors colors;
  final Script script;
  final VaeloText text;

  /// Turns off live blur and entrance animations for slower devices.
  final bool reducedEffects;

  static VaeloTheme of(BuildContext context) {
    final theme = context.dependOnInheritedWidgetOfExactType<VaeloTheme>();
    assert(theme != null, 'No VaeloTheme above this context');
    return theme!;
  }

  @override
  bool updateShouldNotify(VaeloTheme oldWidget) =>
      oldWidget.colors != colors ||
      oldWidget.script != script ||
      oldWidget.reducedEffects != reducedEffects;
}

extension VaeloThemeContext on BuildContext {
  VaeloColors get colors => VaeloTheme.of(this).colors;
  VaeloText get text => VaeloTheme.of(this).text;
  bool get reducedEffects => VaeloTheme.of(this).reducedEffects;

  /// Whether decorative motion should be skipped.
  bool get stillMotion => reducedEffects || MediaQuery.disableAnimationsOf(this);
}

/// Provides the theme and glides between brightness and aura changes.
class AnimatedVaeloTheme extends StatefulWidget {
  const AnimatedVaeloTheme({
    super.key,
    required this.brightness,
    required this.aura,
    this.pureBlack = false,
    required this.script,
    required this.reducedEffects,
    required this.child,
  });

  final Brightness brightness;
  final Aura aura;
  final bool pureBlack;
  final Script script;
  final bool reducedEffects;
  final Widget child;

  @override
  State<AnimatedVaeloTheme> createState() => _AnimatedVaeloThemeState();
}

class _AnimatedVaeloThemeState extends State<AnimatedVaeloTheme>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this, duration: Motion.slow, value: 1);
  late VaeloColors _from = _target;
  late VaeloColors _to = _from;

  VaeloColors get _target =>
      VaeloColors.resolve(widget.brightness, widget.aura, pureBlack: widget.pureBlack);

  @override
  void didUpdateWidget(AnimatedVaeloTheme oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.brightness != widget.brightness ||
        oldWidget.aura != widget.aura ||
        oldWidget.pureBlack != widget.pureBlack) {
      _from = VaeloColors.lerp(_from, _to, _controller.value);
      _to = _target;
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _controller,
    child: widget.child,
    builder: (context, child) => VaeloTheme(
      colors: VaeloColors.lerp(_from, _to, Curves.easeInOut.transform(_controller.value)),
      script: widget.script,
      reducedEffects: widget.reducedEffects,
      child: child!,
    ),
  );
}
