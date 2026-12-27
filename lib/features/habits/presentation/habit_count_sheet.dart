import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/progress.dart';
import 'habit_labels.dart';

/// How often a habit was done on [day], to correct it in both directions.
Future<void> showHabitCount(BuildContext context, {required int habitId, required Day day}) =>
    showVSheet<void>(
      context,
      builder: (context) => _HabitCountSheet(habitId: habitId, day: day),
    );

class _HabitCountSheet extends ConsumerWidget {
  const _HabitCountSheet({required this.habitId, required this.day});

  final int habitId;
  final Day day;

  /// The amounts that can be added at once, the smallest first.
  static List<int> stepsFor(int target) => switch (target) {
    <= 12 => const [1],
    <= 100 => const [1, 5, 10],
    <= 1000 => const [10, 50, 100],
    _ => const [50, 100, 500],
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final progress = ref
        .watch(snapshotProvider)
        .value
        ?.habitProgress
        .where((h) => h.habit.id == habitId)
        .firstOrNull;
    if (progress == null) return const SizedBox.shrink();
    final count = progress.countOn(day);
    final target = progress.targetOn(day);
    final steps = stepsFor(target);
    final color = context.colors.hue(progress.habit.hue);

    final repository = ref.read(habitRepositoryProvider);
    void set(int count) {
      HapticFeedback.selectionClick();
      repository.setCount(habitId, day, count);
    }

    void add(int amount) {
      HapticFeedback.selectionClick();
      repository.addCount(habitId, day, amount);
    }

    return VSheet(
      title: progress.habit.name,
      footer: VButton(
        label: l10n.commonDone,
        expand: true,
        onTap: () => Navigator.of(context).pop(),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            fmt.relative(day, ref.watch(todayProvider)),
            textAlign: TextAlign.center,
            style: context.text.labelSoft,
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              IconOrb(
                icon: VIcon.minus,
                label: l10n.commonDecrease,
                size: 54,
                onTap: count == 0 ? null : () => add(-steps.first),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Semantics(
                  liveRegion: true,
                  child: FitText(
                    countLabel(progress, day),
                    textAlign: TextAlign.center,
                    style: context.text.title,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              IconOrb(
                icon: VIcon.plus,
                label: l10n.commonIncrease,
                size: 54,
                onTap: () => add(steps.first),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ProgressBar(value: (count / target).clamp(0, 1).toDouble(), color: color),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            children: [
              for (final step in steps.skip(1))
                VChip(label: '+${fmt.number(step)}', onTap: () => add(step)),
              if (count < target)
                VChip(
                  label: l10n.habitsReachTarget,
                  icon: VIcon.check,
                  onTap: () => set(target),
                ),
              if (count > 0)
                VChip(label: l10n.commonClear, icon: VIcon.close, onTap: () => set(0)),
            ],
          ),
        ],
      ),
    );
  }
}
