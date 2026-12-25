import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/progress.dart';
import '../../../core/widgets/stat_tile.dart';
import '../../../core/widgets/states.dart';
import '../../journal/domain/journal.dart';
import '../../journal/presentation/mood_face.dart';
import '../../statistics/domain/data_snapshot.dart';
import '../../statistics/domain/period_report.dart';
import '../../tasks/domain/task.dart';
import 'intentions_card.dart';
import 'review_notes.dart';

class ReviewPage extends ConsumerStatefulWidget {
  const ReviewPage({super.key, this.week});

  final Day? week;

  @override
  ConsumerState<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends ConsumerState<ReviewPage> {
  late Day _day = widget.week ?? _defaultWeek();

  /// In its first two days people look back; later, at the week itself.
  Day _defaultWeek() {
    final today = ref.read(todayProvider);
    final week = ref.read(formatsProvider).week(today);
    return today.difference(week.start) <= 1 ? today.addDays(-7) : today;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final today = ref.watch(todayProvider);
    final snapshot = ref.watch(snapshotProvider);
    final week = fmt.week(_day);
    final canAdvance = today.isAfter(week.end);
    return VPage(
      title: l10n.reviewTitle,
      slivers: [
        PageBox(
          top: 2,
          child: Row(
            children: [
              IconOrb(
                icon: VIcon.back,
                label: l10n.calendarPreviousWeek,
                size: 42,
                onTap: () => setState(() => _day = _day.addDays(-7)),
              ),
              Expanded(
                child: Text(
                  fmt.range(week),
                  textAlign: TextAlign.center,
                  style: context.text.heading,
                ),
              ),
              Opacity(
                opacity: canAdvance ? 1 : 0.35,
                child: IconOrb(
                  icon: VIcon.forward,
                  label: l10n.calendarNextWeek,
                  size: 42,
                  onTap: canAdvance ? () => setState(() => _day = _day.addDays(7)) : null,
                ),
              ),
            ],
          ),
        ),
        if (snapshot.value case final data?)
          ..._content(context, data, week)
        else
          PageBox(
            top: 14,
            child: AsyncBody(value: snapshot, builder: (_, _) => const SizedBox.shrink()),
          ),
      ],
    );
  }

  List<Widget> _content(BuildContext context, DataSnapshot data, DayRange week) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final colors = context.colors;
    final report = PeriodReport(data, week);
    final before = PeriodReport(data, week.previous);
    final moved = report.goals.where((g) => g.change != 0).toList();
    String rate(double? value) => value == null ? '–' : fmt.percent(value);

    return [
      PageBox(
        top: 12,
        child: Entrance(
          child: _ScoreCard(report: report, before: before),
        ),
      ),
      PageBox(
        top: 12,
        child: Entrance(
          index: 1,
          child: StatRow(
            children: [
              StatTile(
                icon: VIcon.check,
                color: colors.success,
                value: fmt.number(report.completedTasks.length),
                label: l10n.reviewCompleted,
              ),
              StatTile(
                icon: VIcon.calendar,
                color: colors.warning,
                value: fmt.number(report.postponedTasks.length),
                label: l10n.reviewPostponed,
              ),
            ],
          ),
        ),
      ),
      PageBox(
        top: 10,
        child: Entrance(
          index: 2,
          child: StatRow(
            children: [
              StatTile(
                icon: VIcon.habits,
                color: colors.aura.end,
                value: rate(report.habitRate),
                label: l10n.reviewHabitRate,
              ),
              StatTile(
                icon: VIcon.focus,
                value: fmt.duration(report.focusMinutes),
                label: l10n.reviewFocusTime,
              ),
            ],
          ),
        ),
      ),
      PageBox(
        top: 14,
        child: Entrance(
          index: 3,
          child: _TaskList(
            title: l10n.reviewCompletedTasks,
            empty: l10n.reviewNoCompleted,
            icon: VIcon.check,
            color: colors.success,
            tasks: report.completedTasks,
          ),
        ),
      ),
      if (report.postponedTasks.isNotEmpty)
        PageBox(
          top: 14,
          child: _TaskList(
            title: l10n.reviewPostponedTasks,
            empty: '',
            icon: VIcon.forward,
            color: colors.warning,
            tasks: report.postponedTasks,
          ),
        ),
      if (report.habits.expected > 0) PageBox(top: 14, child: _HabitRates(report: report)),
      PageBox(
        top: 14,
        child: GlassPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.reviewGoals, style: context.text.heading),
              if (moved.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(l10n.reviewNoGoals, style: context.text.bodySoft),
                ),
              for (final movement in moved)
                _Bar(
                  label: movement.item.goal.title,
                  value: movement.after,
                  color: colors.hue(movement.item.goal.hue),
                  detail: l10n.reviewGoalChange(
                    fmt.percent(movement.before),
                    fmt.percent(movement.after),
                  ),
                ),
            ],
          ),
        ),
      ),
      if (report.finance.entries.isNotEmpty)
        PageBox(
          top: 14,
          child: GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.reviewMoney, style: context.text.heading),
                const SizedBox(height: 12),
                Row(
                  spacing: 8,
                  children: [
                    _Figure(l10n.financeIncomes, fmt.money(report.finance.income)),
                    _Figure(l10n.financeExpenses, fmt.money(report.finance.expense)),
                    _Figure(l10n.reviewMoneyNet, fmt.money(report.finance.net)),
                  ],
                ),
              ],
            ),
          ),
        ),
      if (report.mood case final mood?)
        PageBox(
          top: 14,
          child: GlassPanel(
            child: Row(
              children: [
                MoodFace(mood: Mood.values[mood.round() - 1], size: 42),
                const SizedBox(width: 14),
                Expanded(
                  child: SplitRow(
                    lineGap: 1,
                    start: FitText(
                      l10n.reviewMood,
                      maxLines: null,
                      style: context.text.bodyStrong,
                    ),
                    end: Text(
                      moodLabel(l10n, Mood.values[mood.round() - 1]),
                      style: context.text.labelSoft,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      PageBox(child: SectionHeader(title: l10n.reviewIntentions)),
      PageBox(child: IntentionsCard(week: week.weekKey)),
      PageBox(child: SectionHeader(title: l10n.reviewNotes)),
      PageBox(
        child: ReviewNotes(key: ValueKey(week.weekKey), week: week.weekKey),
      ),
      PageBox(child: SectionHeader(title: l10n.reviewNextIntentions)),
      PageBox(child: IntentionsCard(week: week.weekKey.addDays(7))),
    ];
  }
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
        size: 104,
        figure: ProgressRing(
          value: (score ?? 0) / 100,
          size: 104,
          stroke: 10,
          semanticLabel: l10n.reviewScore,
          child: Text(
            score == null ? '–' : context.fmt.number(score),
            style: context.text.display,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FitText(l10n.reviewScore, maxLines: null, style: context.text.heading),
            const SizedBox(height: 5),
            Text(switch (change) {
              null when score == null => l10n.reviewScoreNone,
              null || 0 => change == null ? '' : l10n.reviewScoreSame,
              > 0 => l10n.reviewScoreUp('$change'),
              _ => l10n.reviewScoreDown('${-change}'),
            }, style: context.text.bodySoft),
          ],
        ),
      ),
    );
  }
}

class _TaskList extends StatefulWidget {
  const _TaskList({
    required this.title,
    required this.empty,
    required this.icon,
    required this.color,
    required this.tasks,
  });

  final String title;
  final String empty;
  final VIcon icon;
  final Color color;
  final List<TaskItem> tasks;

  @override
  State<_TaskList> createState() => _TaskListState();
}

class _TaskListState extends State<_TaskList> {
  static const _short = 5;
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final hidden = widget.tasks.length - _short;
    return GlassPanel(
      child: AnimatedSize(
        duration: Motion.base,
        curve: Motion.ease,
        alignment: Alignment.topCenter,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FitText(widget.title, maxLines: null, style: context.text.heading),
            const SizedBox(height: 8),
            if (widget.tasks.isEmpty) Text(widget.empty, style: context.text.bodySoft),
            for (final item in _open ? widget.tasks : widget.tasks.take(_short))
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: VIconView(widget.icon, size: 15, color: widget.color),
                    ),
                    const SizedBox(width: 10),
                    Expanded(child: Text(item.task.title, style: context.text.body)),
                  ],
                ),
              ),
            if (hidden > 0 && !_open)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: LinkAction(
                  label: context.l10n.reviewMore(hidden),
                  onTap: () => setState(() => _open = true),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _HabitRates extends StatelessWidget {
  const _HabitRates({required this.report});

  final PeriodReport report;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.reviewHabits, style: context.text.heading),
          for (final habit in report.data.habitProgress)
            if (report.habitTally(habit) case final tally when tally.expected > 0)
              _Bar(
                label: habit.habit.name,
                value: tally.rate!,
                color: context.colors.hue(habit.habit.hue),
                detail: l10n.reviewHabitCount('${tally.done}', '${tally.expected}'),
              ),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({
    required this.label,
    required this.value,
    required this.color,
    required this.detail,
  });

  final String label;
  final double value;
  final Color color;
  final String detail;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 13),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SplitRow(
          lineGap: 1,
          start: Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.text.label,
          ),
          end: Text(detail, style: context.text.caption),
        ),
        const SizedBox(height: 7),
        ProgressBar(value: value, color: color, semanticLabel: label),
      ],
    ),
  );
}

class _Figure extends StatelessWidget {
  const _Figure(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FitText(label, style: context.text.caption),
        FitText(value, style: context.text.bodyStrong),
      ],
    ),
  );
}
