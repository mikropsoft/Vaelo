import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../core/icons/icon_view.dart';
import '../core/l10n/l10n.dart';
import '../core/theme/theme.dart';
import '../core/widgets/fit_text.dart';
import '../core/widgets/glass.dart';
import '../core/widgets/pressable.dart';

/// The floating navigation: four places and, in the middle, the button that
/// creates something new. A small sun travels to the place you are in.
class Dock extends StatelessWidget {
  const Dock({super.key, required this.index, required this.onSelect, required this.onCreate});

  final int index;
  final ValueChanged<int> onSelect;
  final VoidCallback onCreate;

  static const _height = 70.0;
  static const _orb = 58.0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final places = [
      (VIcon.today, l10n.navToday),
      (VIcon.tasks, l10n.navTasks),
      (VIcon.habits, l10n.navHabits),
      (VIcon.hub, l10n.navSpaces),
    ];
    Widget place(int i) => Expanded(
      child: _Place(
        icon: places[i].$1,
        label: places[i].$2,
        selected: i == index,
        onTap: () => onSelect(i),
      ),
    );

    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        16,
        0,
        16,
        math.max(MediaQuery.viewPaddingOf(context).bottom, 10) + 8,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: SizedBox(
            width: double.infinity,
            height: _height,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Positioned.fill(
                  child: GlassPanel(
                    blur: true,
                    radius: _height / 2,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    fill: colors.sheet.withValues(
                      alpha: context.reducedEffects ? 1 : (colors.isDark ? 0.66 : 0.70),
                    ),
                    child: Stack(
                      children: [
                        Positioned.fill(child: _TravelingSun(index: index)),
                        Row(
                          children: [
                            place(0),
                            place(1),
                            const SizedBox(width: _orb + 10),
                            place(2),
                            place(3),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Pressable(
                  onTap: onCreate,
                  semanticLabel: l10n.navCreate,
                  excludeChildSemantics: true,
                  scale: 0.9,
                  child: Container(
                    width: _orb,
                    height: _orb,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: colors.accentGradient,
                      boxShadow: [
                        BoxShadow(
                          color: colors.aura.end.withValues(alpha: 0.45),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                          spreadRadius: -4,
                        ),
                      ],
                    ),
                    child: Center(
                      child: VIconView(VIcon.plus, size: 27, color: colors.onAccent),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Place extends StatelessWidget {
  const _Place({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final VIcon icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Pressable(
      onTap: onTap,
      selected: selected,
      semanticLabel: label,
      excludeChildSemantics: true,
      scale: 0.92,
      child: SizedBox(
        height: Dock._height,
        child: TweenAnimationBuilder(
          tween: ColorTween(end: selected ? colors.accent : colors.inkSoft),
          duration: Motion.base,
          builder: (context, color, _) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              VIconView(icon, size: 24, color: color!),
              const SizedBox(height: 4),
              FitText(
                label,
                smallest: 7,
                textAlign: TextAlign.center,
                textScaler: MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.15),
                style: context.text.micro.copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A glow and a short bright line on the rim above the current place.
class _TravelingSun extends StatelessWidget {
  const _TravelingSun({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return LayoutBuilder(
      builder: (context, box) {
        const gap = Dock._orb + 10;
        final width = (box.maxWidth - gap) / 4;
        final fromStart = width * (index + 0.5) + (index > 1 ? gap : 0);
        final center = Directionality.of(context) == TextDirection.rtl
            ? box.maxWidth - fromStart
            : fromStart;
        return TweenAnimationBuilder(
          tween: Tween<double>(end: center),
          duration: context.stillMotion ? Duration.zero : Motion.slow,
          curve: Motion.ease,
          builder: (context, x, _) =>
              CustomPaint(painter: _SunPainter(x, colors.aura.end, dark: colors.isDark)),
        );
      },
    );
  }
}

class _SunPainter extends CustomPainter {
  const _SunPainter(this.x, this.color, {required this.dark});

  final double x;
  final Color color;
  final bool dark;

  @override
  void paint(Canvas canvas, Size size) {
    final glow = Rect.fromCenter(center: Offset(x, 0), width: 92, height: 84);
    canvas.save();
    canvas.clipRect(Offset.zero & size);
    canvas.drawOval(
      glow,
      Paint()
        ..shader = RadialGradient(
          colors: [
            color.withValues(alpha: dark ? 0.36 : 0.26),
            color.withValues(alpha: 0),
          ],
        ).createShader(glow),
    );
    canvas.restore();
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(x, 1.2), width: 22, height: 2.4),
        const Radius.circular(2),
      ),
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(_SunPainter old) => old.x != x || old.color != color || old.dark != dark;
}
