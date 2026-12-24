import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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
import '../../../core/widgets/pressable.dart';
import '../../../core/widgets/progress.dart';
import '../../../core/widgets/states.dart';
import '../domain/habit_math.dart';
import 'habit_check.dart';
import 'habit_editor.dart';
import 'habit_labels.dart';
import 'habit_order_sheet.dart';
import 'habit_pause.dart';

class HabitsPage extends ConsumerStatefulWidget {
  const HabitsPage({super.key});

  @override
  ConsumerState<HabitsPage> createState() => _HabitsPageState();
}

class _HabitsPageState extends ConsumerState<HabitsPage> {
  /// Null follows today, also past midnight.
  Day? _picked;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final snapshot = ref.watch(snapshotProvider);
    final today = ref.watch(todayProvider);
    final day = _picked ?? today;
    final habits = snapshot.value?.activeHabits.toList() ?? const <HabitProgress>[];
    final due = [
      for (final habit in habits)
        if (habit.isRelevantOn(day)) habit,
    ];
    final resting = [
      for (final habit in habits)
        if (!habit.isRelevantOn(day)) habit,
    ];

    return VPage(
      title: l10n.habitsTitle,
      isTab: true,
      actions: [
        if (habits.length > 1)
          IconOrb(
            icon: VIcon.grip,
            label: l10n.habitsReorder,
            onTap: () => showHabitOrder(context),
          ),
        IconOrb(
          icon: VIcon.archive,
          label: l10n.habitsArchived,
          onTap: () => context.push('/habits/archive'),
        ),
        IconOrb(icon: VIcon.plus, label: l10n.habitsNew, onTap: () => showHabitEditor(context)),
      ],
      slivers: [
        if (!snapshot.hasValue)
          PageBox(
            child: AsyncBody(
              value: snapshot,
              onRetry: () => ref.invalidate(habitsProvider),
              builder: (_, _) => const SizedBox.shrink(),
            ),
          )
        else if (habits.isEmpty)
          PageBox(
            child: EmptyState(
              icon: VIcon.sprout,
              title: l10n.habitsEmptyTitle,
              message: l10n.habitsEmptyMessage,
              actionLabel: l10n.habitsNew,
              onAction: () => showHabitEditor(context),
            ),
          )
        else ...[
          PageBox(
            top: 4,
            child: _WeekStrip(
              habits: habits,
              today: today,
              selected: day,
              onSelect: (d) => setState(() => _picked = d == today ? null : d),
            ),
          ),
          PageBox(
            top: 14,
            child: _DaySummary(habits: due, day: day),
          ),
          SliverPadding(
            padding: EdgeInsetsDirectional.fromSTEB(
              pageGutter(context),
              16,
              pageGutter(context),
              0,
            ),
            sliver: SliverList.builder(
              itemCount: due.length,
              itemBuilder: (context, i) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Entrance(
                  index: i,
                  child: HabitTile(progress: due[i], day: day),
                ),
              ),
            ),
          ),
          if (resting.isNotEmpty)
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: pageGutter(context)),
              sliver: SliverList.list(
                children: [
                  for (final habit in resting)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Opacity(
                        opacity: 0.62,
                        child: HabitTile(progress: habit, day: day),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ],
    );
  }
}

class _WeekStrip extends StatelessWidget {
  const _WeekStrip({
    required this.habits,
    required this.today,
    required this.selected,
    required this.onSelect,
  });

  final List<HabitProgress> habits;
  final Day today;
  final Day selected;
  final ValueChanged<Day> onSelect;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return GlassPanel(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Row(
        children: [
          for (var i = 6; i >= 0; i--)
            Expanded(
              child: Builder(
                builder: (context) {
                  final day = today.addDays(-i);
                  final due = habits.where((h) => h.isRelevantOn(day)).toList();
                  final done = due.where((h) => h.isDoneOn(day)).length;
                  final active = day == selected;
                  return Pressable(
                    onTap: () => onSelect(day),
                    selected: active,
                    semanticLabel:
                        '${context.fmt.longDay(day)}, '
                        '${context.l10n.habitsProgressToday('$done', '${due.length}')}',
                    excludeChildSemantics: true,
                    child: Column(
                      children: [
                        Text(
                          context.fmt.narrowWeekday(day.weekday),
                          style: context.text.micro.copyWith(
                            color: active ? colors.accent : null,
                          ),
                        ),
                        const SizedBox(height: 6),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: ProgressRing(
                              value: due.isEmpty ? 0 : done / due.length,
                              size: 38,
                              stroke: 3.2,
                              child: Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: active
                                      ? colors.aura.end.withValues(alpha: 0.24)
                                      : const Color(0x00000000),
                                ),
                                child: Center(
                                  child: Text(
                                    '${day.day}',
                                    textScaler: TextScaler.noScaling,
                                    style: context.text.label.copyWith(
                                      color: active ? colors.ink : colors.inkSoft,
                                      fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _DaySummary extends StatelessWidget {
  const _DaySummary({required this.habits, required this.day});

  final List<HabitProgress> habits;
  final Day day;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final done = habits.where((h) => h.isDoneOn(day)).length;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                habits.isEmpty
                    ? l10n.habitsNoneDue
                    : l10n.habitsProgressToday('$done', '${habits.length}'),
                style: context.text.heading,
              ),
              if (habits.isNotEmpty)
                Text(
                  done == habits.length ? l10n.habitsAllDone : l10n.habitsKeepGoing,
                  style: context.text.caption,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class HabitTile extends StatelessWidget {
  const HabitTile({super.key, required this.progress, required this.day});

  final HabitProgress progress;
  final Day day;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;
    final habit = progress.habit;
    final streak = progress.currentStreak(day);
    final count = progress.countOn(day);
    final target = progress.targetOn(day);
    final pause = progress.pauseOn(day);

    return GlassPanel(
      radius: 24,
      padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 16, 12),
      tint: progress.isDoneOn(day) ? colors.hue(habit.hue) : null,
      onTap: () => context.push('/habits/${habit.id}'),
      child: Row(
        children: [
          HabitCheck(progress: progress, day: day),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FitText.words(habit.name, maxLines: 2, style: context.text.bodyStrong),
                const SizedBox(height: 3),
                Text(
                  [
                    scheduleLabel(context.fmt, progress.scheduleOn(day)),
                    if (target > 1) '$count/$target',
                    if (pause != null) pauseLabel(context.fmt, pause),
                  ].join(' · '),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.caption,
                ),
              ],
            ),
          ),
          if (streak > 0) ...[
            const SizedBox(width: 10),
            Semantics(
              label: '${l10n.habitsStatCurrent}: ${streakLabel(l10n, habit.schedule, streak)}',
              excludeSemantics: true,
              child: Row(
                children: [
                  VIconView(VIcon.habits, size: 17, color: colors.hueInk(habit.hue)),
                  const SizedBox(width: 3),
                  Text(
                    '$streak',
                    style: context.text.label.copyWith(
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
