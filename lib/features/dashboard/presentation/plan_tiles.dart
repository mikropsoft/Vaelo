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
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pressable.dart';
import '../../calendar/presentation/agenda_tile.dart';
import '../../tasks/domain/task.dart';
import '../../tasks/presentation/task_actions.dart';
import '../../tasks/presentation/task_editor.dart';
import '../../tasks/presentation/task_labels.dart';
import '../domain/today_overview.dart';
import 'today_tile.dart';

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
        TileOutdent(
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
    return TodayTile(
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
            TileInvite(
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
    return TodayTile(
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
