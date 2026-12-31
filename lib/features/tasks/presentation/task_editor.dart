import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/domain/recurrence.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/reminder_field.dart';
import '../../../core/widgets/save_once.dart';
import '../../../core/widgets/sortable_column.dart';
import '../../../core/widgets/tag_field.dart';
import '../../../core/widgets/text_field.dart';
import '../../../core/widgets/unsaved_guard.dart';
import '../../categories/domain/category.dart';
import '../../categories/presentation/category_field.dart';
import '../../goals/presentation/goal_field.dart';
import '../domain/task.dart';
import 'recurrence_sheet.dart';
import 'task_labels.dart';

/// Creates a task that begins as [draft], or edits the one it belongs to.
/// Returns the task's id when saved.
Future<int?> showTaskEditor(
  BuildContext context, {
  TaskDraft draft = const TaskDraft(title: ''),
}) => showVSheet(context, builder: (context) => TaskEditor(draft: draft));

class TaskEditor extends ConsumerStatefulWidget {
  const TaskEditor({super.key, required this.draft});

  final TaskDraft draft;

  @override
  ConsumerState<TaskEditor> createState() => _TaskEditorState();
}

class _StepField {
  _StepField(String text, {this.id, this.done = false})
    : controller = TextEditingController(text: text);

  final int? id;
  final bool done;
  final TextEditingController controller;
}

class _TaskEditorState extends ConsumerState<TaskEditor> with SaveOnce {
  late final _title = TextEditingController(text: _draft.title);
  late final _description = TextEditingController(text: _draft.description);
  final _newStep = TextEditingController();
  final _newStepFocus = FocusNode();
  late TaskPriority _priority = _draft.priority;
  late int? _categoryId = _draft.categoryId;
  late int? _goalId = _draft.goalId;
  late Day? _dueDay = _draft.dueDay;
  late int? _dueMinutes = _draft.dueMinutes;
  late List<int> _reminders = [?_draft.reminderOffset, ..._draft.extraReminders];
  late Recurrence? _recurrence = _draft.recurrence;
  late RepeatEnd _repeatEnd = (until: _draft.untilDay, times: _draft.timesLeft);
  late int? _planned = _draft.plannedMinutes;
  late List<String> _tags = _draft.tags;
  late final List<_StepField> _steps = [
    for (final step in _draft.subtasks) _StepField(step.title, id: step.id, done: step.done),
  ];
  bool _submitted = false;
  bool _changed = false;

  TaskDraft get _draft => widget.draft;
  bool get _isNew => _draft.id == null;

  @override
  void initState() {
    super.initState();
    _title.addListener(_touch);
    _description.addListener(_touch);
  }

  void _touch() {
    _changed = true;
    if (_submitted) setState(() {});
  }

  void _set(VoidCallback change) => setState(() {
    _changed = true;
    change();
  });

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _newStep.dispose();
    _newStepFocus.dispose();
    for (final step in _steps) {
      step.controller.dispose();
    }
    super.dispose();
  }

  void _addStep() {
    final text = _newStep.text.trim();
    if (text.isEmpty) return;
    _set(() => _steps.add(_StepField(text)));
    _newStep.clear();
    _newStepFocus.requestFocus();
  }

  Future<void> _save() async {
    setState(() => _submitted = true);
    if (_title.text.trim().isEmpty) return;
    await saveOnce(_store);
  }

  Future<void> _store() async {
    final pendingStep = _newStep.text.trim();
    final id = await ref
        .read(taskRepositoryProvider)
        .save(
          TaskDraft(
            id: _draft.id,
            title: _title.text,
            description: _description.text,
            priority: _priority,
            categoryId: _categoryId,
            goalId: _goalId,
            dueDay: _dueDay,
            dueMinutes: _dueMinutes,
            reminderOffset: _reminders.firstOrNull,
            extraReminders: [..._reminders.skip(1)],
            recurrence: _recurrence,
            untilDay: _repeatEnd.until,
            timesLeft: _repeatEnd.times,
            plannedMinutes: _planned,
            tags: _tags,
            subtasks: [
              for (final step in _steps)
                SubtaskDraft(id: step.id, title: step.controller.text, done: step.done),
              if (pendingStep.isNotEmpty) SubtaskDraft(title: pendingStep),
            ],
          ),
        );
    if (mounted) Navigator.of(context).pop(id);
  }

  Future<void> _pickDay() async {
    final picked = await pickDay(
      context,
      today: ref.read(todayProvider),
      initial: _dueDay,
      title: context.l10n.tasksFieldDue,
      clearable: true,
    );
    if (picked == null) return;
    _set(() {
      _dueDay = picked.value;
      if (_dueDay == null) {
        _dueMinutes = null;
        _reminders = const [];
        _recurrence = null;
      }
    });
  }

  Future<void> _pickTime() async {
    final picked = await pickTime(context, initial: _dueMinutes, clearable: true);
    if (picked != null) _set(() => _dueMinutes = picked.value);
  }

  Future<void> _pickPlanned() async {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final picked = await pickOption<int?>(
      context,
      title: l10n.tasksFieldPlanned,
      selected: _planned,
      options: [
        PickOption(null, l10n.tasksNoPlanned),
        for (final minutes in {...plannedChoices, ?_planned}.toList()..sort())
          PickOption(minutes, fmt.duration(minutes)),
      ],
    );
    if (picked != null) _set(() => _planned = picked.value);
  }

  Future<void> _pickRepeatEnd() async {
    final Day today = ref.read(todayProvider);
    final picked = await pickRepeatEnd(
      context,
      initial: _repeatEnd,
      first: _dueDay ?? today,
      today: today,
    );
    if (picked != null) _set(() => _repeatEnd = picked);
  }

  Future<void> _pickRepeat() async {
    final Day day = _dueDay ?? ref.read(todayProvider);
    final picked = await pickRecurrence(context, initial: _recurrence, day: day);
    if (picked == null) return;
    _set(() {
      _recurrence = picked.value;
      if (_recurrence != null) _dueDay ??= day;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final today = ref.watch(todayProvider);

    return UnsavedGuard(
      dirty: () => _changed,
      child: VSheet(
        title: _isNew ? l10n.tasksNew : l10n.tasksEdit,
        footer: VButton(label: l10n.commonSave, expand: true, onTap: _save),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            VTextField(
              controller: _title,
              label: l10n.tasksFieldTitle,
              hint: l10n.tasksFieldTitleHint,
              maxLength: 160,
              autofocus: _isNew && _draft.title.isEmpty,
              textInputAction: TextInputAction.done,
              error: _submitted && _title.text.trim().isEmpty ? l10n.commonRequired : null,
            ),
            const SizedBox(height: 18),
            FormBlock(
              label: l10n.tasksFieldPriority,
              child: SegmentedGlass(
                value: _priority,
                onChanged: (p) => _set(() => _priority = p),
                segments: [
                  for (final p in TaskPriority.values) Segment(p, priorityLabel(l10n, p)),
                ],
              ),
            ),
            const SizedBox(height: 18),
            FormGroup(
              children: [
                FormRow(
                  icon: VIcon.calendar,
                  label: l10n.tasksFieldDue,
                  value: _dueDay == null ? l10n.tasksNoDate : fmt.relative(_dueDay!, today),
                  onTap: _pickDay,
                ),
                if (_dueDay != null) ...[
                  FormRow(
                    icon: VIcon.clock,
                    label: l10n.tasksFieldTime,
                    value: _dueMinutes == null ? l10n.tasksNoTime : fmt.time(_dueMinutes!),
                    onTap: _pickTime,
                  ),
                  RemindersField(
                    offsets: _reminders,
                    onChanged: (v) => _set(() => _reminders = v),
                  ),
                ],
                FormRow(
                  icon: VIcon.repeat,
                  label: l10n.tasksFieldRepeat,
                  value: recurrenceLabel(fmt, _recurrence),
                  onTap: _pickRepeat,
                ),
                if (_recurrence != null)
                  FormRow(
                    icon: VIcon.flag,
                    label: l10n.calendarFieldUntil,
                    value: repeatEndLabel(
                      fmt,
                      until: _repeatEnd.until,
                      times: _repeatEnd.times,
                    ),
                    onTap: _pickRepeatEnd,
                  ),
                FormRow(
                  icon: VIcon.focus,
                  label: l10n.tasksFieldPlanned,
                  value: _planned == null ? l10n.tasksNoPlanned : fmt.duration(_planned!),
                  onTap: _pickPlanned,
                ),
              ],
            ),
            const SizedBox(height: 18),
            FormGroup(
              children: [
                CategoryField(
                  module: CategoryModule.task,
                  categoryId: _categoryId,
                  onChanged: (id) => _set(() => _categoryId = id),
                ),
                GoalField(goalId: _goalId, onChanged: (id) => _set(() => _goalId = id)),
              ],
            ),
            const SizedBox(height: 18),
            VTextField(
              controller: _description,
              label: l10n.tasksFieldDescription,
              hint: l10n.tasksFieldDescriptionHint,
              minLines: 2,
              maxLines: 8,
              maxLength: 4000,
            ),
            const SizedBox(height: 18),
            FormBlock(label: l10n.tasksFieldSteps, child: _stepsEditor(context)),
            const SizedBox(height: 18),
            TagField(tags: _tags, onChanged: (tags) => _set(() => _tags = tags)),
          ],
        ),
      ),
    );
  }

  Widget _stepRow(BuildContext context, _StepField step, Widget handle) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      children: [
        if (_steps.length > 1) handle,
        Expanded(
          child: VTextField(
            controller: step.controller,
            maxLength: 160,
            onChanged: (_) => _changed = true,
            suffix: IconOrb(
              icon: VIcon.close,
              label: context.l10n.tasksStepRemove,
              size: 38,
              quiet: true,
              onTap: () {
                _set(() => _steps.remove(step));
                WidgetsBinding.instance.addPostFrameCallback((_) => step.controller.dispose());
              },
            ),
          ),
        ),
      ],
    ),
  );

  Widget _stepsEditor(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        SortableColumn(
          items: _steps,
          onMove: (from, to) => _set(() => _steps.insert(to, _steps.removeAt(from))),
          itemBuilder: (context, i, handle) => _stepRow(context, _steps[i], handle),
        ),
        VTextField(
          controller: _newStep,
          focusNode: _newStepFocus,
          hint: l10n.tasksStepHint,
          icon: VIcon.branch,
          maxLength: 160,
          textInputAction: TextInputAction.next,
          onSubmitted: (_) => _addStep(),
          suffix: IconOrb(icon: VIcon.plus, label: l10n.commonAdd, size: 38, onTap: _addStep),
        ),
      ],
    );
  }
}
