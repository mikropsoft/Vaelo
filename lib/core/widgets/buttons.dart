import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../icons/icon_view.dart';
import '../theme/theme.dart';
import 'fit_text.dart';
import 'glass.dart';
import 'pressable.dart';

enum ButtonKind { primary, glass, quiet, danger }

class VButton extends StatelessWidget {
  const VButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.kind = ButtonKind.primary,
    this.expand = false,
    this.compact = false,
    this.busy = false,
  });

  final String label;
  final VoidCallback? onTap;
  final VIcon? icon;
  final ButtonKind kind;
  final bool expand;
  final bool compact;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final enabled = onTap != null && !busy;
    final ink = switch (kind) {
      ButtonKind.primary => colors.onAccent,
      ButtonKind.glass => colors.ink,
      ButtonKind.quiet => colors.accent,
      ButtonKind.danger => colors.danger,
    };
    final height = context.roomy(compact ? 40 : 54);

    Widget content = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          VIconView(icon!, size: compact ? 17 : 20, color: ink),
          SizedBox(width: compact ? 6 : 9),
        ],
        Flexible(
          child: FitText(
            label,
            style: (compact ? context.text.label : context.text.bodyStrong).copyWith(
              color: ink,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
    content = Padding(
      padding: EdgeInsets.symmetric(horizontal: compact ? 15 : 22),
      child: content,
    );

    final radius = height / 2;
    final Widget body = switch (kind) {
      ButtonKind.primary => DecoratedBox(
        decoration: BoxDecoration(
          gradient: colors.accentGradient,
          borderRadius: BorderRadius.circular(radius),
          boxShadow: [
            BoxShadow(
              color: colors.aura.end.withValues(alpha: colors.isDark ? 0.34 : 0.30),
              blurRadius: 22,
              offset: const Offset(0, 9),
              spreadRadius: -5,
            ),
          ],
        ),
        child: content,
      ),
      ButtonKind.glass => GlassPanel(
        radius: radius,
        padding: EdgeInsets.zero,
        shadow: false,
        strong: true,
        child: content,
      ),
      ButtonKind.quiet => content,
      ButtonKind.danger => GlassPanel(
        radius: radius,
        padding: EdgeInsets.zero,
        shadow: false,
        tint: colors.danger,
        child: content,
      ),
    };

    return Pressable(
      onTap: enabled ? onTap : null,
      semanticLabel: label,
      excludeChildSemantics: true,
      radius: radius,
      child: AnimatedOpacity(
        duration: Motion.quick,
        opacity: enabled ? 1 : 0.42,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: math.max(0, (touchSize - height) / 2)),
          child: SizedBox(height: height, width: expand ? double.infinity : null, child: body),
        ),
      ),
    );
  }
}

/// A round glass button holding a single icon.
class IconOrb extends StatelessWidget {
  const IconOrb({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.size = 46,
    this.color,
    this.active = false,
    this.badge = false,
    this.filled = false,
    this.quiet = false,
  });

  final VIcon icon;

  /// Read by screen readers.
  final String label;
  final VoidCallback? onTap;
  final double size;
  final Color? color;
  final bool active;
  final bool badge;
  final bool filled;

  /// Only the icon, for small actions repeated in lists.
  final bool quiet;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final ink =
        color ??
        (filled
            ? colors.onAccent
            : active
            ? colors.accent
            : quiet
            ? colors.inkSoft
            : colors.ink);
    final iconView = Center(
      child: VIconView(icon, size: size * 0.46, color: ink),
    );
    return Pressable(
      onTap: onTap,
      semanticLabel: label,
      excludeChildSemantics: true,
      scale: 0.9,
      radius: math.max(size, touchSize) / 2,
      child: SizedBox.square(
        dimension: math.max(size, touchSize),
        child: Center(
          child: SizedBox.square(
            dimension: size,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: quiet
                      ? iconView
                      : filled
                      ? DecoratedBox(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: colors.accentGradient,
                          ),
                          child: iconView,
                        )
                      : GlassPanel(
                          radius: size / 2,
                          padding: EdgeInsets.zero,
                          shadow: false,
                          strong: true,
                          tint: active ? colors.aura.end : null,
                          child: iconView,
                        ),
                ),
                if (badge)
                  PositionedDirectional(
                    end: size * 0.06,
                    top: size * 0.06,
                    child: Container(
                      width: 9,
                      height: 9,
                      decoration: BoxDecoration(
                        color: colors.aura.end,
                        shape: BoxShape.circle,
                        border: Border.all(color: colors.base, width: 1.5),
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

/// A plain text action, for section headers.
class LinkAction extends StatelessWidget {
  const LinkAction({super.key, required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Pressable(
    onTap: onTap,
    semanticLabel: label,
    excludeChildSemantics: true,
    child: ConstrainedBox(
      constraints: const BoxConstraints(minWidth: touchSize, minHeight: touchSize),
      child: Align(
        alignment: AlignmentDirectional.centerEnd,
        widthFactor: 1,
        heightFactor: 1,
        child: Text(label, style: context.text.label.copyWith(color: context.colors.accent)),
      ),
    ),
  );
}
