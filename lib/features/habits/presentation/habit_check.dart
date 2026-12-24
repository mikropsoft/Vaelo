import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/pressable.dart';
import '../../../core/widgets/progress.dart';
import '../domain/habit_math.dart';

/// The habit's icon inside a ring. Each tap adds one until the target is met;
/// tapping a finished habit clears the day.
class HabitCheck extends ConsumerWidget {
  const HabitCheck({super.key, required this.progress, required this.day, this.size = 52});

  final HabitProgress progress;
  final Day day;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final l10n = context.l10n;
    final habit = progress.habit;
    final count = progress.countOn(day);
    final target = progress.targetOn(day);
    final done = progress.isDoneOn(day);
    final color = colors.hue(habit.hue);

    return Pressable(
      haptic: false,
      scale: 0.88,
      excludeChildSemantics: true,
      semanticLabel: done
          ? l10n.habitsUnmark(habit.name)
          : target > 1
          ? l10n.habitsMarkCount(habit.name, '$count', '$target')
          : l10n.habitsMark(habit.name),
      onTap: () {
        done ? HapticFeedback.selectionClick() : HapticFeedback.mediumImpact();
        ref.read(habitRepositoryProvider).setCount(habit.id, day, done ? 0 : count + 1);
      },
      radius: touchSize / 2,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: touchSize, minHeight: touchSize),
        child: Stack(
          alignment: Alignment.center,
          children: [
            ProgressRing(
              value: count / target,
              size: size,
              stroke: 3.6,
              colors: (color, color),
            ),
            AnimatedContainer(
              duration: Motion.base,
              curve: Motion.ease,
              width: size - 12,
              height: size - 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: done ? color : color.withValues(alpha: 0.16),
              ),
              child: Center(
                child: AnimatedSwitcher(
                  duration: Motion.base,
                  transitionBuilder: (child, animation) =>
                      ScaleTransition(scale: animation, child: child),
                  child: VIconView(
                    key: ValueKey(done),
                    done ? VIcon.check : VIcon.parse(habit.icon),
                    size: size * 0.4,
                    color: done ? const Color(0xFFFFFFFF) : colors.hueInk(habit.hue),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
