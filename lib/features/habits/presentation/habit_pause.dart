import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/pickers.dart';
import '../domain/habit.dart';
import '../domain/habit_math.dart';

String pauseLabel(Formats fmt, HabitPause pause) => switch (pause.untilDay) {
  null => fmt.l10n.subsPaused,
  final day => fmt.l10n.habitsPausedUntil(fmt.shortDate(day)),
};

enum _Break { today, week, twoWeeks, date, open }

/// Pauses a habit without losing its streak, or brings it back.
class HabitPauseRow extends ConsumerWidget {
  const HabitPauseRow({super.key, required this.progress});

  final HabitProgress progress;

  Future<void> _pause(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final today = ref.read(todayProvider);
    final picked = await pickOption<_Break>(
      context,
      title: l10n.habitsPauseTitle,
      options: [
        PickOption(_Break.today, l10n.dayToday, icon: VIcon.skip),
        PickOption(_Break.week, l10n.habitsStreakWeeks(1), icon: VIcon.pause),
        PickOption(_Break.twoWeeks, l10n.habitsStreakWeeks(2), icon: VIcon.pause),
        PickOption(_Break.date, l10n.pickerDate, icon: VIcon.calendar),
        PickOption(_Break.open, l10n.habitsPauseOpen, icon: VIcon.repeat),
      ],
    );
    if (picked == null || !context.mounted) return;
    final Day? until;
    switch (picked.value!) {
      case _Break.today:
        until = today;
      case _Break.week:
        until = today.addDays(6);
      case _Break.twoWeeks:
        until = today.addDays(13);
      case _Break.open:
        until = null;
      case _Break.date:
        final day = await pickDay(context, today: today, initial: null, first: today);
        if (day?.value == null) return;
        until = day!.value;
    }
    await ref.read(habitRepositoryProvider).pause(progress.habit.id, until: until);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final pause = progress.pauseOn(ref.watch(todayProvider));
    if (pause == null) {
      return FormRow(
        icon: VIcon.pause,
        label: l10n.subsPause,
        detail: l10n.habitsPauseDetail,
        onTap: () => _pause(context, ref),
      );
    }
    return FormRow(
      icon: VIcon.play,
      label: l10n.subsResume,
      value: pauseLabel(context.fmt, pause),
      onTap: () => ref.read(habitRepositoryProvider).resume(progress.habit.id),
    );
  }
}
