import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/typed_text.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/charts.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/states.dart';
import '../../../core/widgets/text_field.dart';
import '../../habits/domain/habit_math.dart';
import '../../habits/presentation/habit_editor.dart';
import '../../habits/presentation/habits_page.dart';
import '../../tasks/domain/task.dart';
import '../../tasks/presentation/task_editor.dart';
import '../../tasks/presentation/task_tile.dart';
import '../../trash/presentation/trash_actions.dart';
import '../domain/goal.dart';
import 'goal_editor.dart';
import 'goal_widgets.dart';

class GoalDetailPage extends ConsumerWidget {
  const GoalDetailPage({super.key, required this.id});

  final int id;

  Future<void> _complete(BuildContext context, WidgetRef ref, Goal goal) async {
    await ref.read(goalRepositoryProvider).setCompleted(goal.id, completed: !goal.isCompleted);
    if (!goal.isCompleted && context.mounted) {
      Toasts.show(context, context.l10n.goalsCelebrate, icon: VIcon.trophy);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final goals = ref.watch(goalsProvider);
    final item = goals.value?.where((g) => g.id == id).firstOrNull;
    if (item == null) {
      return VPage(
        title: l10n.goalsDetail,
        slivers: [
          PageBox(
            child: goals.hasValue
                ? EmptyState(
                    icon: VIcon.goals,
                    title: l10n.commonMissingTitle,
                    message: l10n.commonMissingMessage,
                  )
                : const LoadingState(),
          ),
        ],
      );
    }

    final goal = item.goal;
    final ready = !goal.isCompleted && item.progress >= 1;
    return VPage(
      title: l10n.goalsDetail,
      actions: [
        IconOrb(
          icon: VIcon.pen,
          label: l10n.commonEdit,
          onTap: () => showGoalEditor(context, item: item),
        ),
        IconOrb(
          icon: VIcon.trash,
          label: l10n.commonDelete,
          onTap: () async {
            final deleted = await deleteToTrash(
              context,
              ref,
              title: l10n.goalsDeleteTitle,
              message: l10n.goalsDeleteMessage,
              delete: () => ref.read(goalRepositoryProvider).delete(goal.id),
            );
            if (deleted && context.mounted) context.pop();
          },
        ),
      ],
      footer: VButton(
        label: goal.isCompleted ? l10n.goalsReopen : l10n.goalsComplete,
        icon: goal.isCompleted ? VIcon.repeat : VIcon.trophy,
        kind: ready ? ButtonKind.primary : ButtonKind.glass,
        expand: true,
        onTap: () => _complete(context, ref, goal),
      ),
      slivers: [
        PageBox(top: 6, child: _Hero(item: item)),
        if (ready)
          PageBox(
            top: 14,
            child: Entrance(
              child: GlassPanel(
                tint: context.colors.success,
                child: Row(
                  children: [
                    IconBadge(icon: VIcon.trophy, color: context.colors.success),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l10n.goalsReadyTitle, style: context.text.bodyStrong),
                          Text(l10n.goalsReadyMessage, style: context.text.caption),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        if (goal.tracking == GoalTracking.value && !goal.isCompleted)
          PageBox(
            top: 14,
            child: Entrance(index: 1, child: _ValueEditor(item: item)),
          ),
        PageBox(
          top: 14,
          child: Entrance(index: 2, child: _Milestones(item: item)),
        ),
        PageBox(
          top: 14,
          child: Entrance(index: 3, child: _ProgressChart(item: item)),
        ),
        PageBox(
          child: SectionHeader(
            title: l10n.goalsLinkedTasks,
            trailing: LinkAction(
              label: l10n.goalsAddTask,
              onTap: () => showTaskEditor(
                context,
                draft: TaskDraft(title: '', goalId: goal.id),
              ),
            ),
          ),
        ),
        PageBox(child: _LinkedTasks(goalId: goal.id)),
        PageBox(
          child: SectionHeader(
            title: l10n.goalsLinkedHabits,
            trailing: LinkAction(
              label: l10n.habitsNew,
              onTap: () => showHabitEditor(context, goalId: goal.id),
            ),
          ),
        ),
        PageBox(child: _LinkedHabits(goalId: goal.id)),
      ],
    );
  }
}

class _Hero extends ConsumerWidget {
  const _Hero({required this.item});

  final GoalItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goal = item.goal;
    final l10n = context.l10n;
    final fmt = context.fmt;
    final today = ref.watch(todayProvider);
    final deadline = goalDeadline(fmt, goal, today);
    final category = ref.watch(categoryByIdProvider)[goal.categoryId];
    return GlassPanel(
      tint: context.colors.hue(goal.hue),
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Hero(
                tag: 'goal-${goal.id}',
                flightShuttleBuilder: (_, _, _, from, _) => from.widget,
                child: GoalRing(item: item, size: 98),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FitText.words(goal.title, style: context.text.title.copyWith(fontSize: 22)),
                    const SizedBox(height: 6),
                    Text(goalProgressLabel(fmt, item), style: context.text.labelSoft),
                    if (deadline != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 3),
                        child: Text(
                          deadline.text,
                          style: context.text.caption.copyWith(
                            color: deadline.late ? context.colors.danger : null,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          if (goal.description.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(goal.description, style: context.text.bodySoft),
          ],
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              VChip(
                icon: VIcon.goals,
                label: goal.horizon == GoalHorizon.short
                    ? l10n.goalsShortTerm
                    : l10n.goalsLongTerm,
              ),
              VChip(
                icon: VIcon.calendar,
                label: goal.endDay == null
                    ? fmt.date(goal.startDay)
                    : '${fmt.shortDate(goal.startDay)} – ${fmt.date(goal.endDay!)}',
              ),
              if (category != null)
                VChip(icon: VIcon.parse(category.icon), label: context.categoryName(category)),
            ],
          ),
        ],
      ),
    );
  }
}

class _ValueEditor extends ConsumerStatefulWidget {
  const _ValueEditor({required this.item});

  final GoalItem item;

  @override
  ConsumerState<_ValueEditor> createState() => _ValueEditorState();
}

class _ValueEditorState extends ConsumerState<_ValueEditor> {
  late final _value = TextEditingController(
    text: ref.read(formatsProvider).numberInput(widget.item.currentValue),
  );
  bool _invalid = false;

  /// A past day the number belongs to, or null for today.
  Day? _day;

  @override
  void dispose() {
    _value.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final value = context.fmt.readNumber(_value.text);
    setState(() => _invalid = value == null);
    if (_invalid) return;
    FocusScope.of(context).unfocus();
    await ref.read(goalRepositoryProvider).setValue(widget.item.id, value!, day: _day);
    if (mounted) setState(() => _day = null);
  }

  Future<void> _pickDay() async {
    final Day today = ref.read(todayProvider);
    final picked = await pickDay(
      context,
      today: today,
      initial: _day ?? today,
      first: Day.min(widget.item.goal.startDay, today),
      last: today,
    );
    final day = picked?.value;
    if (day != null && mounted) setState(() => _day = day == today ? null : day);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // Large text leaves no room for the button inside the field.
    final below = AmountRow.isBelow(context);
    return GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          VTextField(
            controller: _value,
            label: [
              l10n.goalsCurrentValue,
              if (widget.item.goal.unit.isNotEmpty) '(${widget.item.goal.unit})',
            ].join(' '),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: const [DecimalFormatter()],
            textInputAction: TextInputAction.done,
            maxLength: 12,
            error: _invalid ? l10n.goalsTargetInvalid : null,
            onSubmitted: (_) => _save(),
            suffix: below
                ? null
                : Padding(
                    padding: const EdgeInsetsDirectional.only(end: 7),
                    child: VButton(label: l10n.goalsUpdateValue, compact: true, onTap: _save),
                  ),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: VChip(
              icon: VIcon.calendar,
              label: context.fmt.relative(
                _day ?? ref.watch(todayProvider),
                ref.watch(todayProvider),
              ),
              selected: _day != null,
              onTap: _pickDay,
            ),
          ),
          if (below) ...[
            const SizedBox(height: 10),
            VButton(
              label: l10n.goalsUpdateValue,
              kind: ButtonKind.glass,
              expand: true,
              onTap: _save,
            ),
          ],
        ],
      ),
    );
  }
}

class _Milestones extends ConsumerWidget {
  const _Milestones({required this.item});

  final GoalItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colors = context.colors;
    final today = ref.watch(todayProvider);
    return GlassPanel(
      padding: const EdgeInsetsDirectional.fromSTEB(10, 18, 18, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 10, bottom: 8),
            child: Text(l10n.goalsFieldMilestones, style: context.text.heading),
          ),
          if (item.milestones.isEmpty)
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(10, 0, 0, 8),
              child: Text(l10n.goalsNoMilestones, style: context.text.bodySoft),
            ),
          for (final milestone in item.milestones)
            Row(
              children: [
                VCheck(
                  value: milestone.isDone,
                  color: colors.hue(item.goal.hue),
                  label: milestone.title,
                  onChanged: (v) =>
                      ref.read(goalRepositoryProvider).setMilestoneDone(milestone.id, done: v),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: SplitRow(
                      lineGap: 1,
                      start: FitText.words(
                        milestone.title,
                        style: context.text.body.copyWith(
                          color: milestone.isDone ? colors.inkSoft : null,
                        ),
                      ),
                      end: switch (milestone.completedDay ?? milestone.dueDay) {
                        null => null,
                        final day => Text(
                          context.fmt.relative(day, today),
                          style: context.text.caption.copyWith(
                            color: !milestone.isDone && day.isBefore(today)
                                ? colors.danger
                                : null,
                          ),
                        ),
                      },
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

class _ProgressChart extends ConsumerWidget {
  const _ProgressChart({required this.item});

  final GoalItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final today = ref.watch(todayProvider);
    final goal = item.goal;
    final last = Day.min(goal.completedDay ?? today, today);
    final span = last.difference(goal.startDay);
    if (span < 1) return const SizedBox.shrink();
    final count = span < 11 ? span + 1 : 12;
    final points = [
      for (var i = 0; i < count; i++)
        () {
          final day = goal.startDay.addDays((span * i / (count - 1)).round());
          final labelled = i == 0 || i == count - 1 || i == (count - 1) ~/ 2;
          return ChartPoint(
            labelled ? fmt.shortDate(day) : '',
            item.progressAt(day),
            detail: fmt.shortDate(day),
          );
        }(),
    ];
    return GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.goalsChart, style: context.text.heading),
          const SizedBox(height: 22),
          LineChart(
            points: points,
            maxValue: 1,
            color: context.colors.hue(goal.hue),
            format: fmt.percent,
            semanticLabel: l10n.goalsChart,
          ),
        ],
      ),
    );
  }
}

class _LinkedHabits extends ConsumerWidget {
  const _LinkedHabits({required this.goalId});

  final int goalId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habits = [
      for (final habit
          in ref.watch(snapshotProvider).value?.habitProgress ?? const <HabitProgress>[])
        if (habit.habit.goalId == goalId) habit,
    ];
    if (habits.isEmpty) {
      return GlassPanel(child: Text(context.l10n.goalsNoHabits, style: context.text.bodySoft));
    }
    final today = ref.watch(todayProvider);
    return Column(
      children: [
        for (final habit in habits)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: HabitTile(progress: habit, day: today),
          ),
      ],
    );
  }
}

class _LinkedTasks extends ConsumerWidget {
  const _LinkedTasks({required this.goalId});

  final int goalId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = [
      for (final task in ref.watch(tasksProvider).value ?? const <TaskItem>[])
        if (task.task.goalId == goalId) task,
    ];
    if (tasks.isEmpty) {
      return GlassPanel(child: Text(context.l10n.goalsNoTasks, style: context.text.bodySoft));
    }
    return Column(
      children: [
        for (final task in tasks)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: TaskTile(item: task, swipe: false),
          ),
      ],
    );
  }
}
