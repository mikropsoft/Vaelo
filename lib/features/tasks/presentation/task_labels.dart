import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';
import '../../../core/domain/recurrence.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../domain/day_words.dart';
import '../domain/repeat_words.dart';
import '../domain/task.dart';
import '../domain/task_filters.dart';

String priorityLabel(AppLocalizations l10n, TaskPriority priority) => switch (priority) {
  TaskPriority.none => l10n.tasksPriorityNone,
  TaskPriority.low => l10n.tasksPriorityLow,
  TaskPriority.medium => l10n.tasksPriorityMedium,
  TaskPriority.high => l10n.tasksPriorityHigh,
};

String taskOrderLabel(AppLocalizations l10n, TaskOrder order) => switch (order) {
  TaskOrder.own => l10n.tasksSortOwn,
  TaskOrder.due => l10n.tasksSortDue,
  TaskOrder.priority => l10n.tasksSortPriority,
  TaskOrder.title => l10n.tasksSortTitle,
  TaskOrder.newest => l10n.tasksSortNewest,
};

Color priorityColor(VaeloColors colors, TaskPriority priority) => switch (priority) {
  TaskPriority.none => colors.inkFaint,
  TaskPriority.low => colors.hueInk(Hue.sky),
  TaskPriority.medium => colors.warning,
  TaskPriority.high => colors.danger,
};

/// "second Tuesday". Some languages change the number with the weekday.
String monthWeekdayLabel(Formats fmt, MonthWeekday day) => fmt.l10n.tasksRepeatNth(
  switch (day.nth) {
    1 => 'first',
    2 => 'second',
    3 => 'third',
    4 => 'fourth',
    _ => 'last',
  },
  const ['mon', 'tue', 'wed', 'thu', 'fri', 'sat', 'sun'][day.weekday - 1],
  fmt.plainWeekday(day.weekday),
);

/// The words for days in the language of the user.
final dayWordsProvider = Provider((ref) {
  final fmt = ref.watch(formatsProvider);
  return DayWords.parse(
    fmt.l10n.tasksQuickDays,
    months: fmt.monthNames,
    pattern: fmt.numericDatePattern,
  );
});

final repeatWordsProvider = Provider(
  (ref) => RepeatWords.parse(ref.watch(formatsProvider).l10n.tasksQuickRepeats),
);

/// When a repeating task ends.
String repeatEndLabel(Formats fmt, {Day? until, int? times}) => switch ((until, times)) {
  (final until?, _) => fmt.date(until),
  (_, final times?) => fmt.l10n.tasksRepeatTimes(times),
  _ => fmt.l10n.goalsFieldNoEnd,
};

String recurrenceLabel(Formats fmt, Recurrence? recurrence) {
  final l10n = fmt.l10n;
  if (recurrence == null) return l10n.tasksRepeatNever;
  final every = recurrence.interval;
  // "Every day" has a text of its own: many languages count 21 like 1.
  final rule = switch (recurrence.unit) {
    RecurrenceUnit.daily => every == 1 ? l10n.tasksRepeatDaily : l10n.tasksRepeatDays(every),
    RecurrenceUnit.weekly => every == 1 ? l10n.tasksRepeatWeekly : l10n.tasksRepeatWeeks(every),
    RecurrenceUnit.monthly =>
      every == 1 ? l10n.tasksRepeatMonthly : l10n.tasksRepeatMonths(every),
    RecurrenceUnit.yearly => every == 1 ? l10n.tasksRepeatYearly : l10n.tasksRepeatYears(every),
  };
  if (recurrence.afterDone) return '$rule${fmt.comma}${l10n.tasksRepeatFromDone}';
  if (recurrence.monthWeekday case final weekday?) {
    return '$rule${fmt.comma}${monthWeekdayLabel(fmt, weekday)}';
  }
  if (recurrence.weekdays.isEmpty) return rule;
  final days = fmt.weekdays
      .where(recurrence.weekdays.contains)
      .map(fmt.weekdayName)
      .join(fmt.comma);
  return l10n.tasksRepeatOnDays(rule, days);
}
