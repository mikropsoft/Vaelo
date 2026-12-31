import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/data_snapshot.dart';
import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/period_switcher.dart';
import '../../../core/widgets/states.dart';
import '../domain/period_report.dart';
import '../domain/year_summary.dart';
import 'module_stats.dart';
import 'overall_stats.dart';
import 'stats_span.dart';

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
              if (range.contains(today)) _anchor = today;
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
          child: PeriodSwitcher(
            title: _title(fmt, range, today),
            previousLabel: l10n.statsPrevious,
            nextLabel: l10n.statsNext,
            canAdvance: canAdvance,
            onStep: (step) => setState(() => _anchor = _span.step(_anchor, step)),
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
      ScoreCard(report: report, before: before),
      if (_span == StatsSpan.year && !report.isEmpty) YearCard(year: YearSummary(report)),
      GrowthCard(data: data, span: _span, anchor: _anchor),
      if (report.isEmpty)
        EmptyState(icon: VIcon.chart, title: l10n.statsNoData, message: l10n.statsNoDataMessage)
      else ...[
        if (report.plannedTasks.isNotEmpty) TaskStats(report: report),
        if (report.habits.expected > 0) HabitStats(report: report),
        if (report.focusSeconds > 0) FocusStats(report: report),
      ],
      if (report.goals.any((g) => !g.item.goal.isCompleted || g.change > 0))
        GoalStats(report: report),
      if (money.finance.entries.isNotEmpty)
        MoneyStats(report: money, showsRange: _span == StatsSpan.month),
      if (report.mood != null) MoodStats(report: report),
    ];
    return [
      for (final (i, card) in cards.indexed)
        Entrance(key: ValueKey((_span, card.runtimeType)), index: i, child: card),
    ];
  }
}
