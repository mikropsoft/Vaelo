import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/pressable.dart';
import '../../../core/widgets/states.dart';
import '../../achievements/domain/achievement.dart';
import '../../achievements/presentation/achievement_labels.dart';
import '../domain/timeline.dart';

final timelineProvider = Provider<AsyncValue<List<TimelineMoment>>>(
  (ref) => ref.watch(snapshotProvider).whenData(buildTimeline),
);

({String label, VIcon icon, Hue hue}) kindStyle(AppLocalizations l10n, TimelineKind kind) =>
    switch (kind) {
      TimelineKind.task => (label: l10n.timelineTasks, icon: VIcon.tasks, hue: Hue.dawn),
      TimelineKind.habit => (label: l10n.timelineHabits, icon: VIcon.habits, hue: Hue.tide),
      TimelineKind.goal => (label: l10n.timelineGoals, icon: VIcon.goals, hue: Hue.gold),
      TimelineKind.focus => (label: l10n.timelineFocus, icon: VIcon.focus, hue: Hue.iris),
      TimelineKind.journal => (label: l10n.timelineJournal, icon: VIcon.journal, hue: Hue.rose),
      TimelineKind.note => (label: l10n.timelineNotes, icon: VIcon.notes, hue: Hue.sky),
      TimelineKind.money => (label: l10n.timelineMoney, icon: VIcon.wallet, hue: Hue.leaf),
      TimelineKind.badge => (label: l10n.timelineBadges, icon: VIcon.trophy, hue: Hue.clay),
    };

class TimelinePage extends ConsumerStatefulWidget {
  const TimelinePage({super.key});

  @override
  ConsumerState<TimelinePage> createState() => _TimelinePageState();
}

class _TimelinePageState extends ConsumerState<TimelinePage> {
  final _kinds = <TimelineKind>{};
  Day? _month;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final today = ref.watch(todayProvider);
    final timeline = ref.watch(timelineProvider);
    final month = _month;
    final visible = [
      for (final moment in timeline.value ?? const <TimelineMoment>[])
        if ((_kinds.isEmpty || _kinds.contains(moment.kind)) &&
            (month == null || DayRange.month(month).contains(moment.day)))
          moment,
    ];
    final days = groupBy(visible, (m) => m.day).entries.toList();

    return VPage(
      title: l10n.timelineTitle,
      slivers: [
        PageBox(
          top: 2,
          child: month == null
              ? Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: VChip(
                    icon: VIcon.calendar,
                    label: l10n.timelineAllTime,
                    onTap: () => setState(() => _month = today.startOfMonth),
                  ),
                )
              : Column(
                  children: [
                    MonthSwitcher(
                      month: month,
                      last: today,
                      onChanged: (m) => setState(() => _month = m),
                    ),
                    const SizedBox(height: 8),
                    VChip(
                      label: l10n.timelineAllTime,
                      onTap: () => setState(() => _month = null),
                    ),
                  ],
                ),
        ),
        SliverPadding(
          padding: const EdgeInsets.only(top: 12, bottom: 8),
          sliver: SliverToBoxAdapter(
            child: ChipRail(
              padding: pageGutter(context),
              children: [
                for (final kind in TimelineKind.values)
                  () {
                    final style = kindStyle(l10n, kind);
                    return VChip(
                      label: style.label,
                      icon: style.icon,
                      color: context.colors.hue(style.hue),
                      selected: _kinds.contains(kind),
                      onTap: () => setState(
                        () => _kinds.contains(kind) ? _kinds.remove(kind) : _kinds.add(kind),
                      ),
                    );
                  }(),
              ],
            ),
          ),
        ),
        if (days.isEmpty)
          PageBox(
            top: 14,
            child: AsyncBody(
              value: timeline,
              builder: (context, all) => all.isEmpty
                  ? EmptyState(
                      icon: VIcon.timeline,
                      title: l10n.timelineEmptyTitle,
                      message: l10n.timelineEmptyMessage,
                    )
                  : EmptyState(
                      icon: VIcon.search,
                      title: l10n.commonNoResults,
                      message: l10n.commonNoResultsMessage,
                    ),
            ),
          )
        else
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: pageGutter(context)),
            sliver: SliverList.builder(
              itemCount: days.length,
              itemBuilder: (context, i) {
                final MapEntry(key: day, value: moments) = days[i];
                return Entrance(
                  key: ValueKey(day),
                  index: i,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 14, bottom: 4),
                        child: Text(fmt.relative(day, today), style: context.text.heading),
                      ),
                      for (final (j, moment) in moments.indexed)
                        _MomentLine(
                          moment: moment,
                          first: j == 0,
                          last: j == moments.length - 1 && i == days.length - 1,
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}

class _MomentLine extends StatelessWidget {
  const _MomentLine({required this.moment, required this.first, required this.last});

  final TimelineMoment moment;
  final bool first;
  final bool last;

  String? get _route => switch (moment.kind) {
    TimelineKind.task => '/tasks/${moment.refId}',
    TimelineKind.habit => '/habits/${moment.refId}',
    TimelineKind.goal => '/goals/${moment.refId}',
    TimelineKind.note => '/notes/${moment.refId}',
    TimelineKind.journal => '/journal/${moment.day.iso}',
    TimelineKind.focus => '/focus/history',
    TimelineKind.money => '/finance/history',
    TimelineKind.badge => '/achievements',
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final colors = context.colors;
    final style = kindStyle(l10n, moment.kind);
    final value = moment.value ?? 0;
    final badge = moment.kind == TimelineKind.badge
        ? Achievement.values.where((a) => a.name == moment.title).firstOrNull
        : null;
    final what = switch (moment.kind) {
      TimelineKind.task => l10n.timelineTaskDone,
      TimelineKind.habit => l10n.timelineHabitStreak(value),
      TimelineKind.goal => moment.goalCompleted ? l10n.timelineGoal : l10n.timelineMilestone,
      TimelineKind.focus => l10n.timelineFocused(fmt.duration(value)),
      TimelineKind.journal => l10n.timelineJournalWritten,
      TimelineKind.note => l10n.timelineNoteWritten,
      TimelineKind.money when value >= 0 => l10n.timelineMoneyIn(fmt.money(value)),
      TimelineKind.money => l10n.timelineMoneyOut(fmt.money(-value)),
      TimelineKind.badge => l10n.timelineBadge,
    };
    final title = badge == null ? moment.title : badgeText(l10n, badge).name;
    final timed = moment.kind != TimelineKind.habit && moment.kind != TimelineKind.money;

    return Pressable(
      onTap: _route == null ? null : () => context.push(_route!),
      scale: 0.985,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: 40,
              child: Column(
                children: [
                  Container(width: 2, height: 8, color: first ? null : colors.hairline),
                  IconBadge(icon: style.icon, color: colors.hue(style.hue), size: 36),
                  Expanded(child: Container(width: 2, color: last ? null : colors.hairline)),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 14),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 36),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        [what, if (timed) fmt.timeOf(moment.at)].join('  ·  '),
                        style: context.text.caption,
                      ),
                      if (title.isNotEmpty)
                        FitText.words(title, maxLines: 2, style: context.text.bodyStrong),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
