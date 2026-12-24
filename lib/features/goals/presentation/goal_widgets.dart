import 'package:flutter/widgets.dart';

import '../../../core/domain/day.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/progress.dart';
import '../domain/goal.dart';

/// "3 of 5 milestones", "12 of 21 km" and so on.
String goalProgressLabel(Formats fmt, GoalItem item) {
  final l10n = fmt.l10n;
  switch (item.goal.tracking) {
    case GoalTracking.milestones:
      return l10n.goalsMilestonesProgress(
        '${item.milestones.where((m) => m.isDone).length}',
        '${item.milestones.length}',
      );
    case GoalTracking.tasks:
      return l10n.goalsTasksProgress('${item.tasksDone}', '${item.tasksTotal}');
    case GoalTracking.habits:
      return l10n.goalsHabitsProgress(
        fmt.number(item.habitDays()),
        fmt.number(item.goal.targetValue ?? 0),
      );
    case GoalTracking.value:
      final unit = item.goal.unit;
      final target = item.goal.targetValue ?? 0;
      final goal = '${fmt.number(target)}${unit.isEmpty ? '' : ' $unit'}';
      final now = fmt.number(item.currentValue);
      return item.startValue > target
          ? l10n.goalsValueFalling(now, goal)
          : l10n.goalsValueProgress(now, goal);
  }
}

/// Time left as text, or null for goals without a target date.
({String text, bool late})? goalDeadline(Formats fmt, Goal goal, Day today) {
  if (goal.isCompleted) {
    return (
      text: fmt.l10n.goalsCompletedOn(fmt.relative(goal.completedDay!, today)),
      late: false,
    );
  }
  final end = goal.endDay;
  if (end == null) return null;
  final left = end.difference(today);
  return left >= 0
      ? (text: fmt.l10n.goalsDaysLeft(left), late: false)
      : (text: fmt.l10n.goalsDaysOver(-left), late: true);
}

class GoalRing extends StatelessWidget {
  const GoalRing({super.key, required this.item, this.size = 66});

  final GoalItem item;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final color = colors.hue(item.goal.hue);
    return ProgressRing(
      value: item.progress,
      size: size,
      stroke: size * 0.1,
      colors: (Color.lerp(color, const Color(0xFFFFFFFF), 0.28)!, color),
      child: Text(
        context.fmt.percent(item.progress),
        textScaler: MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.1),
        style: context.text.figure.copyWith(fontSize: size * 0.22),
      ),
    );
  }
}
