import 'package:collection/collection.dart';

import '../../../core/domain/day.dart';
import '../../../core/l10n/l10n.dart';
import '../domain/habit.dart';
import '../domain/habit_math.dart';

String scheduleLabel(Formats fmt, HabitSchedule schedule) {
  final l10n = fmt.l10n;
  switch (schedule.cadence) {
    case HabitCadence.daily:
      return l10n.habitsLabelDaily;
    case HabitCadence.perWeek:
      return l10n.habitsLabelPerWeek(schedule.amount);
    case HabitCadence.interval:
      return schedule.amount == 1
          ? l10n.habitsLabelDaily
          : l10n.habitsLabelInterval(schedule.amount);
    case HabitCadence.weekdays:
      const same = SetEquality<int>();
      if (schedule.weekdays.length == 7) return l10n.habitsLabelDaily;
      if (same.equals(schedule.weekdays, const {6, 7})) return l10n.habitsLabelWeekend;
      if (same.equals(schedule.weekdays, const {1, 2, 3, 4, 5})) {
        return l10n.habitsLabelWorkdays;
      }
      return fmt.weekdays
          .where(schedule.weekdays.contains)
          .map(fmt.weekdayName)
          .join(fmt.comma);
  }
}

/// "5/8 glasses"
String countLabel(HabitProgress progress, Day day) => [
  '${progress.countOn(day)}/${progress.targetOn(day)}',
  progress.habit.unit,
].where((part) => part.isNotEmpty).join(' ');

String streakLabel(AppLocalizations l10n, HabitSchedule schedule, int streak) =>
    schedule.isFlexible ? l10n.habitsStreakWeeks(streak) : l10n.habitsStreakDays(streak);
