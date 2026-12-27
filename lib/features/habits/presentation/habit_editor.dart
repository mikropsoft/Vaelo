import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/reminder_field.dart';
import '../../../core/widgets/save_once.dart';
import '../../../core/widgets/text_field.dart';
import '../../../core/widgets/unsaved_guard.dart';
import '../../categories/domain/category.dart';
import '../../categories/presentation/category_field.dart';
import '../../goals/presentation/goal_field.dart';
import '../../tasks/presentation/recurrence_sheet.dart' show WeekdayPicker;
import '../domain/habit.dart';

Future<int?> showHabitEditor(BuildContext context, {Habit? habit, int? goalId}) => showVSheet(
  context,
  builder: (context) => HabitEditor(habit: habit, goalId: goalId),
);

class HabitEditor extends ConsumerStatefulWidget {
  const HabitEditor({super.key, this.habit, this.goalId});

  final Habit? habit;

  /// The goal a new habit is meant for.
  final int? goalId;

  @override
  ConsumerState<HabitEditor> createState() => _HabitEditorState();
}

class _HabitEditorState extends ConsumerState<HabitEditor> with SaveOnce {
  late final Habit? _habit = widget.habit;
  late final _name = TextEditingController(text: _habit?.name ?? '');
  late final _description = TextEditingController(text: _habit?.description ?? '');
  late final _unit = TextEditingController(text: _habit?.unit ?? '');
  late Hue _hue = _habit?.hue ?? Hue.tide;
  late VIcon _icon = _habit == null ? VIcon.spark : VIcon.parse(_habit.icon);
  late int? _categoryId = _habit?.categoryId;
  late int? _goalId = _habit == null ? widget.goalId : _habit.goalId;
  late HabitCadence _cadence = _habit?.schedule.cadence ?? HabitCadence.daily;
  late Set<int> _weekdays = _habit?.schedule.weekdays.isNotEmpty ?? false
      ? _habit!.schedule.weekdays
      : {1, 3, 5};
  late int _perWeek = _savedAmount(HabitCadence.perWeek) ?? 3;
  late int _interval = _savedAmount(HabitCadence.interval) ?? 2;
  late int _target = _habit?.targetCount ?? 1;
  late bool _focusMinutes = _habit?.focusMinutes ?? false;
  late int? _reminder = _habit?.reminderMinutes;
  late Day _start = _habit?.startDay ?? ref.read(todayProvider);
  bool _submitted = false;
  bool _changed = false;

  @override
  void initState() {
    super.initState();
    for (final controller in [_name, _description, _unit]) {
      controller.addListener(() {
        _changed = true;
        if (_submitted) setState(() {});
      });
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    _unit.dispose();
    super.dispose();
  }

  int? _savedAmount(HabitCadence cadence) => switch (_habit?.schedule) {
    final schedule? when schedule.cadence == cadence => schedule.amount,
    _ => null,
  };

  static const _mostPerDay = 10000;

  /// Large amounts, such as minutes or millilitres, grow in larger steps.
  static int _targetStep(int value) => switch (value) {
    < 20 => 1,
    < 100 => 5,
    < 1000 => 50,
    _ => 500,
  };

  void _set(VoidCallback change) => setState(() {
    _changed = true;
    change();
  });

  HabitSchedule get _schedule => switch (_cadence) {
    HabitCadence.daily => const HabitSchedule.daily(),
    HabitCadence.weekdays => HabitSchedule.onWeekdays(_weekdays),
    HabitCadence.perWeek => HabitSchedule.timesPerWeek(_perWeek),
    HabitCadence.interval => HabitSchedule.everyDays(_interval),
  };

  Future<void> _save() async {
    setState(() => _submitted = true);
    if (_name.text.trim().isEmpty) return;
    await saveOnce(_store);
  }

  Future<void> _store() async {
    final id = await ref
        .read(habitRepositoryProvider)
        .save(
          HabitDraft(
            id: _habit?.id,
            name: _name.text,
            description: _description.text,
            categoryId: _categoryId,
            hue: _hue,
            icon: _icon.name,
            schedule: _schedule,
            targetCount: _target,
            // Kept while it is hidden, in case the target grows again.
            unit: _unit.text,
            focusMinutes: _focusMinutes,
            goalId: _goalId,
            startDay: _start,
            reminderMinutes: _reminder,
          ),
        );
    if (mounted) Navigator.of(context).pop(id);
  }

  Future<void> _pickReminder() async {
    final picked = await pickTime(
      context,
      initial: _reminder,
      title: context.l10n.habitsFieldReminder,
      clearable: true,
    );
    if (picked == null || !mounted) return;
    if (picked.value != null && !await ensureNotifications(context, ref)) return;
    _set(() => _reminder = picked.value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final color = context.colors.hue(_hue);

    return UnsavedGuard(
      dirty: () => _changed,
      child: VSheet(
        title: _habit == null ? l10n.habitsNew : l10n.habitsEdit,
        trailing: IconBadge(icon: _icon, color: color),
        footer: VButton(label: l10n.commonSave, expand: true, onTap: _save),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            VTextField(
              controller: _name,
              label: l10n.habitsFieldName,
              hint: l10n.habitsFieldNameHint,
              maxLength: 80,
              autofocus: _habit == null,
              error: _submitted && _name.text.trim().isEmpty ? l10n.commonRequired : null,
            ),
            const SizedBox(height: 18),
            FormBlock(
              label: l10n.habitsFieldSchedule,
              child: SegmentedGlass(
                value: _cadence,
                onChanged: (c) => _set(() => _cadence = c),
                segments: [
                  Segment(HabitCadence.daily, l10n.habitsScheduleDaily),
                  Segment(HabitCadence.weekdays, l10n.habitsScheduleWeekdays),
                  Segment(HabitCadence.perWeek, l10n.habitsSchedulePerWeek),
                  Segment(HabitCadence.interval, l10n.habitsScheduleInterval),
                ],
              ),
            ),
            AnimatedSize(
              duration: Motion.base,
              curve: Motion.ease,
              alignment: Alignment.topCenter,
              child: switch (_cadence) {
                HabitCadence.daily => const SizedBox(width: double.infinity),
                HabitCadence.weekdays => Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: WeekdayPicker(
                    selected: _weekdays,
                    onChanged: (d) => _set(() => _weekdays = d),
                  ),
                ),
                HabitCadence.perWeek => _amountRow(
                  l10n.habitsScheduleTimesPerWeek,
                  _perWeek,
                  1,
                  7,
                  (v) => _perWeek = v,
                ),
                HabitCadence.interval => _amountRow(
                  l10n.habitsScheduleEveryDays,
                  _interval,
                  2,
                  60,
                  (v) => _interval = v,
                ),
              },
            ),
            const SizedBox(height: 18),
            FormGroup(
              children: [
                FormRow(
                  icon: VIcon.checkbox,
                  label: l10n.habitsFieldTarget,
                  trailing: VStepper(
                    value: _target,
                    max: _mostPerDay,
                    stepAt: _targetStep,
                    decreaseLabel: l10n.commonDecrease,
                    increaseLabel: l10n.commonIncrease,
                    format: fmt.number,
                    onChanged: (v) => _set(() => _target = v),
                  ),
                ),
                if (_target > 1) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    child: VTextField(
                      controller: _unit,
                      hint: l10n.habitsFieldUnitHint,
                      label: l10n.habitsFieldUnit,
                      maxLength: 16,
                      textCapitalization: TextCapitalization.none,
                      textInputAction: TextInputAction.done,
                    ),
                  ),
                  FormRow(
                    icon: VIcon.focus,
                    label: l10n.habitsFocusMinutes,
                    detail: l10n.habitsFocusMinutesDetail,
                    trailing: VSwitch(
                      value: _focusMinutes,
                      label: l10n.habitsFocusMinutes,
                      onChanged: (v) => _set(() => _focusMinutes = v),
                    ),
                  ),
                ],
                FormRow(
                  icon: VIcon.bell,
                  label: l10n.habitsFieldReminder,
                  value: _reminder == null ? l10n.commonOff : fmt.time(_reminder!),
                  onTap: _pickReminder,
                ),
                FormRow(
                  icon: VIcon.calendar,
                  label: l10n.habitsFieldStart,
                  value: fmt.relative(_start, ref.watch(todayProvider)),
                  onTap: () async {
                    final picked = await pickDay(
                      context,
                      today: ref.read(todayProvider),
                      initial: _start,
                      title: l10n.habitsFieldStart,
                    );
                    if (picked?.value case final day?) _set(() => _start = day);
                  },
                ),
                CategoryField(
                  module: CategoryModule.habit,
                  categoryId: _categoryId,
                  onChanged: (id) => _set(() => _categoryId = id),
                ),
                GoalField(goalId: _goalId, onChanged: (id) => _set(() => _goalId = id)),
              ],
            ),
            const SizedBox(height: 18),
            FormBlock(
              label: l10n.habitsFieldColor,
              child: GlassPanel(
                shadow: false,
                padding: const EdgeInsets.all(10),
                child: HuePicker(value: _hue, onChanged: (h) => _set(() => _hue = h)),
              ),
            ),
            const SizedBox(height: 18),
            FormBlock(
              label: l10n.habitsFieldIcon,
              child: IconPicker(
                value: _icon,
                color: color,
                onChanged: (i) => _set(() => _icon = i),
              ),
            ),
            const SizedBox(height: 18),
            VTextField(
              controller: _description,
              label: l10n.habitsFieldDescription,
              hint: l10n.habitsFieldDescriptionHint,
              minLines: 2,
              maxLines: 5,
              maxLength: 500,
            ),
          ],
        ),
      ),
    );
  }

  Widget _stepper(int value, int min, int max, ValueChanged<int> assign) => VStepper(
    value: value,
    min: min,
    max: max,
    decreaseLabel: context.l10n.commonDecrease,
    increaseLabel: context.l10n.commonIncrease,
    onChanged: (v) => _set(() => assign(v)),
  );

  Widget _amountRow(String label, int value, int min, int max, ValueChanged<int> assign) =>
      Padding(
        padding: const EdgeInsets.only(top: 12),
        child: FormGroup(
          children: [FormRow(label: label, trailing: _stepper(value, min, max, assign))],
        ),
      );
}
