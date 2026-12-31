import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../domain/task.dart';
import '../domain/task_filters.dart';
import 'task_actions.dart';
import 'task_labels.dart';

/// A task on its own pane. What a swipe to either side does is up to the user.
class TaskTile extends ConsumerWidget {
  const TaskTile({
    super.key,
    required this.item,
    this.showDay = true,
    this.swipe = true,
    this.selected = false,
    this.onSelect,
  });

  final TaskItem item;
  final bool showDay;
  final bool swipe;

  /// While several tasks are picked, a tap picks this one instead of opening it.
  final bool selected;
  final VoidCallback? onSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final l10n = context.l10n;
    final task = item.task;
    final now = ref.watch(nowProvider);
    final today = ref.watch(todayProvider);
    final overdue = task.isOverdue(now);
    final priority = priorityColor(colors, task.priority);

    final tile = GlassPanel(
      radius: 22,
      padding: const EdgeInsetsDirectional.fromSTEB(5, 7, 16, 7),
      tint: selected ? colors.accent : null,
      onTap: onSelect ?? () => context.push('/tasks/${task.id}'),
      child: Row(
        children: [
          if (onSelect case final select?)
            VCheck(
              value: selected,
              squared: true,
              label: task.title,
              onChanged: (_) => select(),
            )
          else
            VCheck(
              value: task.isDone,
              color: task.priority == TaskPriority.none ? null : priority,
              label: task.isDone ? l10n.tasksReopen : l10n.tasksComplete,
              onChanged: (_) => toggleTask(context, ref, task),
            ),
          const SizedBox(width: 3),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _StruckTitle(title: task.title, struck: task.isDone),
                      ),
                      if (task.priority != TaskPriority.none && !task.isDone) ...[
                        const SizedBox(width: 8),
                        VIconView(
                          VIcon.flag,
                          size: 15,
                          color: priority,
                          semanticLabel: l10n.tasksPriorityLabel(
                            priorityLabel(l10n, task.priority),
                          ),
                        ),
                      ],
                    ],
                  ),
                  _Meta(item: item, overdue: overdue, showDay: showDay),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    if (!swipe || task.isDone || onSelect != null) return tile;
    final (forward, back) = ref.watch(
      settingsProvider.select((s) => (s.swipeForward, s.swipeBack)),
    );
    final direction = switch ((forward, back)) {
      (TaskSwipe.none, TaskSwipe.none) => null,
      (_, TaskSwipe.none) => DismissDirection.startToEnd,
      (TaskSwipe.none, _) => DismissDirection.endToStart,
      _ => DismissDirection.horizontal,
    };
    if (direction == null) return tile;
    Widget hint(TaskSwipe swipe, AlignmentDirectional alignment) => _SwipeHint(
      look: swipeLook(
        context,
        swipe,
        postponed: context.fmt.relative(task.postponed(today), today),
      ),
      alignment: alignment,
    );
    return Dismissible(
      key: ValueKey('swipe-${task.id}'),
      direction: direction,
      confirmDismiss: (direction) async {
        final swipe = direction == DismissDirection.startToEnd ? forward : back;
        await swipeTask(context, ref, item, swipe);
        return false;
      },
      background: hint(
        direction == DismissDirection.endToStart ? back : forward,
        direction == DismissDirection.endToStart
            ? AlignmentDirectional.centerEnd
            : AlignmentDirectional.centerStart,
      ),
      secondaryBackground: direction == DismissDirection.horizontal
          ? hint(back, AlignmentDirectional.centerEnd)
          : null,
      child: tile,
    );
  }
}

class _StruckTitle extends StatelessWidget {
  const _StruckTitle({required this.title, required this.struck});

  final String title;
  final bool struck;

  @override
  Widget build(BuildContext context) => AnimatedDefaultTextStyle(
    duration: Motion.base,
    style: context.text.bodyStrong.copyWith(
      color: struck ? context.colors.inkFaint : context.colors.ink,
      decoration: struck ? TextDecoration.lineThrough : TextDecoration.none,
      decorationColor: context.colors.inkFaint,
    ),
    child: FitText.words(title, maxLines: 3),
  );
}

class _Meta extends ConsumerWidget {
  const _Meta({required this.item, required this.overdue, required this.showDay});

  final TaskItem item;
  final bool overdue;
  final bool showDay;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final fmt = context.fmt;
    final task = item.task;
    final category = ref.watch(categoryByIdProvider)[task.categoryId];
    final today = ref.watch(todayProvider);
    final dueInk = overdue ? colors.danger : colors.inkSoft;

    final due = [
      if (task.dueDay != null && (showDay || overdue)) fmt.relative(task.dueDay!, today),
      if (task.dueMinutes != null) fmt.time(task.dueMinutes!),
    ].join(fmt.comma);

    final parts = <Widget>[
      if (due.isNotEmpty && !task.isDone)
        _MetaPart(icon: overdue ? VIcon.alert : VIcon.clock, text: due, color: dueInk),
      if (item.subtasks.isNotEmpty)
        _MetaPart(icon: VIcon.branch, text: '${item.subtasksDone}/${item.subtasks.length}'),
      if (task.recurrence != null) const _MetaPart(icon: VIcon.repeat),
      if (task.plannedMinutes case final planned? when !task.isDone)
        _MetaPart(icon: VIcon.focus, text: fmt.duration(planned)),
      if (category != null)
        _MetaPart(
          icon: VIcon.parse(category.icon),
          text: context.categoryName(category),
          iconColor: colors.hueInk(category.hue),
        ),
      for (final tag in item.tags.take(2)) _MetaPart(text: '#${tag.name}'),
    ];
    if (parts.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 5),
      child: Wrap(
        spacing: 12,
        runSpacing: 4,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: parts,
      ),
    );
  }
}

class _MetaPart extends StatelessWidget {
  const _MetaPart({this.icon, this.text, this.color, this.iconColor});

  final VIcon? icon;
  final String? text;
  final Color? color;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final ink = color ?? context.colors.inkSoft;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) VIconView(icon!, size: 14, color: iconColor ?? ink),
        if (icon != null && text != null) const SizedBox(width: 4),
        if (text != null)
          Flexible(
            child: Text(
              text!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.text.caption.copyWith(color: ink),
            ),
          ),
      ],
    );
  }
}

class _SwipeHint extends StatelessWidget {
  const _SwipeHint({required this.look, required this.alignment});

  final ({VIcon icon, String label, Color color}) look;
  final AlignmentDirectional alignment;

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: look.color.withValues(alpha: 0.18),
      borderRadius: BorderRadius.circular(22),
    ),
    padding: const EdgeInsets.symmetric(horizontal: 22),
    alignment: alignment,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        VIconView(look.icon, color: look.color),
        const SizedBox(width: 8),
        Text(look.label, style: context.text.label.copyWith(color: look.color)),
      ],
    ),
  );
}
