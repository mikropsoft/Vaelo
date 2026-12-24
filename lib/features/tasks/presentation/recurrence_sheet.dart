import 'package:flutter/widgets.dart';

import '../../../core/domain/day.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/pressable.dart';
import '../domain/recurrence.dart';
import 'task_labels.dart';

Future<Picked<Recurrence>?> pickRecurrence(
  BuildContext context, {
  required Recurrence? initial,
  required Day day,
}) => showVSheet(
  context,
  builder: (context) => _RecurrenceSheet(initial: initial, day: day),
);

class _RecurrenceSheet extends StatefulWidget {
  const _RecurrenceSheet({required this.initial, required this.day});

  final Recurrence? initial;
  final Day day;

  @override
  State<_RecurrenceSheet> createState() => _RecurrenceSheetState();
}

class _RecurrenceSheetState extends State<_RecurrenceSheet> {
  late RecurrenceUnit _unit = widget.initial?.unit ?? RecurrenceUnit.weekly;
  late int _interval = widget.initial?.interval ?? 1;
  late Set<int> _weekdays = widget.initial?.weekdays.isNotEmpty ?? false
      ? widget.initial!.weekdays
      : {widget.day.weekday};

  Recurrence get _value => Recurrence(
    unit: _unit,
    interval: _interval,
    weekdays: _unit == RecurrenceUnit.weekly ? _weekdays : const {},
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return VSheet(
      title: l10n.tasksFieldRepeat,
      footer: Row(
        children: [
          if (widget.initial != null) ...[
            Expanded(
              child: VButton(
                label: l10n.tasksRepeatStop,
                kind: ButtonKind.glass,
                expand: true,
                onTap: () => Navigator.of(context).pop(const Picked<Recurrence>(null)),
              ),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: VButton(
              label: l10n.commonDone,
              expand: true,
              onTap: () => Navigator.of(context).pop(Picked(_value)),
            ),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SegmentedGlass(
            value: _unit,
            onChanged: (unit) => setState(() => _unit = unit),
            segments: [
              Segment(RecurrenceUnit.daily, l10n.tasksRepeatUnitDay),
              Segment(RecurrenceUnit.weekly, l10n.tasksRepeatUnitWeek),
              Segment(RecurrenceUnit.monthly, l10n.tasksRepeatUnitMonth),
              Segment(RecurrenceUnit.yearly, l10n.tasksRepeatUnitYear),
            ],
          ),
          const SizedBox(height: 16),
          FormGroup(
            children: [
              FormRow(
                label: l10n.tasksRepeatEvery,
                trailing: VStepper(
                  value: _interval,
                  max: 30,
                  decreaseLabel: l10n.commonDecrease,
                  increaseLabel: l10n.commonIncrease,
                  onChanged: (v) => setState(() => _interval = v),
                ),
              ),
            ],
          ),
          AnimatedSize(
            duration: Motion.base,
            curve: Motion.ease,
            alignment: Alignment.topCenter,
            child: _unit == RecurrenceUnit.weekly
                ? Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: FormBlock(
                      label: l10n.tasksRepeatWeekdays,
                      child: WeekdayPicker(
                        selected: _weekdays,
                        onChanged: (days) => setState(() => _weekdays = days),
                      ),
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
          const SizedBox(height: 18),
          Text(
            recurrenceLabel(context.fmt, _value),
            textAlign: TextAlign.center,
            style: context.text.labelSoft,
          ),
        ],
      ),
    );
  }
}

/// One toggle per weekday. At least one day stays selected.
class WeekdayPicker extends StatelessWidget {
  const WeekdayPicker({super.key, required this.selected, required this.onChanged});

  final Set<int> selected;
  final ValueChanged<Set<int>> onChanged;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      for (final (index, weekday) in context.fmt.weekdays.indexed) ...[
        if (index > 0) const SizedBox(width: 6),
        Expanded(
          child: Center(
            child: _WeekdayDot(
              weekday: weekday,
              selected: selected.contains(weekday),
              onTap: () {
                final next = {...selected};
                if (!next.remove(weekday)) next.add(weekday);
                if (next.isNotEmpty) onChanged(next);
              },
            ),
          ),
        ),
      ],
    ],
  );
}

class _WeekdayDot extends StatelessWidget {
  const _WeekdayDot({required this.weekday, required this.selected, required this.onTap});

  final int weekday;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Pressable(
      onTap: onTap,
      selected: selected,
      semanticLabel: context.fmt.weekday(Day(2024, 1, weekday)),
      excludeChildSemantics: true,
      scale: 0.9,
      child: AnimatedContainer(
        duration: Motion.quick,
        constraints: const BoxConstraints(minHeight: 44, maxWidth: 58),
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 3),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: selected ? colors.accentGradient : null,
          color: selected ? null : colors.glass,
          border: Border.all(color: selected ? const Color(0x00000000) : colors.hairline),
        ),
        child: FitText(
          context.fmt.weekdayName(weekday),
          style: context.text.label.copyWith(color: selected ? colors.onAccent : colors.ink),
        ),
      ),
    );
  }
}
