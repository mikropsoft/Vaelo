import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/charts.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/progress.dart';
import '../../../core/widgets/states.dart';
import '../../goals/domain/goal.dart';
import '../../journal/domain/journal.dart';
import '../../journal/presentation/mood_face.dart';
import '../domain/data_snapshot.dart';
import '../domain/period_report.dart';
import '../domain/year_summary.dart';

enum StatsSpan {
  day,
  week,
  month,
  year;

  DayRange around(Day day, Formats fmt) => switch (this) {
    StatsSpan.day => DayRange.single(day),
    StatsSpan.week => fmt.week(day),
    StatsSpan.month => DayRange.month(day),
    StatsSpan.year => DayRange(Day(day.year, 1, 1), Day(day.year, 12, 31)),
  };

  Day step(Day day, int by) => switch (this) {
    StatsSpan.day => day.addDays(by),
    StatsSpan.week => day.addDays(7 * by),
    StatsSpan.month => day.startOfMonth.addMonths(by),
    StatsSpan.year => day.startOfMonth.addMonths(12 * by),
  };
}

class StatisticsPage extends ConsumerStatefulWidget {
  const StatisticsPage({super.key});

  @override
  ConsumerState<StatisticsPage> createState() => _StatisticsPageState();
}

class _StatisticsPageState extends ConsumerState<StatisticsPage> {
  StatsSpan _span = StatsSpan.week;
  late Day _anchor = ref.read(todayProvider);

  String _title(Formats fmt, DayRange range, Day today) => switch (_span) {
    StatsSpan.day => fmt.relative(range.start, today),
    StatsSpan.week => fmt.range(range),
    StatsSpan.month => fmt.monthYear(range.start),
    StatsSpan.year => fmt.year(range.start),
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final today = ref.watch(todayProvider);
    final snapshot = ref.watch(snapshotProvider);
    final range = _span.around(_anchor, fmt);
    final canAdvance = !_span.around(_span.step(_anchor, 1), fmt).start.isAfter(today);
    return VPage(
      title: l10n.statsTitle,
      wide: true,
      slivers: [
        PageBox(
          top: 4,
          slim: true,
          child: SegmentedGlass(
            value: _span,
            onChanged: (span) => setState(() {
              _span = span;
              _anchor = today;
            }),
            segments: [
              Segment(StatsSpan.day, l10n.statsDay),
              Segment(StatsSpan.week, l10n.statsWeek),
              Segment(StatsSpan.month, l10n.statsMonth),
              Segment(StatsSpan.year, l10n.statsYear),
            ],
          ),
        ),
        PageBox(
          top: 12,
          slim: true,
          child: Row(
            children: [
              IconOrb(
                icon: VIcon.back,
                label: l10n.statsPrevious,
                size: 42,
                onTap: () => setState(() => _anchor = _span.step(_anchor, -1)),
              ),
              Expanded(
                child: Text(
                  _title(fmt, range, today),
                  textAlign: TextAlign.center,
                  style: context.text.heading,
                ),
              ),
              Opacity(
                opacity: canAdvance ? 1 : 0.35,
                child: IconOrb(
                  icon: VIcon.forward,
                  label: l10n.statsNext,
                  size: 42,
                  onTap: canAdvance
                      ? () => setState(() => _anchor = _span.step(_anchor, 1))
                      : null,
                ),
              ),
            ],
          ),
        ),
        if (snapshot.value case final data?)
          PageCards(children: _cards(context, data, range))
        else
          PageBox(
            top: 14,
            child: AsyncBody(value: snapshot, builder: (_, _) => const SizedBox.shrink()),
          ),
      ],
    );
  }

  List<Widget> _cards(BuildContext context, DataSnapshot data, DayRange range) {
    final l10n = context.l10n;
    final report = PeriodReport(data, range);
    final before = PeriodReport(data, _span.around(_span.step(_anchor, -1), context.fmt));
    // The month of a salary may begin on any day. The latest one is that of
    // the page about money, and every step back takes the one before.
    final behind = (_anchor.year - data.today.year) * 12 + _anchor.month - data.today.month;
    final months = data.moneyMonths;
    final money = _span == StatsSpan.month
        ? PeriodReport(data, months.of(months.monthOf(data.today).addMonths(behind)))
        : report;
    final cards = <Widget>[
      _ScoreCard(report: report, before: before),
      if (_span == StatsSpan.year && !report.isEmpty) _YearCard(year: YearSummary(report)),
      _Growth(data: data, span: _span, anchor: _anchor),
      if (report.isEmpty)
        EmptyState(icon: VIcon.chart, title: l10n.statsNoData, message: l10n.statsNoDataMessage)
      else ...[
        if (report.plannedTasks.isNotEmpty) _TasksCard(report: report),
        if (report.habits.expected > 0) _HabitsCard(report: report),
        if (report.focusSeconds > 0) _FocusCard(report: report),
      ],
      if (report.goals.any((g) => !g.item.goal.isCompleted || g.change > 0))
        _GoalsCard(report: report),
      if (money.finance.entries.isNotEmpty)
        _MoneyCard(report: money, showsRange: _span == StatsSpan.month),
      if (report.mood != null) _MoodCard(report: report),
    ];
    return [
      for (final (i, card) in cards.indexed)
        Entrance(key: ValueKey((_span, card.runtimeType)), index: i, child: card),
    ];
  }
}

extension on PeriodReport {
  /// Longer than any month, so that its charts go by month.
  bool get isYear => range.length > 31;
}

/// Values per day of the report's range, or per month of a year. Labels are
/// thinned for months.
List<ChartPoint> _points(
  Formats fmt,
  PeriodReport report,
  double Function(PeriodReport part) value,
) {
  if (report.isYear) {
    return [
      for (final month in YearSummary(report).months)
        ChartPoint(
          fmt.narrowMonth(month.range.start),
          value(month),
          detail: fmt.monthYear(month.range.start),
        ),
    ];
  }
  final long = report.range.length > 7;
  return [
    for (final day in report.range.days)
      ChartPoint(
        long ? (day.day % 7 == 1 ? '${day.day}' : '') : fmt.shortWeekday(day),
        value(report.on(day)),
        detail: fmt.weekdayDate(day),
      ),
  ];
}

class _Card extends StatelessWidget {
  const _Card({required this.title, this.figure, required this.children});

  final String title;
  final String? figure;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => GlassPanel(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SplitRow(
          start: FitText(title, maxLines: null, style: context.text.heading),
          end: figure == null
              ? null
              : Text(figure!, style: context.text.figure.copyWith(fontSize: 20)),
        ),
        ...children,
      ],
    ),
  );
}

class _ScoreCard extends StatelessWidget {
  const _ScoreCard({required this.report, required this.before});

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
class _YearCard extends StatelessWidget {
  const _YearCard({required this.year});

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
    return _Card(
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

class _Growth extends StatelessWidget {
  const _Growth({required this.data, required this.span, required this.anchor});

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
    return _Card(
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

class _TasksCard extends StatelessWidget {
  const _TasksCard({required this.report});

  final PeriodReport report;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final perPart = report.isYear ? l10n.statsTasksDoneMonth : l10n.statsTasksDone;
    return _Card(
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
            points: _points(fmt, report, (part) => part.completedTasks.length.toDouble()),
            format: (v) => fmt.number(v.round()),
            semanticLabel: perPart,
          ),
        ],
      ],
    );
  }
}

class _HabitsCard extends StatelessWidget {
  const _HabitsCard({required this.report});

  final PeriodReport report;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final colors = context.colors;
    return _Card(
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

class _FocusCard extends StatelessWidget {
  const _FocusCard({required this.report});

  final PeriodReport report;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    return _Card(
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
            points: _points(fmt, report, (part) => part.focusMinutes.toDouble()),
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

class _GoalsCard extends StatelessWidget {
  const _GoalsCard({required this.report});

  final PeriodReport report;

  @override
  Widget build(BuildContext context) {
    final fmt = context.fmt;
    return _Card(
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

class _MoneyCard extends StatelessWidget {
  const _MoneyCard({required this.report, required this.showsRange});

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
    return _Card(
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
            points: _points(fmt, report, (part) => part.finance.expense.toDouble()),
            format: (v) => fmt.money(v.round()),
            axisFormat: (v) => fmt.compactMoney(v.round()),
            semanticLabel: perPart,
          ),
        ],
      ],
    );
  }
}

class _MoodCard extends StatelessWidget {
  const _MoodCard({required this.report});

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
    return _Card(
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
