import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/progress.dart';
import '../../../core/widgets/reminder_field.dart';
import '../../../core/widgets/states.dart';
import '../../../core/widgets/text_field.dart';
import '../../focus/domain/focus.dart';
import '../domain/task.dart';
import 'task_actions.dart';
import 'task_editor.dart';
import 'task_labels.dart';

class TaskDetailPage extends ConsumerWidget {
  const TaskDetailPage({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final tasks = ref.watch(tasksProvider);
    final item = tasks.value?.where((t) => t.id == id).firstOrNull;
    if (item == null) {
      return VPage(
        title: l10n.tasksDetail,
        slivers: [
          PageBox(
            child: tasks.hasValue
                ? EmptyState(
                    icon: VIcon.tasks,
                    title: l10n.commonMissingTitle,
                    message: l10n.commonMissingMessage,
                  )
                : const LoadingState(),
          ),
        ],
      );
    }

    final task = item.task;
    return VPage(
      title: l10n.tasksDetail,
      actions: [
        IconOrb(
          icon: VIcon.pen,
          label: l10n.commonEdit,
          onTap: () => showTaskEditor(context, draft: TaskDraft.of(item)),
        ),
        IconOrb(
          icon: VIcon.copy,
          label: l10n.tasksDuplicate,
          onTap: () => duplicateTask(context, ref, item),
        ),
        IconOrb(
          icon: VIcon.trash,
          label: l10n.commonDelete,
          onTap: () async {
            if (await deleteTask(context, ref, task) && context.mounted) context.pop();
          },
        ),
      ],
      footer: Row(
        children: [
          if (!task.isDone) ...[
            IconOrb(
              icon: VIcon.focus,
              label: l10n.tasksStartFocus,
              size: 54,
              onTap: () => context.push('/focus?task=${task.id}'),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: VButton(
              label: task.isDone ? l10n.tasksReopen : l10n.tasksComplete,
              icon: task.isDone ? VIcon.repeat : VIcon.check,
              kind: task.isDone ? ButtonKind.glass : ButtonKind.primary,
              expand: true,
              onTap: () => toggleTask(context, ref, task),
            ),
          ),
        ],
      ),
      slivers: [
        PageBox(
          top: 6,
          child: Entrance(child: _Headline(item: item)),
        ),
        if (item.subtasks.isNotEmpty || !task.isDone)
          PageBox(
            top: 16,
            child: Entrance(index: 1, child: _Steps(item: item)),
          ),
        PageBox(
          top: 16,
          child: Entrance(index: 2, child: _Facts(item: item)),
        ),
      ],
    );
  }
}

class _Headline extends StatelessWidget {
  const _Headline({required this.item});

  final TaskItem item;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final task = item.task;
    return GlassPanel(
      padding: const EdgeInsets.all(22),
      tint: task.priority == TaskPriority.none ? null : priorityColor(colors, task.priority),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            task.title,
            style: context.text.title.copyWith(
              decoration: task.isDone ? TextDecoration.lineThrough : null,
              decorationColor: colors.inkFaint,
            ),
          ),
          if (task.description.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(task.description, style: context.text.bodySoft),
          ],
          if (item.tags.isNotEmpty) ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [for (final tag in item.tags) VChip(label: '#${tag.name}')],
            ),
          ],
        ],
      ),
    );
  }
}

class _Steps extends ConsumerStatefulWidget {
  const _Steps({required this.item});

  final TaskItem item;

  @override
  ConsumerState<_Steps> createState() => _StepsState();
}

class _StepsState extends ConsumerState<_Steps> {
  final _new = TextEditingController();
  final _newFocus = FocusNode();

  @override
  void dispose() {
    _new.dispose();
    _newFocus.dispose();
    super.dispose();
  }

  /// Adds the step and stays ready for the next one.
  void _add() {
    _newFocus.requestFocus();
    final title = _new.text;
    if (title.trim().isEmpty) return;
    _new.clear();
    unawaited(ref.read(taskRepositoryProvider).addSubtask(widget.item.id, title));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final item = widget.item;
    final steps = item.subtasks;
    return GlassPanel(
      padding: const EdgeInsetsDirectional.fromSTEB(10, 18, 18, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 10),
            child: Row(
              children: [
                Expanded(child: Text(l10n.tasksFieldSteps, style: context.text.heading)),
                if (steps.isNotEmpty)
                  Text(
                    l10n.tasksStepsProgress('${item.subtasksDone}', '${steps.length}'),
                    style: context.text.caption,
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (steps.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 10),
              child: ProgressBar(value: item.subtasksDone / steps.length),
            ),
            const SizedBox(height: 8),
          ],
          for (final step in steps)
            Row(
              children: [
                VCheck(
                  value: step.done,
                  size: 23,
                  squared: true,
                  label: step.title,
                  onChanged: (v) =>
                      ref.read(taskRepositoryProvider).setSubtaskDone(step.id, done: v),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: ExcludeSemantics(
                    child: Text(
                      step.title,
                      style: context.text.body.copyWith(
                        color: step.done ? context.colors.inkFaint : null,
                        decoration: step.done ? TextDecoration.lineThrough : null,
                        decorationColor: context.colors.inkFaint,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          if (!item.task.isDone)
            Padding(
              padding: EdgeInsetsDirectional.only(
                start: 10,
                top: steps.isEmpty ? 0 : 6,
                bottom: 8,
              ),
              child: VTextField(
                controller: _new,
                focusNode: _newFocus,
                hint: l10n.tasksStepHint,
                icon: VIcon.branch,
                maxLength: 160,
                textInputAction: TextInputAction.next,
                onSubmitted: (_) => _add(),
                suffix: IconOrb(icon: VIcon.plus, label: l10n.commonAdd, size: 38, onTap: _add),
              ),
            ),
        ],
      ),
    );
  }
}

class _Facts extends ConsumerWidget {
  const _Facts({required this.item});

  final TaskItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final colors = context.colors;
    final task = item.task;
    final today = ref.watch(todayProvider);
    final category = ref.watch(categoryByIdProvider)[task.categoryId];
    final goal = (ref.watch(goalsProvider).value ?? const [])
        .where((g) => g.id == task.goalId)
        .firstOrNull;
    final overdue = task.isOverdue(ref.watch(nowProvider));
    final focused = [
      for (final session in ref.watch(sessionsProvider).value ?? const <FocusSession>[])
        if (session.taskId == task.id) session.elapsedSeconds,
    ].sum;

    return FormGroup(
      children: [
        FormRow(
          icon: overdue ? VIcon.alert : VIcon.calendar,
          iconColor: overdue ? colors.danger : null,
          label: overdue ? l10n.tasksOverdue : l10n.tasksFieldDue,
          value: task.dueDay == null
              ? l10n.tasksNoDate
              : [
                  fmt.relative(task.dueDay!, today),
                  if (task.dueMinutes != null) fmt.time(task.dueMinutes!),
                ].join(fmt.comma),
          onTap: task.isDone ? null : () => moveTasks(context, ref, [task]),
        ),
        FormRow(
          icon: VIcon.flag,
          iconColor: priorityColor(colors, task.priority),
          label: l10n.tasksFieldPriority,
          value: priorityLabel(l10n, task.priority),
        ),
        if (task.recurrence != null)
          FormRow(
            icon: VIcon.repeat,
            label: l10n.tasksFieldRepeat,
            value: recurrenceLabel(fmt, task.recurrence),
          ),
        if (task.plannedMinutes != null || focused > 0)
          FormRow(
            icon: VIcon.focus,
            label: focused == 0 ? l10n.tasksFieldPlanned : l10n.reviewFocusTime,
            value: switch (task.plannedMinutes) {
              null => fmt.duration(focused ~/ 60),
              final planned when focused == 0 => fmt.duration(planned),
              final planned => l10n.goalsValueProgress(
                fmt.duration(focused ~/ 60),
                fmt.duration(planned),
              ),
            },
          ),
        if (task.reminders case final reminders when reminders.isNotEmpty)
          FormRow(
            icon: VIcon.bell,
            label: l10n.reminderField,
            value: reminders.length == 1 ? remindersLabel(fmt, reminders) : null,
            detail: reminders.length == 1 ? null : remindersLabel(fmt, reminders),
          ),
        if (category != null)
          FormRow(
            icon: VIcon.parse(category.icon),
            iconColor: colors.hueInk(category.hue),
            label: l10n.categoryField,
            value: context.categoryName(category),
          ),
        if (goal != null)
          FormRow(
            icon: VIcon.goals,
            iconColor: colors.hueInk(goal.goal.hue),
            label: l10n.tasksFieldGoal,
            value: goal.goal.title,
            onTap: () => context.push('/goals/${goal.id}'),
          ),
        FormRow(
          icon: VIcon.info,
          label: task.isDone
              ? l10n.tasksCompletedOn(fmt.relative(task.completedDay!, today))
              : l10n.tasksCreatedOn(fmt.relative(Day.of(task.createdAt), today)),
        ),
      ],
    );
  }
}
