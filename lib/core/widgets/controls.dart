import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../icons/icon_view.dart';
import '../theme/theme.dart';
import 'fit_text.dart';
import 'glass.dart';
import 'key_target.dart';
import 'pressable.dart';

class VSwitch extends StatelessWidget {
  const VSwitch({super.key, required this.value, required this.onChanged, required this.label});

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String label;

  void _flip() {
    HapticFeedback.selectionClick();
    onChanged!(!value);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final enabled = onChanged != null;
    return Semantics(
      toggled: value,
      enabled: enabled,
      label: label,
      onTap: enabled ? () => onChanged!(!value) : null,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: enabled ? _flip : null,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: KeyTarget(
            onActivate: enabled ? _flip : null,
            radius: 16,
            child: AnimatedContainer(
              duration: Motion.base,
              curve: Motion.ease,
              width: 54,
              height: 32,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: value ? colors.accentGradient : null,
                color: value ? null : colors.ink.withValues(alpha: 0.12),
                border: Border.all(color: value ? const Color(0x00000000) : colors.hairline),
              ),
              child: AnimatedAlign(
                duration: Motion.base,
                curve: Motion.spring,
                alignment: value
                    ? AlignmentDirectional.centerEnd
                    : AlignmentDirectional.centerStart,
                child: Container(
                  width: 22,
                  height: 22,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFFFFF),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: Color(0x33000000), blurRadius: 5, offset: Offset(0, 2)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A round check that fills and draws its tick when completed.
class VCheck extends StatelessWidget {
  const VCheck({
    super.key,
    required this.value,
    required this.onChanged,
    required this.label,
    this.color,
    this.size = 26,
    this.squared = false,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String label;
  final Color? color;
  final double size;
  final bool squared;

  void _flip() {
    value ? HapticFeedback.selectionClick() : HapticFeedback.mediumImpact();
    onChanged!(!value);
  }

  @override
  Widget build(BuildContext context) => Semantics(
    checked: value,
    label: label,
    enabled: onChanged != null,
    onTap: onChanged == null ? null : () => onChanged!(!value),
    excludeSemantics: true,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onChanged == null ? null : _flip,
      child: Padding(
        padding: EdgeInsets.all(math.max(0, (touchSize - size) / 2)),
        child: KeyTarget(
          onActivate: onChanged == null ? null : _flip,
          radius: squared ? 8 : size / 2,
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: value ? 1 : 0),
            duration: context.stillMotion ? Duration.zero : Motion.base,
            curve: Curves.easeOutCubic,
            builder: (context, t, _) => CustomPaint(
              size: Size.square(size),
              painter: _CheckPainter(
                t: t,
                colors: context.colors,
                color: color ?? context.colors.aura.end,
                squared: squared,
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _CheckPainter extends CustomPainter {
  const _CheckPainter({
    required this.t,
    required this.colors,
    required this.color,
    required this.squared,
  });

  final double t;
  final VaeloColors colors;
  final Color color;
  final bool squared;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(1);
    final shape = RRect.fromRectAndRadius(
      rect,
      Radius.circular(squared ? size.width * 0.32 : size.width / 2),
    );
    canvas.drawRRect(shape, Paint()..color = color.withValues(alpha: 0.10 * (1 - t)));
    canvas.drawRRect(
      shape,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..color = Color.lerp(color.withValues(alpha: 0.75), color, t)!,
    );
    if (t == 0) return;
    canvas.save();
    canvas.clipRRect(shape);
    canvas.drawCircle(rect.center, rect.width * 0.75 * t, Paint()..color = color);
    canvas.restore();

    final tick = Path()
      ..moveTo(size.width * 0.29, size.height * 0.52)
      ..lineTo(size.width * 0.44, size.height * 0.67)
      ..lineTo(size.width * 0.72, size.height * 0.36);
    final metric = tick.computeMetrics().first;
    canvas.drawPath(
      metric.extractPath(0, metric.length * Curves.easeOut.transform(t)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = size.width * 0.1
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = const Color(0xFFFFFFFF),
    );
  }

  @override
  bool shouldRepaint(_CheckPainter old) =>
      old.t != t || old.color != color || old.colors != colors;
}

class VChip extends StatelessWidget {
  const VChip({
    super.key,
    required this.label,
    this.onTap,
    this.selected = false,
    this.icon,
    this.color,
    this.onRemove,
    this.removeLabel,
  });

  final String label;
  final VoidCallback? onTap;
  final bool selected;
  final VIcon? icon;
  final Color? color;
  final VoidCallback? onRemove;
  final String? removeLabel;

  static const _height = 38.0;

  /// What a chip that can be pressed adds above and below for the finger. Rows
  /// of them need no gap in between.
  static const touchGap = (touchSize - _height) / 2;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tone = color ?? colors.aura.end;
    final ink = selected ? (color == null ? colors.accent : colors.ink) : colors.inkSoft;
    final height = context.roomy(_height);
    final chip = AnimatedContainer(
      duration: Motion.base,
      curve: Motion.ease,
      height: height,
      padding: EdgeInsetsDirectional.only(
        start: icon == null ? 15 : 11,
        end: onRemove == null ? 15 : 0,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(height / 2),
        color: selected ? tone.withValues(alpha: colors.isDark ? 0.24 : 0.16) : colors.glass,
        border: Border.all(color: selected ? tone.withValues(alpha: 0.65) : colors.hairline),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            VIconView(icon!, size: 16, color: ink),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: FitText(label, smallest: 11, style: context.text.label.copyWith(color: ink)),
          ),
          if (onRemove != null)
            Pressable(
              onTap: onRemove,
              semanticLabel: removeLabel ?? label,
              excludeChildSemantics: true,
              child: SizedBox(
                width: 38,
                height: height,
                child: Center(child: VIconView(VIcon.close, size: 14, color: ink)),
              ),
            ),
        ],
      ),
    );
    if (onTap == null && onRemove == null) return chip;
    final padded = Padding(
      padding: const EdgeInsets.symmetric(vertical: touchGap),
      child: chip,
    );
    if (onTap == null) return padded;
    return Pressable(onTap: onTap, selected: selected, radius: height / 2, child: padded);
  }
}

/// A row of chips that scrolls sideways and runs to the screen edge.
class ChipRail extends StatelessWidget {
  const ChipRail({super.key, required this.children, this.padding = Space.gutter});

  final List<Widget> children;
  final double padding;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: context.roomy(VChip._height) + 2 * VChip.touchGap,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: padding),
      itemCount: children.length,
      separatorBuilder: (_, _) => const SizedBox(width: 8),
      itemBuilder: (_, index) => children[index],
    ),
  );
}

class Segment<T> {
  const Segment(this.value, this.label);
  final T value;
  final String label;
}

/// Equal segments with a pane of glass gliding under the selected one.
class SegmentedGlass<T> extends StatelessWidget {
  const SegmentedGlass({
    super.key,
    required this.segments,
    required this.value,
    required this.onChanged,
  });

  final List<Segment<T>> segments;
  final T value;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final index = segments.indexWhere((s) => s.value == value);
    final height = context.roomy(touchSize);
    return GlassPanel(
      radius: height / 2,
      shadow: false,
      padding: EdgeInsets.zero,
      child: SizedBox(
        height: height,
        child: Stack(
          children: [
            if (index >= 0)
              Padding(
                padding: const EdgeInsets.all(4),
                child: AnimatedAlign(
                  duration: Motion.base,
                  curve: Motion.ease,
                  alignment: AlignmentDirectional(
                    segments.length == 1 ? 0 : -1 + 2 * index / (segments.length - 1),
                    0,
                  ),
                  child: FractionallySizedBox(
                    widthFactor: 1 / segments.length,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(height / 2 - 4),
                        color: colors.isDark ? colors.glassStrong : const Color(0xFFFFFFFF),
                        boxShadow: [
                          BoxShadow(
                            color: colors.shadow.withValues(alpha: colors.shadow.a * 0.6),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const SizedBox.expand(),
                    ),
                  ),
                ),
              ),
            Row(
              children: [
                for (final segment in segments)
                  Expanded(
                    child: Pressable(
                      onTap: () => onChanged(segment.value),
                      selected: segment.value == value,
                      radius: height / 2,
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: segments.length > 3 ? 3 : 6,
                          ),
                          child: AnimatedDefaultTextStyle(
                            duration: Motion.base,
                            style: segment.value == value
                                ? context.text.label
                                : context.text.labelSoft,
                            child: FitText(segment.label),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class VStepper extends StatelessWidget {
  const VStepper({
    super.key,
    required this.value,
    required this.onChanged,
    required this.decreaseLabel,
    required this.increaseLabel,
    this.min = 1,
    this.max = 99,
    this.step = 1,
    this.stepAt,
    this.format,
  });

  final int value;
  final ValueChanged<int> onChanged;
  final String decreaseLabel;
  final String increaseLabel;
  final int min;
  final int max;
  final int step;

  /// The step upwards from a value, where it is not always [step].
  final int Function(int value)? stepAt;
  final String Function(int value)? format;

  @override
  Widget build(BuildContext context) {
    Widget side(VIcon icon, String label, int target) {
      final enabled = target >= min && target <= max;
      return Pressable(
        onTap: enabled ? () => onChanged(target) : null,
        semanticLabel: label,
        excludeChildSemantics: true,
        scale: 0.88,
        child: AnimatedOpacity(
          duration: Motion.quick,
          opacity: enabled ? 1 : 0.35,
          child: SizedBox.square(
            dimension: touchSize,
            child: Center(child: VIconView(icon, size: 18)),
          ),
        ),
      );
    }

    return GlassPanel(
      radius: touchSize / 2,
      padding: EdgeInsets.zero,
      shadow: false,
      strong: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          side(VIcon.minus, decreaseLabel, value - (stepAt?.call(value - 1) ?? step)),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 40),
            child: Text(
              format?.call(value) ?? '$value',
              textAlign: TextAlign.center,
              style: context.text.label.copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          side(VIcon.plus, increaseLabel, value + (stepAt?.call(value) ?? step)),
        ],
      ),
    );
  }
}
