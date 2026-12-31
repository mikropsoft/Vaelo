import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/pressable.dart';
import '../../../core/widgets/progress.dart';
import '../../focus/domain/focus.dart';
import '../../focus/presentation/focus_clock.dart';
import '../../goals/presentation/goal_editor.dart';
import '../../goals/presentation/goal_widgets.dart';
import '../../habits/presentation/habit_check.dart';
import '../../habits/presentation/habit_editor.dart';
import '../domain/today_overview.dart';
import 'today_tile.dart';

class HabitsCard extends StatelessWidget {
  const HabitsCard({super.key, required this.view});

  final TodayOverview view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final habits = view.habits;
    return TodayTile(
      title: l10n.dashHabits,
      trailing: habits.isEmpty
          ? null
          : Text(
              l10n.dashHabitsCount('${view.habitsDone}', '${habits.length}'),
              style: context.text.labelSoft,
            ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (habits.isEmpty)
            TileInvite(text: l10n.dashHabitsEmpty, onTap: () => showHabitEditor(context))
          else
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = (constraints.maxWidth / 76).floor().clamp(3, 7);
                return Wrap(
                  runSpacing: 14,
                  children: [
                    for (final habit in habits)
                      SizedBox(
                        width: constraints.maxWidth / columns,
                        child: Column(
                          children: [
                            HabitCheck(progress: habit, day: view.today, size: 56),
                            const SizedBox(height: 7),
                            Pressable(
                              onTap: () => context.push('/habits/${habit.habit.id}'),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 3),
                                child: FitText.words(
                                  habit.habit.name,
                                  maxLines: 3,
                                  textAlign: TextAlign.center,
                                  style: context.text.caption.copyWith(
                                    height: context.text.leading(1.2),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                );
              },
            ),
          if (view.habitsMissedYesterday > 0)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                l10n.dashHabitsMissed(view.habitsMissedYesterday),
                style: context.text.captionFaint,
              ),
            ),
        ],
      ),
    );
  }
}

class GoalsCard extends StatelessWidget {
  const GoalsCard({super.key, required this.view});

  final TodayOverview view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return TodayTile(
      title: l10n.dashGoals,
      trailing: view.goals.isEmpty
          ? null
          : LinkAction(label: l10n.commonSeeAll, onTap: () => context.push('/goals')),
      child: Column(
        children: [
          if (view.goals.isEmpty)
            TileInvite(text: l10n.dashGoalsEmpty, onTap: () => showGoalEditor(context)),
          for (final item in view.goals.take(3))
            Pressable(
              onTap: () => context.push('/goals/${item.id}'),
              scale: 0.985,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    GoalRing(item: item, size: 48),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FitText.words(
                            item.goal.title,
                            maxLines: 2,
                            style: context.text.bodyStrong,
                          ),
                          Text(
                            [
                              goalProgressLabel(context.fmt, item),
                              ?goalDeadline(context.fmt, item.goal, view.today)?.text,
                            ].join('  ·  '),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: context.text.caption,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class FocusCard extends ConsumerWidget {
  const FocusCard({super.key, required this.view});

  final TodayOverview view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final goal = view.data.focusPlan.dailyGoalMinutes;
    final minutes = view.report.focusMinutes;
    final active = ref.watch(activeFocusProvider).value;
    return GlassPanel(
      onTap: () => context.push(active == null ? '/focus' : '/focus/session'),
      child: LayoutBuilder(
        builder: (context, box) => SplitRow(
          lineGap: 14,
          start: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (active == null)
                ProgressRing(
                  value: minutes / goal,
                  size: 62,
                  stroke: 6.5,
                  child: VIconView(VIcon.focus, size: 24, color: context.colors.accent),
                )
              else
                FocusClock(
                  active: active,
                  builder: (context, _, progress) => ProgressRing(
                    value: progress,
                    size: 62,
                    stroke: 6.5,
                    child: VIconView(
                      active.phase == FocusPhase.focus ? VIcon.focus : VIcon.cup,
                      size: 24,
                      color: context.colors.accent,
                    ),
                  ),
                ),
              const SizedBox(width: 16),
              Flexible(
                child: active == null
                    ? ConstrainedBox(
                        // Leaves room for the button beside it on a common phone.
                        constraints: BoxConstraints(
                          maxWidth: math.max(
                            MediaQuery.textScalerOf(context).scale(94),
                            box.maxWidth * 0.36,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FitText(l10n.dashFocus, style: context.text.labelSoft),
                            FitText(fmt.duration(minutes), style: context.text.figure),
                            FitText(
                              l10n.focusGoalOf(fmt.duration(goal)),
                              style: context.text.caption,
                            ),
                          ],
                        ),
                      )
                    : FocusClock(
                        active: active,
                        builder: (context, remaining, _) => Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              active.isPaused
                                  ? l10n.focusPausedState
                                  : phaseLabel(l10n, active.phase),
                              style: context.text.labelSoft,
                            ),
                            Text(fmt.countdown(remaining), style: context.text.figure),
                          ],
                        ),
                      ),
              ),
            ],
          ),
          end: VButton(
            label: active == null ? l10n.dashFocusStart : l10n.focusReturn,
            icon: active == null ? VIcon.play : null,
            kind: ButtonKind.glass,
            compact: true,
            onTap: () => context.push(active == null ? '/focus' : '/focus/session'),
          ),
        ),
      ),
    );
  }
}
