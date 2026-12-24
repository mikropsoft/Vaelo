import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../habits/presentation/habit_check.dart';
import '../../tasks/presentation/task_actions.dart';
import '../domain/agenda.dart';
import '../domain/calendar_event.dart';
import 'event_editor.dart';

Color agendaColor(VaeloColors colors, AgendaItem item) => switch (item) {
  EventAgenda(:final event) => colors.hue(event.hue),
  TaskAgenda() => colors.accent,
  GoalAgenda(:final item) => colors.hue(item.goal.hue),
  HabitAgenda(:final progress) => colors.hue(progress.habit.hue),
  RenewalAgenda(:final subscription) => colors.hue(subscription.hue),
};

String eventTime(Formats fmt, CalendarEvent event) {
  final start = event.startMinutes;
  if (start == null) return fmt.l10n.timeAllDay;
  final end = event.endMinutes;
  return end == null ? fmt.time(start) : '${fmt.time(start)} – ${fmt.time(end)}';
}

class AgendaTile extends ConsumerWidget {
  const AgendaTile({super.key, required this.item, required this.day});

  final AgendaItem item;
  final Day day;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final colors = context.colors;
    final entry = item;
    return switch (entry) {
      EventAgenda(:final date, :final event) => _Line(
        color: agendaColor(colors, entry),
        title: event.title,
        detail: [
          eventTime(fmt, event),
          if (event.location.isNotEmpty) event.location,
          if (date.endDay != date.startDay) l10n.calendarUntil(fmt.shortDate(date.endDay)),
        ].join('  ·  '),
        leading: VIconView(
          event.repeats ? VIcon.repeat : VIcon.calendar,
          size: 21,
          color: colors.hue(event.hue),
        ),
        onTap: () => showEventEditor(context, date: date),
      ),
      TaskAgenda(item: final task) => _Line(
        color: agendaColor(colors, entry),
        title: task.task.title,
        struck: task.task.isDone,
        detail: task.task.dueMinutes == null ? l10n.navTasks : fmt.time(task.task.dueMinutes!),
        leading: VCheck(
          value: task.task.isDone,
          label: task.task.isDone ? l10n.tasksReopen : l10n.tasksComplete,
          onChanged: (_) => toggleTask(context, ref, task.task),
        ),
        onTap: () => context.push('/tasks/${task.id}'),
      ),
      GoalAgenda(item: final goal, :final milestone) => _Line(
        color: agendaColor(colors, entry),
        title: milestone?.title ?? goal.goal.title,
        struck: milestone?.isDone ?? goal.goal.isCompleted,
        detail: milestone == null
            ? l10n.calendarGoalDue
            : l10n.calendarMilestoneDue(goal.goal.title),
        leading: VIconView(
          milestone == null ? VIcon.goals : VIcon.flag,
          size: 21,
          color: colors.hue(goal.goal.hue),
        ),
        onTap: () => context.push('/goals/${goal.id}'),
      ),
      HabitAgenda(:final progress) => _Line(
        color: agendaColor(colors, entry),
        title: progress.habit.name,
        detail: progress.isDoneOn(day) ? l10n.calendarHabitDone : l10n.navHabits,
        leading: HabitCheck(progress: progress, day: day, size: 40),
        onTap: () => context.push('/habits/${progress.habit.id}'),
      ),
      RenewalAgenda(:final subscription) => _Line(
        color: agendaColor(colors, entry),
        title: subscription.name,
        detail:
            '${subscription.isIncome ? l10n.subsIncome : l10n.calendarRenewal}'
            '  ·  ${fmt.money(subscription.amount)}',
        leading: VIconView(VIcon.repeat, size: 21, color: colors.hue(subscription.hue)),
        onTap: () => context.push('/finance/subscriptions'),
      ),
    };
  }
}

class _Line extends StatelessWidget {
  const _Line({
    required this.color,
    required this.title,
    required this.detail,
    required this.leading,
    required this.onTap,
    this.struck = false,
  });

  final Color color;
  final String title;
  final String detail;
  final Widget leading;
  final VoidCallback onTap;
  final bool struck;

  @override
  Widget build(BuildContext context) => GlassPanel(
    radius: 20,
    padding: const EdgeInsetsDirectional.fromSTEB(10, 7, 16, 7),
    onTap: onTap,
    child: ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 46),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 30,
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2)),
          ),
          SizedBox(width: 54, child: Center(child: leading)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                FitText.words(
                  title,
                  maxLines: 3,
                  style: context.text.bodyStrong.copyWith(
                    color: struck ? context.colors.inkFaint : null,
                    decoration: struck ? TextDecoration.lineThrough : null,
                  ),
                ),
                Text(
                  detail,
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
  );
}

/// An event with its date, for lists that span several days.
class EventTile extends StatelessWidget {
  const EventTile({super.key, required this.date, required this.today});

  final EventDate date;
  final Day today;

  @override
  Widget build(BuildContext context) {
    final fmt = context.fmt;
    final event = date.event;
    final day = Day.max(date.startDay, today);
    return GlassPanel(
      radius: 20,
      padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 16, 10),
      onTap: () => showEventEditor(context, date: date),
      child: Row(
        children: [
          DateTab(day: day, hue: event.hue),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FitText.words(event.title, maxLines: 2, style: context.text.bodyStrong),
                Text(
                  [
                    fmt.relative(day, today),
                    eventTime(fmt, event),
                    if (event.location.isNotEmpty) event.location,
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
    );
  }
}

/// A small tear-off calendar page.
class DateTab extends StatelessWidget {
  const DateTab({super.key, required this.day, required this.hue});

  final Day day;
  final Hue hue;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      width: 46,
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: colors.hue(hue).withValues(alpha: 0.2),
      ),
      child: Column(
        children: [
          FitText(
            context.fmt.shortMonth(day),
            textScaler: MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.2),
            style: context.text.micro.copyWith(color: colors.hueInk(hue)),
          ),
          Text(
            '${day.day}',
            textScaler: MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.2),
            style: context.text.figure.copyWith(fontSize: 18),
          ),
        ],
      ),
    );
  }
}
