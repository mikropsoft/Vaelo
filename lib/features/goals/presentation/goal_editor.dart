import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/typed_text.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/save_once.dart';
import '../../../core/widgets/text_field.dart';
import '../../../core/widgets/unsaved_guard.dart';
import '../../categories/domain/category.dart';
import '../../categories/presentation/category_field.dart';
import '../domain/goal.dart';

Future<int?> showGoalEditor(BuildContext context, {GoalItem? item}) =>
    showVSheet(context, builder: (context) => GoalEditor(item: item));

class GoalEditor extends ConsumerStatefulWidget {
  const GoalEditor({super.key, this.item});

  final GoalItem? item;

  @override
  ConsumerState<GoalEditor> createState() => _GoalEditorState();
}

class _MilestoneField {
  _MilestoneField(String title, {this.id, this.dueDay})
    : controller = TextEditingController(text: title);

  final int? id;
  Day? dueDay;
  final TextEditingController controller;
}

class _GoalEditorState extends ConsumerState<GoalEditor> with SaveOnce {
  late final Goal? _goal = widget.item?.goal;
  late final _title = TextEditingController(text: _goal?.title ?? '');
  late final _description = TextEditingController(text: _goal?.description ?? '');
  late final _target = TextEditingController(
    text: _goal?.targetValue == null
        ? ''
        : ref.read(formatsProvider).numberInput(_goal!.targetValue!),
  );
  late final _startValue = TextEditingController(
    text: _goal?.tracking == GoalTracking.value
        ? ref.read(formatsProvider).numberInput(widget.item!.startValue)
        : '0',
  );
  late final _unit = TextEditingController(text: _goal?.unit ?? '');
  final _newMilestone = TextEditingController();
  final _newMilestoneFocus = FocusNode();
  late GoalHorizon _horizon = _goal?.horizon ?? GoalHorizon.short;
  late GoalTracking _tracking = _goal?.tracking ?? GoalTracking.milestones;
  late Hue _hue = _goal?.hue ?? Hue.gold;
  late int? _categoryId = _goal?.categoryId;
  late Day _start = _goal?.startDay ?? ref.read(todayProvider);
  late Day? _end = _goal?.endDay;
  late final List<_MilestoneField> _milestones = [
    for (final m in widget.item?.milestones ?? const <Milestone>[])
      _MilestoneField(m.title, id: m.id, dueDay: m.dueDay),
  ];
  bool _submitted = false;
  bool _changed = false;

  @override
  void initState() {
    super.initState();
    for (final controller in [_title, _description, _target, _startValue, _unit]) {
      controller.addListener(() {
        _changed = true;
        if (_submitted) setState(() {});
      });
    }
  }

  @override
  void dispose() {
    for (final controller in [
      _title,
      _description,
      _target,
      _startValue,
      _unit,
      _newMilestone,
    ]) {
      controller.dispose();
    }
    _newMilestoneFocus.dispose();
    for (final milestone in _milestones) {
      milestone.controller.dispose();
    }
    super.dispose();
  }

  void _set(VoidCallback change) => setState(() {
    _changed = true;
    change();
  });

  double? get _targetValue => ref.read(formatsProvider).readNumber(_target.text);
  double? get _firstValue => ref.read(formatsProvider).readNumber(_startValue.text);

  /// Null if the target is fine. A number may also fall, for example a weight.
  String? _targetError(AppLocalizations l10n) {
    final target = _targetValue;
    switch (_tracking) {
      case GoalTracking.milestones || GoalTracking.tasks:
        return null;
      case GoalTracking.habits:
        return target == null || target <= 0 ? l10n.goalsTargetInvalid : null;
      case GoalTracking.value:
        if (target == null) return l10n.goalsTargetInvalid;
        return target == (_firstValue ?? 0) ? l10n.goalsTargetSame : null;
    }
  }

  bool get _datesInvalid => _end != null && _end!.isBefore(_start);

  void _addMilestone() {
    final text = _newMilestone.text.trim();
    if (text.isEmpty) return;
    _set(() => _milestones.add(_MilestoneField(text)));
    _newMilestone.clear();
    _newMilestoneFocus.requestFocus();
  }

  Future<void> _save() async {
    setState(() => _submitted = true);
    final invalid = _targetError(context.l10n) != null;
    if (_title.text.trim().isEmpty || invalid || _datesInvalid) return;
    await saveOnce(_store);
  }

  Future<void> _store() async {
    final pending = _newMilestone.text.trim();
    final id = await ref
        .read(goalRepositoryProvider)
        .save(
          GoalDraft(
            id: _goal?.id,
            title: _title.text,
            description: _description.text,
            horizon: _horizon,
            tracking: _tracking,
            categoryId: _categoryId,
            hue: _hue,
            startDay: _start,
            endDay: _end,
            targetValue: _targetValue,
            startValue: _tracking == GoalTracking.value ? _firstValue ?? 0 : null,
            unit: _unit.text,
            milestones: [
              for (final m in _milestones)
                MilestoneDraft(id: m.id, title: m.controller.text, dueDay: m.dueDay),
              if (pending.isNotEmpty) MilestoneDraft(title: pending),
            ],
          ),
        );
    if (mounted) Navigator.of(context).pop(id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final today = ref.watch(todayProvider);
    final targetError = _submitted ? _targetError(l10n) : null;

    return UnsavedGuard(
      dirty: () => _changed,
      child: VSheet(
        title: _goal == null ? l10n.goalsNew : l10n.goalsEdit,
        footer: VButton(label: l10n.commonSave, expand: true, onTap: _save),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            VTextField(
              controller: _title,
              label: l10n.goalsFieldTitle,
              hint: l10n.goalsFieldTitleHint,
              maxLength: 120,
              autofocus: _goal == null,
              error: _submitted && _title.text.trim().isEmpty ? l10n.commonRequired : null,
            ),
            const SizedBox(height: 18),
            VTextField(
              controller: _description,
              label: l10n.goalsFieldDescription,
              hint: l10n.goalsFieldDescriptionHint,
              minLines: 2,
              maxLines: 6,
              maxLength: 2000,
            ),
            const SizedBox(height: 18),
            FormBlock(
              label: l10n.goalsFieldHorizon,
              child: SegmentedGlass(
                value: _horizon,
                onChanged: (h) => _set(() => _horizon = h),
                segments: [
                  Segment(GoalHorizon.short, l10n.goalsShortTerm),
                  Segment(GoalHorizon.long, l10n.goalsLongTerm),
                ],
              ),
            ),
            const SizedBox(height: 18),
            FormGroup(
              children: [
                FormRow(
                  icon: VIcon.calendar,
                  label: l10n.goalsFieldStart,
                  value: fmt.relative(_start, today),
                  onTap: () async {
                    final picked = await pickDay(context, today: today, initial: _start);
                    if (picked?.value case final day?) _set(() => _start = day);
                  },
                ),
                FormRow(
                  icon: VIcon.flag,
                  label: l10n.goalsFieldEnd,
                  value: _end == null ? l10n.goalsFieldNoEnd : fmt.date(_end!),
                  detail: _submitted && _datesInvalid ? l10n.goalsEndBeforeStart : null,
                  danger: _submitted && _datesInvalid,
                  onTap: () async {
                    final picked = await pickDay(
                      context,
                      today: today,
                      initial: _end,
                      first: _start,
                      title: l10n.goalsFieldEnd,
                      clearable: true,
                    );
                    if (picked != null) _set(() => _end = picked.value);
                  },
                ),
                CategoryField(
                  module: CategoryModule.goal,
                  categoryId: _categoryId,
                  onChanged: (id) => _set(() => _categoryId = id),
                ),
              ],
            ),
            const SizedBox(height: 18),
            FormBlock(
              label: l10n.goalsFieldTracking,
              child: SegmentedGlass(
                value: _tracking,
                onChanged: (t) => _set(() => _tracking = t),
                segments: [
                  Segment(GoalTracking.milestones, l10n.goalsTrackMilestones),
                  Segment(GoalTracking.tasks, l10n.goalsTrackTasks),
                  Segment(GoalTracking.habits, l10n.navHabits),
                  Segment(GoalTracking.value, l10n.goalsTrackValue),
                ],
              ),
            ),
            if (_tracking == GoalTracking.habits) ...[
              const SizedBox(height: 14),
              _number(_target, l10n.goalsFieldTimes, error: targetError),
              const SizedBox(height: 8),
              Text(l10n.goalsHabitsHint, style: context.text.caption),
            ],
            if (_tracking == GoalTracking.value) ...[
              const SizedBox(height: 14),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _number(_startValue, l10n.goalsFieldStartValue)),
                  const SizedBox(width: 12),
                  Expanded(child: _number(_target, l10n.goalsFieldTarget, error: targetError)),
                ],
              ),
              const SizedBox(height: 14),
              VTextField(
                controller: _unit,
                label: l10n.goalsFieldUnit,
                hint: l10n.goalsFieldUnitHint,
                textCapitalization: TextCapitalization.none,
                maxLength: 12,
              ),
            ],
            const SizedBox(height: 18),
            FormBlock(
              label: l10n.goalsFieldMilestones,
              child: _milestoneEditor(context, today),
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
          ],
        ),
      ),
    );
  }

  Widget _number(TextEditingController controller, String label, {String? error}) => VTextField(
    controller: controller,
    label: label,
    keyboardType: const TextInputType.numberWithOptions(decimal: true),
    inputFormatters: const [DecimalFormatter()],
    maxLength: 12,
    error: error,
  );

  Widget _milestoneEditor(BuildContext context, Day today) {
    final l10n = context.l10n;
    return Column(
      children: [
        for (final milestone in _milestones)
          Padding(
            key: ObjectKey(milestone),
            padding: const EdgeInsets.only(bottom: 8),
            child: VTextField(
              controller: milestone.controller,
              maxLength: 120,
              onChanged: (_) => _changed = true,
              suffix: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (milestone.dueDay != null)
                    Text(context.fmt.shortDate(milestone.dueDay!), style: context.text.caption),
                  const SizedBox(width: 6),
                  IconOrb(
                    icon: VIcon.calendar,
                    label: l10n.pickerDate,
                    size: 38,
                    active: milestone.dueDay != null,
                    onTap: () async {
                      final picked = await pickDay(
                        context,
                        today: today,
                        initial: milestone.dueDay,
                        clearable: true,
                      );
                      if (picked != null) _set(() => milestone.dueDay = picked.value);
                    },
                  ),
                  const SizedBox(width: 4),
                  IconOrb(
                    icon: VIcon.close,
                    label: l10n.goalsMilestoneRemove,
                    size: 38,
                    quiet: true,
                    onTap: () {
                      _set(() => _milestones.remove(milestone));
                      WidgetsBinding.instance.addPostFrameCallback(
                        (_) => milestone.controller.dispose(),
                      );
                    },
                  ),
                  const SizedBox(width: 6),
                ],
              ),
            ),
          ),
        VTextField(
          controller: _newMilestone,
          focusNode: _newMilestoneFocus,
          hint: l10n.goalsMilestoneHint,
          icon: VIcon.flag,
          maxLength: 120,
          textInputAction: TextInputAction.next,
          onSubmitted: (_) => _addMilestone(),
          suffix: Padding(
            padding: const EdgeInsetsDirectional.only(end: 6),
            child: IconOrb(
              icon: VIcon.plus,
              label: l10n.commonAdd,
              size: 38,
              onTap: _addMilestone,
            ),
          ),
        ),
      ],
    );
  }
}
