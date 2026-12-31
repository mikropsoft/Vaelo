import 'package:flutter/widgets.dart';

import '../../../core/domain/hue.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/charts.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/progress.dart';
import '../../goals/domain/goal.dart';
import '../../journal/domain/journal.dart';
import '../../journal/presentation/mood_face.dart';
import '../domain/period_report.dart';
import 'stats_card.dart';

class TaskStats extends StatelessWidget {
  const TaskStats({super.key, required this.report});

  final PeriodReport report;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final perPart = report.isYear ? l10n.statsTasksDoneMonth : l10n.statsTasksDone;
    return StatsCard(
      title: l10n.statsTasks,
      figure: fmt.percent(report.taskRate!),
      children: [
        const SizedBox(height: 4),
        Text(
          '${l10n.statsTaskRate}  ·  ${l10n.statsDoneOf('${report.plannedDone}', '${report.plannedTasks.length}')}',
          style: context.text.caption,
        ),
        const SizedBox(height: 12),
        ProgressBar(value: report.taskRate!, semanticLabel: l10n.statsTaskRate),
        if (report.range.length > 1) ...[
          const SizedBox(height: 22),
          Text(perPart, style: context.text.labelSoft),
          const SizedBox(height: 14),
          BarChart(
            height: 140,
            points: statsPoints(fmt, report, (part) => part.completedTasks.length.toDouble()),
            format: (v) => fmt.number(v.round()),
            semanticLabel: perPart,
          ),
        ],
      ],
    );
  }
}

class HabitStats extends StatelessWidget {
  const HabitStats({super.key, required this.report});

  final PeriodReport report;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final colors = context.colors;
    return StatsCard(
      title: l10n.statsHabits,
      figure: fmt.percent(report.habitRate!),
      children: [
        const SizedBox(height: 4),
        Text(
          '${l10n.statsHabitRate}  ·  ${l10n.statsHabitDone('${report.habits.done}', '${report.habits.expected}')}',
          style: context.text.caption,
        ),
        for (final habit in report.data.habitProgress)
          if (report.habitTally(habit) case final tally when tally.expected > 0)
            Padding(
              padding: const EdgeInsets.only(top: 13),
              child: Row(
                children: [
                  VIconView(
                    VIcon.parse(habit.habit.icon),
                    size: 18,
                    color: colors.hue(habit.habit.hue),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FitText.words(
                      habit.habit.name,
                      maxLines: 3,
                      style: context.text.label,
                    ),
                  ),
                  SizedBox(
                    width: 96,
                    child: ProgressBar(
                      value: tally.rate!,
                      color: colors.hue(habit.habit.hue),
                      semanticLabel: habit.habit.name,
                    ),
                  ),
                  SizedBox(
                    width: 48,
                    child: FitText(
                      fmt.percent(tally.rate!),
                      textAlign: TextAlign.end,
                      style: context.text.caption,
                    ),
                  ),
                ],
              ),
            ),
      ],
    );
  }
}

class FocusStats extends StatelessWidget {
  const FocusStats({super.key, required this.report});

  final PeriodReport report;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    return StatsCard(
      title: l10n.statsFocus,
      figure: fmt.duration(report.focusMinutes),
      children: [
        const SizedBox(height: 4),
        Text(l10n.focusSessions(report.focusSessions), style: context.text.caption),
        if (report.range.length > 1) ...[
          const SizedBox(height: 20),
          BarChart(
            height: 150,
            color: context.colors.hue(Hue.iris),
            points: statsPoints(fmt, report, (part) => part.focusMinutes.toDouble()),
            goal: report.isYear
                ? null
                : ChartGoal(
                    report.data.focusPlan.dailyGoalMinutes.toDouble(),
                    l10n.focusGoalLine,
                  ),
            format: (v) => fmt.duration(v.round()),
            axisFormat: (v) => fmt.number(v.round()),
            semanticLabel: report.isYear ? l10n.statsFocusPerMonth : l10n.statsFocusPerDay,
          ),
        ],
      ],
    );
  }
}

class GoalStats extends StatelessWidget {
  const GoalStats({super.key, required this.report});

  final PeriodReport report;

  @override
  Widget build(BuildContext context) {
    final fmt = context.fmt;
    return StatsCard(
      title: context.l10n.statsGoals,
      children: [
        for (final GoalMovement(:GoalItem item, :after, :change) in report.goals)
          if (!item.goal.isCompleted || change > 0)
            Padding(
              padding: const EdgeInsets.only(top: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: FitText.words(
                          item.goal.title,
                          maxLines: 2,
                          style: context.text.label,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        [
                          fmt.percent(after),
                          if (change > 0) fmt.percentGain(change),
                        ].join('  '),
                        style: context.text.caption,
                      ),
                    ],
                  ),
                  const SizedBox(height: 7),
                  ProgressBar(
                    value: after,
                    color: context.colors.hue(item.goal.hue),
                    semanticLabel: item.goal.title,
                  ),
                ],
              ),
            ),
      ],
    );
  }
}

class MoneyStats extends StatelessWidget {
  const MoneyStats({super.key, required this.report, required this.showsRange});

  final PeriodReport report;

  /// Whether it may cover other days than the rest of the page.
  final bool showsRange;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final finance = report.finance;
    final perPart = report.isYear ? l10n.financeTrend : l10n.statsMoneyPerDay;
    Widget figure(String label, int amount) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FitText(label, style: context.text.caption),
          FitText(fmt.money(amount), style: context.text.bodyStrong),
        ],
      ),
    );
    return StatsCard(
      title: l10n.statsMoney,
      children: [
        if (showsRange && !report.data.moneyMonths.isCalendar)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(fmt.range(report.range), style: context.text.caption),
          ),
        const SizedBox(height: 12),
        Row(
          spacing: 8,
          children: [
            figure(l10n.financeIncomes, finance.income),
            figure(l10n.financeExpenses, finance.expense),
            figure(l10n.reviewMoneyNet, finance.net),
          ],
        ),
        if (report.range.length > 1 && finance.expense > 0) ...[
          const SizedBox(height: 22),
          Text(perPart, style: context.text.labelSoft),
          const SizedBox(height: 14),
          BarChart(
            height: 140,
            color: context.colors.hue(Hue.leaf),
            points: statsPoints(fmt, report, (part) => part.finance.expense.toDouble()),
            format: (v) => fmt.money(v.round()),
            axisFormat: (v) => fmt.compactMoney(v.round()),
            semanticLabel: perPart,
          ),
        ],
      ],
    );
  }
}

class MoodStats extends StatelessWidget {
  const MoodStats({super.key, required this.report});

  final PeriodReport report;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final average = Mood.values[report.mood!.round() - 1];
    final counts = {
      for (final mood in Mood.values)
        mood: report.journal.where((j) => j.entry.mood == mood).length,
    };
    final total = counts.values.fold(0, (a, b) => a + b);
    return StatsCard(
      title: l10n.statsMood,
      figure: moodLabel(l10n, average),
      children: [
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (final MapEntry(key: mood, value: count) in counts.entries)
              Expanded(
                child: Column(
                  children: [
                    MoodFace(mood: mood, size: 38, faded: count == 0),
                    const SizedBox(height: 8),
                    FitText(context.fmt.percent(count / total), style: context.text.caption),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}
