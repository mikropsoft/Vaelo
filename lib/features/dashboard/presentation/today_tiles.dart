import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pressable.dart';
import '../../../core/widgets/progress.dart';
import '../../calendar/presentation/agenda_tile.dart';
import '../../finance/domain/finance_summary.dart';
import '../../finance/presentation/budget_widgets.dart';
import '../../finance/presentation/entry_editor.dart';
import '../../finance/presentation/finance_providers.dart';
import '../../focus/domain/focus.dart';
import '../../focus/presentation/focus_clock.dart';
import '../../goals/presentation/goal_editor.dart';
import '../../goals/presentation/goal_widgets.dart';
import '../../habits/presentation/habit_check.dart';
import '../../habits/presentation/habit_editor.dart';
import '../../journal/presentation/mood_face.dart';
import '../../tasks/domain/task.dart';
import '../../tasks/presentation/task_actions.dart';
import '../../tasks/presentation/task_editor.dart';
import '../../tasks/presentation/task_labels.dart';
import '../../timeline/domain/timeline.dart';
import '../../timeline/presentation/moment_labels.dart';
import '../domain/today_overview.dart';
import 'sparks.dart';

/// The common frame of a dashboard tile.
class _Tile extends StatelessWidget {
  const _Tile({required this.title, this.trailing, required this.child, this.onTap});

  final String title;
  final Widget? trailing;
  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GlassPanel(
    padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 18, 18),
    onTap: onTap,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SplitRow(
          minHeight: 26,
          start: Semantics(
            header: true,
            child: FitText(
              title,
              maxLines: null,
              style: context.text.heading.copyWith(fontSize: 17.5),
            ),
          ),
          end: trailing,
        ),
        const SizedBox(height: 10),
        child,
      ],
    ),
  );
}

/// A friendly invitation inside an empty tile.
class _Invite extends StatelessWidget {
  const _Invite({required this.text, required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(child: Text(text, style: context.text.bodySoft)),
      const SizedBox(width: 12),
      IconOrb(icon: VIcon.plus, label: context.l10n.commonAdd, size: 42, onTap: onTap),
    ],
  );
}

/// Lines a check box up with the text above it by letting its touch area
/// reach into the margin.
class _Outdent extends StatelessWidget {
  const _Outdent({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Transform.translate(
    offset: Offset(Directionality.of(context) == TextDirection.rtl ? 9 : -9, 0),
    child: child,
  );
}

class _TaskLine extends ConsumerWidget {
  const _TaskLine({super.key, required this.item, required this.today, this.showDay = false});

  final TaskItem item;
  final Day today;
  final bool showDay;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fmt = context.fmt;
    final colors = context.colors;
    final task = item.task;
    final detail = [
      if (showDay && task.dueDay != null) fmt.relative(task.dueDay!, today),
      if (task.dueMinutes != null) fmt.time(task.dueMinutes!),
      if (item.subtasks.isNotEmpty) '${item.subtasksDone}/${item.subtasks.length}',
    ].join('  ·  ');
    return Row(
      children: [
        _Outdent(
          child: VCheck(
            value: task.isDone,
            color: task.priority == TaskPriority.none
                ? null
                : priorityColor(colors, task.priority),
            label: context.l10n.tasksComplete,
            onChanged: (_) => toggleTask(context, ref, task),
          ),
        ),
        Expanded(
          child: Pressable(
            onTap: () => context.push('/tasks/${task.id}'),
            scale: 0.985,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 7),
              child: SplitRow(
                minHeight: touchSize - 14,
                lineGap: 1,
                start: FitText.words(
                  task.title,
                  maxLines: 3,
                  style: context.text.body.copyWith(fontWeight: FontWeight.w500),
                ),
                end: detail.isEmpty
                    ? null
                    : Text(
                        detail,
                        style: context.text.caption.copyWith(
                          color: showDay ? colors.danger : null,
                        ),
                      ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class AgendaTileCard extends StatelessWidget {
  const AgendaTileCard({super.key, required this.view});

  final TodayOverview view;

  static const _shown = 5;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hidden = view.open.length - _shown;
    final events = view.events.take(3).toList();
    return _Tile(
      title: l10n.dashAgenda,
      trailing: view.priorities == 0
          ? null
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                VIconView(VIcon.flag, size: 14, color: context.colors.danger),
                const SizedBox(width: 5),
                Flexible(
                  child: Text(
                    l10n.dashPriorities(view.priorities),
                    style: context.text.caption,
                  ),
                ),
              ],
            ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (view.open.isEmpty && events.isEmpty)
            _Invite(
              text: view.report.plannedDone > 0 ? l10n.dashClear : l10n.dashAgendaEmpty,
              onTap: () => showTaskEditor(
                context,
                draft: TaskDraft(title: '', dueDay: view.today),
              ),
            )
          else if (view.open.isEmpty)
            Text(
              view.report.plannedDone > 0 ? l10n.dashClear : l10n.dashNothingPlanned,
              style: context.text.bodySoft,
            ),
          for (final item in view.open.take(_shown))
            _TaskLine(key: ValueKey(item.id), item: item, today: view.today),
          if (hidden > 0)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: LinkAction(
                label: l10n.reviewMore(hidden),
                onTap: () => context.go('/tasks'),
              ),
            ),
          if (events.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(l10n.dashEventsSoon, style: context.text.labelSoft),
            const SizedBox(height: 8),
            for (final date in events)
              Pressable(
                onTap: () => context.push('/calendar?day=${date.startDay.iso}'),
                scale: 0.985,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                    children: [
                      DateTab(day: Day.max(date.startDay, view.today), hue: date.event.hue),
                      const SizedBox(width: 13),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FitText.words(
                              date.event.title,
                              maxLines: 2,
                              style: context.text.bodyStrong,
                            ),
                            Text(
                              '${context.fmt.relative(Day.max(date.startDay, view.today), view.today)}'
                              '  ·  ${eventTime(context.fmt, date.event)}',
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
        ],
      ),
    );
  }
}

class OverdueCard extends ConsumerWidget {
  const OverdueCard({super.key, required this.view});

  final TodayOverview view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final hidden = view.overdue.length - 4;
    return _Tile(
      title: l10n.dashOverdue,
      trailing: LinkAction(
        label: l10n.dashOverdueMove,
        onTap: () async {
          final repository = ref.read(taskRepositoryProvider);
          final moves = await repository.reschedule(
            view.overdue.map((item) => item.id),
            view.today,
          );
          if (context.mounted) {
            Toasts.show(
              context,
              l10n.dashOverdueMoved,
              icon: VIcon.calendar,
              actionLabel: l10n.commonUndo,
              onAction: () => repository.undoReschedule(moves),
            );
          }
        },
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final item in view.overdue.take(4))
            _TaskLine(key: ValueKey(item.id), item: item, today: view.today, showDay: true),
          if (hidden > 0)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: LinkAction(
                label: l10n.reviewMore(hidden),
                onTap: () => context.go('/tasks'),
              ),
            ),
        ],
      ),
    );
  }
}

class HabitsCard extends StatelessWidget {
  const HabitsCard({super.key, required this.view});

  final TodayOverview view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final habits = view.habits;
    return _Tile(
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
            _Invite(text: l10n.dashHabitsEmpty, onTap: () => showHabitEditor(context))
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
    return _Tile(
      title: l10n.dashGoals,
      trailing: view.goals.isEmpty
          ? null
          : LinkAction(label: l10n.commonSeeAll, onTap: () => context.push('/goals')),
      child: Column(
        children: [
          if (view.goals.isEmpty)
            _Invite(text: l10n.dashGoalsEmpty, onTap: () => showGoalEditor(context)),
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

class MoneyCard extends ConsumerWidget {
  const MoneyCard({super.key, required this.view});

  final TodayOverview view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final month = view.month;
    final budgets = view.budgets;
    final overall = budgets.where((b) => b.budget.categoryId == null).firstOrNull;
    final tight = budgets
        .where((b) => b.budget.categoryId != null && b.level != BudgetLevel.calm)
        .firstOrNull;
    final renewal = view.nextRenewal;
    if (month.entries.isEmpty) {
      return _Tile(
        title: l10n.dashMoney,
        onTap: () => context.push('/finance'),
        child: _Invite(
          text: l10n.dashMoneyEmpty(fmt.month(view.moneyMonth)),
          onTap: () => showEntryEditor(context),
        ),
      );
    }
    return _Tile(
      title: l10n.dashMoney,
      onTap: () => context.push('/finance'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: fmt.money(month.expense),
                  style: context.text.figure.copyWith(fontFeatures: tabularFigures),
                ),
                TextSpan(
                  text: '  ${l10n.dashMoneySpent(fmt.month(view.moneyMonth))}',
                  style: context.text.caption,
                ),
              ],
            ),
          ),
          if (overall != null) ...[
            const SizedBox(height: 14),
            BudgetBar(status: overall, name: l10n.financeOverallBudget),
          ],
          if (tight != null) ...[const SizedBox(height: 14), CategoryBudgetBar(status: tight)],
          if (renewal != null) ...[
            const SizedBox(height: 14),
            Row(
              children: [
                VIconView(VIcon.repeat, size: 15, color: context.colors.inkSoft),
                const SizedBox(width: 7),
                Expanded(
                  child: FitText(
                    l10n.subsNext(renewal.name, fmt.relative(renewal.nextDue, view.today)),
                    maxLines: 3,
                    style: context.text.caption,
                  ),
                ),
                const SizedBox(width: 10),
                Text(fmt.money(renewal.amount), style: context.text.caption),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class MoodCard extends ConsumerWidget {
  const MoodCard({super.key, required this.view});

  final TodayOverview view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final journal = view.journal;
    final review = view.reviewDue;
    return _Tile(
      title: l10n.dashMood,
      trailing: LinkAction(
        label: journal == null ? l10n.journalWrite : l10n.journalContinue,
        onTap: () => context.push('/journal/${view.today.iso}'),
      ),
      child: Column(
        children: [
          const SizedBox(height: 4),
          MoodPicker(
            value: journal?.entry.mood,
            size: 44,
            onChanged: (mood) => ref.read(journalRepositoryProvider).setMood(view.today, mood),
          ),
          if (review != null) ...[
            const SizedBox(height: 16),
            Pressable(
              onTap: () => context.push('/review?week=${review.iso}'),
              child: Row(
                children: [
                  IconBadge(icon: VIcon.review, color: context.colors.accent, size: 40),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.dashReviewReady, style: context.text.label),
                        Text(l10n.dashReviewReadyMessage, style: context.text.caption),
                      ],
                    ),
                  ),
                  VIconView(VIcon.forward, size: 16, color: context.colors.inkFaint),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class IntentionsTile extends ConsumerWidget {
  const IntentionsTile({super.key, required this.view});

  final TodayOverview view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    void open() => context.push('/review?week=${view.week.start.iso}');
    return _Tile(
      title: l10n.dashIntentions,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (view.intentions.isEmpty) _Invite(text: l10n.dashIntentionsEmpty, onTap: open),
          for (final intention in view.intentions)
            Row(
              children: [
                _Outdent(
                  child: VCheck(
                    value: intention.done,
                    label: intention.title,
                    onChanged: (v) => ref
                        .read(reviewRepositoryProvider)
                        .setIntentionDone(intention.id, done: v),
                  ),
                ),
                Expanded(
                  child: Text(
                    intention.title,
                    style: context.text.body.copyWith(
                      color: intention.done ? context.colors.inkFaint : null,
                      decoration: intention.done ? TextDecoration.lineThrough : null,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

/// What was written and reached on this day in the past.
class MemoriesCard extends StatelessWidget {
  const MemoriesCard({super.key, required this.view});

  final TodayOverview view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    return _Tile(
      title: l10n.dashMemories,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, memory) in view.memories.indexed) ...[
            if (i > 0) const SizedBox(height: 14),
            Text(
              [
                memory.monthsAgo < 12
                    ? l10n.dashMonthsAgo(memory.monthsAgo)
                    : l10n.dashYearsAgo(memory.monthsAgo ~/ 12),
                fmt.date(memory.day),
              ].join('  ·  '),
              style: context.text.caption,
            ),
            for (final moment in memory.moments) _MemoryLine(moment: moment),
          ],
        ],
      ),
    );
  }
}

class _MemoryLine extends StatelessWidget {
  const _MemoryLine({required this.moment});

  final TimelineMoment moment;

  @override
  Widget build(BuildContext context) {
    final style = kindStyle(context.l10n, moment.kind);
    final (:what, :title) = momentText(context.fmt, moment);
    return Pressable(
      onTap: () => context.push(momentRoute(moment)),
      child: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Row(
          children: [
            IconBadge(icon: style.icon, color: context.colors.hue(style.hue), size: 36),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title.isNotEmpty)
                    FitText.words(title, maxLines: 3, style: context.text.label),
                  Text(what, style: context.text.caption),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SparkCard extends StatelessWidget {
  const SparkCard({super.key, required this.day});

  final Day day;

  @override
  Widget build(BuildContext context) => GlassPanel(
    tint: context.colors.aura.end,
    padding: const EdgeInsets.all(20),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        VIconView(VIcon.spark, size: 24, color: context.colors.accent),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.l10n.dashSpark, style: context.text.caption),
              const SizedBox(height: 4),
              Text(
                sparkFor(context.l10n, day),
                style: context.text.heading.copyWith(
                  fontWeight: FontWeight.w500,
                  height: context.text.leading(1.3),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
