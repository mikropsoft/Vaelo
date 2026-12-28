import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/charts.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/month_grid.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/stat_tile.dart';
import '../../../core/widgets/states.dart';
import '../../trash/presentation/trash_actions.dart';
import '../domain/habit_math.dart';
import 'habit_check.dart';
import 'habit_count_sheet.dart';
import 'habit_editor.dart';
import 'habit_labels.dart';
import 'habit_pause.dart';

class HabitDetailPage extends ConsumerWidget {
  const HabitDetailPage({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final snapshot = ref.watch(snapshotProvider);
    final today = ref.watch(todayProvider);
    final progress = snapshot.value?.habitProgress.where((h) => h.habit.id == id).firstOrNull;
    if (progress == null) {
      return VPage(
        title: l10n.habitsDetail,
        slivers: [
          PageBox(
            child: snapshot.hasValue
                ? EmptyState(
                    icon: VIcon.sprout,
                    title: l10n.commonMissingTitle,
                    message: l10n.commonMissingMessage,
                  )
                : const LoadingState(),
          ),
        ],
      );
    }

    final habit = progress.habit;
    final repository = ref.read(habitRepositoryProvider);
    final month = progress.tally(DayRange(today.addDays(-29), today), today);
    final week = progress.tally(context.fmt.week(today), today);

    return VPage(
      title: l10n.habitsDetail,
      actions: [
        IconOrb(
          icon: VIcon.pen,
          label: l10n.commonEdit,
          onTap: () => showHabitEditor(context, habit: habit),
        ),
        IconOrb(
          icon: VIcon.archive,
          label: habit.isArchived ? l10n.habitsRestore : l10n.habitsArchive,
          active: habit.isArchived,
          onTap: () async {
            await repository.setArchived(habit.id, archived: !habit.isArchived);
            if (context.mounted) {
              Toasts.show(
                context,
                habit.isArchived ? l10n.habitsRestoredToast : l10n.habitsArchivedToast,
                icon: VIcon.archive,
              );
            }
          },
        ),
        IconOrb(
          icon: VIcon.trash,
          label: l10n.commonDelete,
          onTap: () async {
            final deleted = await deleteToTrash(
              context,
              ref,
              title: l10n.habitsDeleteTitle,
              message: l10n.habitsDeleteMessage,
              delete: () => repository.delete(habit.id),
            );
            if (deleted && context.mounted) context.pop();
          },
        ),
      ],
      slivers: [
        PageBox(
          top: 6,
          child: Entrance(
            child: GlassPanel(
              tint: context.colors.hue(habit.hue),
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  HabitCheck(progress: progress, day: today, size: 76),
                  const SizedBox(width: 18),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FitText.words(
                          habit.name,
                          style: context.text.title.copyWith(fontSize: 23),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          scheduleLabel(context.fmt, habit.schedule),
                          style: context.text.labelSoft,
                        ),
                        if (progress.targetOn(today) > 1)
                          LinkAction(
                            label: countLabel(progress, today),
                            onTap: () => showHabitCount(context, habitId: habit.id, day: today),
                          ),
                        if (habit.description.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(habit.description, style: context.text.caption),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (!habit.isArchived)
          PageBox(
            top: 12,
            child: FormGroup(
              children: [
                FormRow(
                  icon: VIcon.focus,
                  label: l10n.tasksStartFocus,
                  onTap: () => context.push('/focus?habit=${habit.id}'),
                ),
                HabitPauseRow(progress: progress),
              ],
            ),
          ),
        PageBox(
          top: 14,
          child: Entrance(
            index: 1,
            child: StatRow(
              children: [
                StatTile(
                  icon: VIcon.habits,
                  value: '${progress.currentStreak(today)}',
                  label: l10n.habitsStatCurrent,
                ),
                StatTile(
                  icon: VIcon.trophy,
                  value: '${progress.longestStreak(today)}',
                  label: l10n.habitsStatBest,
                ),
                StatTile(
                  icon: VIcon.chart,
                  value: month.rate == null ? '–' : context.fmt.percent(month.rate!),
                  label: l10n.habitsStatMonth,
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
                StatTile(value: '${week.done}/${week.expected}', label: l10n.habitsStatWeek),
                StatTile(
                  value: context.fmt.number(progress.doneDays.length),
                  label: l10n.habitsStatTotal,
                ),
              ],
            ),
          ),
        ),
        PageBox(
          top: 14,
          child: Entrance(index: 3, child: _History(progress: progress)),
        ),
        PageBox(
          top: 14,
          child: Entrance(index: 4, child: _WeeklyChart(progress: progress)),
        ),
      ],
    );
  }
}

class _History extends ConsumerStatefulWidget {
  const _History({required this.progress});

  final HabitProgress progress;

  @override
  ConsumerState<_History> createState() => _HistoryState();
}

class _HistoryState extends ConsumerState<_History> {
  late Day _month = ref.read(todayProvider).startOfMonth;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final today = ref.watch(todayProvider);
    final progress = widget.progress;
    final color = colors.hue(progress.habit.hue);

    return GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MonthPager(
            month: _month,
            last: today,
            onChanged: (m) => setState(() => _month = m),
            child: AnimatedSize(
              duration: Motion.base,
              curve: Motion.ease,
              alignment: Alignment.topCenter,
              child: MonthGrid(
                month: _month,
                semanticLabel: (day) =>
                    progress.isDoneOn(day) ? l10n.habitsDone : l10n.habitsNotDone,
                onTap: (day) {
                  if (day.isAfter(today)) return;
                  if (progress.targetOn(day) > 1) {
                    showHabitCount(context, habitId: progress.habit.id, day: day);
                    return;
                  }
                  ref
                      .read(habitRepositoryProvider)
                      .setCount(
                        progress.habit.id,
                        day,
                        progress.isDoneOn(day) ? 0 : progress.targetOn(day),
                      );
                },
                cellBuilder: (context, day) {
                  final share = (progress.countOn(day) / progress.targetOn(day))
                      .clamp(0, 1)
                      .toDouble();
                  final missed =
                      share == 0 && progress.isScheduledOn(day) && day.isBefore(today);
                  return AnimatedContainer(
                    duration: Motion.quick,
                    width: 35,
                    height: 35,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: share == 0
                          ? (missed ? colors.ink.withValues(alpha: 0.06) : null)
                          : color.withValues(alpha: 0.3 + 0.7 * share),
                      border: day == today
                          ? Border.all(color: colors.accent, width: 1.4)
                          : null,
                    ),
                    child: Center(
                      child: Text(
                        '${day.day}',
                        textScaler: TextScaler.noScaling,
                        style: context.text.label.copyWith(
                          color: share == 1
                              ? const Color(0xFFFFFFFF)
                              : day.isAfter(today)
                              ? colors.inkFaint.withValues(alpha: 0.5)
                              : colors.inkSoft,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.habitsHistoryHint,
            textAlign: TextAlign.center,
            style: context.text.captionFaint,
          ),
        ],
      ),
    );
  }
}

class _WeeklyChart extends ConsumerWidget {
  const _WeeklyChart({required this.progress});

  final HabitProgress progress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final today = ref.watch(todayProvider);
    final points = [
      for (var i = 7; i >= 0; i--)
        () {
          final week = fmt.week(today.addDays(-7 * i));
          return ChartPoint(
            i.isEven ? fmt.shortDate(week.start) : '',
            progress.tally(week, today).rate ?? 0,
            detail: l10n.habitsWeekOf(fmt.shortDate(week.start)),
          );
        }(),
    ];
    return GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.habitsWeeklyChart, style: context.text.heading),
          const SizedBox(height: 22),
          BarChart(
            points: points,
            maxValue: 1,
            color: context.colors.hue(progress.habit.hue),
            format: fmt.percent,
            semanticLabel: l10n.habitsWeeklyChartLabel,
          ),
        ],
      ),
    );
  }
}
