import 'package:flutter/widgets.dart';

import '../../../core/domain/data_snapshot.dart';
import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/charts.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/progress.dart';
import '../domain/period_report.dart';
import '../domain/year_summary.dart';
import 'stats_card.dart';
import 'stats_span.dart';

class ScoreCard extends StatelessWidget {
  const ScoreCard({super.key, required this.report, required this.before});

  final PeriodReport report;
  final PeriodReport before;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final score = report.score;
    final previous = before.score;
    final change = score == null || previous == null ? null : score - previous;
    return GlassPanel(
      strong: true,
      padding: const EdgeInsets.all(22),
      child: FigureRow(
        size: 112,
        figure: ProgressRing(
          value: (score ?? 0) / 100,
          size: 112,
          stroke: 11,
          semanticLabel: l10n.statsScore,
          child: Text(
            score == null ? '–' : context.fmt.number(score),
            style: context.text.display.copyWith(fontSize: 38),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FitText(l10n.statsScore, maxLines: null, style: context.text.heading),
            if (change != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(switch (change) {
                  0 => l10n.statsVersusSame,
                  > 0 => l10n.statsVersusUp('$change'),
                  _ => l10n.statsVersusDown('${-change}'),
                }, style: context.text.caption),
              ),
            const SizedBox(height: 4),
            LinkAction(
              label: l10n.statsScoreInfo,
              onTap: () => showVSheet<void>(
                context,
                builder: (context) => VSheet(
                  title: l10n.statsScore,
                  child: Text(l10n.statsScoreExplain, style: context.text.bodySoft),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The figures of a year and what stood out in it.
class YearCard extends StatelessWidget {
  const YearCard({super.key, required this.year});

  final YearSummary year;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final report = year.report;
    final figures = [
      (l10n.navTasks, fmt.number(report.completedTasks.length)),
      (l10n.habitsStatTotal, fmt.number(year.checkIns)),
      (l10n.moduleFocus, fmt.duration(report.focusMinutes)),
      (l10n.moduleGoals, fmt.number(year.goalsReached)),
      (l10n.moduleJournal, fmt.number(report.journal.length)),
      (l10n.moduleNotes, fmt.number(year.notesWritten)),
      (l10n.timelineBadges, fmt.number(year.badges)),
    ];
    Widget line(VIcon icon, String label, String value) => Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Row(
        children: [
          VIconView(icon, size: 19, color: context.colors.accent),
          const SizedBox(width: 11),
          Expanded(
            child: SplitRow(
              lineGap: 1,
              start: FitText(label, maxLines: null, style: context.text.labelSoft),
              end: FitText.words(value, maxLines: 2, style: context.text.label),
            ),
          ),
        ],
      ),
    );
    return StatsCard(
      title: l10n.statsYearTitle(fmt.year(report.range.start)),
      children: [
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, box) {
            const gap = 12.0;
            final columns = box.maxWidth < MediaQuery.textScalerOf(context).scale(250) ? 2 : 3;
            final width = (box.maxWidth - gap * (columns - 1)) / columns;
            return Wrap(
              spacing: gap,
              runSpacing: 16,
              children: [
                for (final (label, value) in figures)
                  SizedBox(
                    width: width - 0.01,
                    child: MergeSemantics(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FitText(
                            value,
                            style: context.text.figure.copyWith(
                              fontSize: 22,
                              color: context.colors.accent,
                            ),
                          ),
                          FitText(label, style: context.text.caption),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        if (year.bestMonth case final month?)
          line(VIcon.sun, l10n.statsYearBest, fmt.monthYear(month.range.start)),
        if (year.keptHabit case (:final habit, :final days)?)
          line(
            VIcon.parse(habit.icon),
            l10n.statsYearHabit,
            '${habit.name}  ·  ${l10n.habitsStreakDays(days)}',
          ),
      ],
    );
  }
}

class GrowthCard extends StatelessWidget {
  const GrowthCard({super.key, required this.data, required this.span, required this.anchor});

  final DataSnapshot data;
  final StatsSpan span;
  final Day anchor;

  @override
  Widget build(BuildContext context) {
    final fmt = context.fmt;
    final byMonth = span == StatsSpan.month || span == StatsSpan.year;
    final count = byMonth ? 6 : 8;
    final reports = span == StatsSpan.year
        ? [
            for (final month in YearSummary(
              PeriodReport(data, span.around(anchor, fmt)),
            ).months)
              if (!month.range.start.isAfter(data.today)) month,
          ]
        : [
            for (var i = count - 1; i >= 0; i--)
              PeriodReport(data, span.around(span.step(anchor, -i), fmt)),
          ];
    // Periods before the first use have no score and are not drawn as zero.
    final scored = reports.skipWhile((r) => r.score == null).toList();
    if (scored.length < 2) return const SizedBox.shrink();
    return StatsCard(
      title: context.l10n.statsGrowth,
      children: [
        const SizedBox(height: 22),
        LineChart(
          maxValue: 100,
          points: [
            for (final (i, report) in scored.indexed)
              ChartPoint(
                span == StatsSpan.year
                    ? fmt.narrowMonth(report.range.start)
                    : byMonth
                    ? fmt.shortMonth(report.range.start)
                    : i.isEven == scored.length.isOdd
                    ? fmt.shortDate(report.range.start)
                    : '',
                (report.score ?? 0).toDouble(),
                detail: byMonth ? fmt.monthYear(report.range.start) : fmt.range(report.range),
              ),
          ],
          format: (v) => context.l10n.statsPoints(fmt.number(v.round())),
          axisFormat: (v) => fmt.number(v.round()),
          semanticLabel: context.l10n.statsGrowth,
        ),
      ],
    );
  }
}
