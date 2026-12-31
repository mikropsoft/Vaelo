import 'package:flutter/widgets.dart';

import '../../../core/domain/day.dart';
import '../../../core/domain/recurrence.dart';
import '../../../core/icons/v_icons.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/pressable.dart';
import 'task_labels.dart';

/// [day] is the first date. Only what [canBeDone] can wait for that.
Future<Picked<Recurrence>?> pickRecurrence(
  BuildContext context, {
  required Recurrence? initial,
  required Day day,
  bool canBeDone = true,
}) => showVSheet(
  context,
  builder: (context) => _RecurrenceSheet(initial: initial, day: day, canBeDone: canBeDone),
);

typedef RepeatEnd = ({Day? until, int? times});

enum _EndKind { never, day, times }

/// Asks when something stops to repeat: never, on a day, or after some times.
Future<RepeatEnd?> pickRepeatEnd(
  BuildContext context, {
  required RepeatEnd initial,
  required Day first,
  required Day today,
}) async {
  final l10n = context.l10n;
  final kind = await pickOption<_EndKind>(
    context,
    title: l10n.calendarFieldUntil,
    selected: switch (initial) {
      (until: _?, times: _) => _EndKind.day,
      (until: _, times: _?) => _EndKind.times,
      _ => _EndKind.never,
    },
    options: [
      PickOption(_EndKind.never, l10n.goalsFieldNoEnd, icon: VIcon.repeat),
      PickOption(_EndKind.day, l10n.tasksRepeatEndDate, icon: VIcon.calendar),
      PickOption(_EndKind.times, l10n.tasksRepeatEndTimes, icon: VIcon.flag),
    ],
  );
  if (kind == null || !context.mounted) return null;
  switch (kind.value!) {
    case _EndKind.never:
      return (until: null, times: null);
    case _EndKind.day:
      final day = await pickDay(
        context,
        today: today,
        initial: initial.until,
        first: first,
        title: l10n.calendarFieldUntil,
      );
      return switch (day?.value) {
        null => null,
        final until => (until: until, times: null),
      };
    case _EndKind.times:
      final times = await showVSheet<int>(
        context,
        builder: (context) => _TimesSheet(initial: initial.times ?? 10),
      );
      return times == null ? null : (until: null, times: times);
  }
}

class _TimesSheet extends StatefulWidget {
  const _TimesSheet({required this.initial});

  final int initial;

  @override
  State<_TimesSheet> createState() => _TimesSheetState();
}

class _TimesSheetState extends State<_TimesSheet> {
  late int _times = widget.initial;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return VSheet(
      title: l10n.tasksRepeatEndTimes,
      footer: VButton(
        label: l10n.commonDone,
        expand: true,
        onTap: () => Navigator.of(context).pop(_times),
      ),
      child: Center(
        child: VStepper(
          value: _times,
          max: 366,
          decreaseLabel: l10n.commonDecrease,
          increaseLabel: l10n.commonIncrease,
          format: l10n.tasksRepeatTimes,
          onChanged: (times) => setState(() => _times = times),
        ),
      ),
    );
  }
}

class _RecurrenceSheet extends StatefulWidget {
  const _RecurrenceSheet({required this.initial, required this.day, required this.canBeDone});

  final Recurrence? initial;
  final Day day;
  final bool canBeDone;

  @override
  State<_RecurrenceSheet> createState() => _RecurrenceSheetState();
}

class _RecurrenceSheetState extends State<_RecurrenceSheet> {
  late RecurrenceUnit _unit = widget.initial?.unit ?? RecurrenceUnit.weekly;
  late int _interval = widget.initial?.interval ?? 1;
  late Set<int> _weekdays = widget.initial?.weekdays.isNotEmpty ?? false
      ? widget.initial!.weekdays
      : {widget.day.weekday};

  /// Null for the same date every month.
  late MonthWeekday? _monthWeekday = widget.initial?.monthWeekday?.movedTo(widget.day);
  late bool _afterDone = widget.initial?.afterDone ?? false;

  Recurrence get _value => Recurrence(
    unit: _unit,
    interval: _interval,
    weekdays: _unit == RecurrenceUnit.weekly && !_afterDone ? _weekdays : const {},
    monthWeekday: _unit == RecurrenceUnit.monthly && !_afterDone ? _monthWeekday : null,
    afterDone: _afterDone,
  );

  Future<void> _pickMonthDay() async {
    final fmt = context.fmt;
    final picked = await pickOption<MonthWeekday?>(
      context,
      title: context.l10n.tasksRepeatMonthly,
      selected: _monthWeekday,
      options: [
        PickOption(null, _monthDayLabel(fmt, null)),
        for (final weekday in MonthWeekday.of(widget.day))
          PickOption(weekday, _monthDayLabel(fmt, weekday)),
      ],
    );
    if (picked != null) setState(() => _monthWeekday = picked.value);
  }

  String _monthDayLabel(Formats fmt, MonthWeekday? weekday) => fmt.sentence(
    weekday == null
        ? fmt.l10n.tasksRepeatMonthDay(fmt.number(widget.day.day))
        : monthWeekdayLabel(fmt, weekday),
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
              if (_unit == RecurrenceUnit.monthly && !_afterDone)
                FormRow(
                  label: l10n.tasksRepeatWhichDay,
                  value: _monthDayLabel(context.fmt, _monthWeekday),
                  onTap: _pickMonthDay,
                ),
              if (widget.canBeDone)
                FormRow(
                  label: l10n.tasksRepeatAfterDone,
                  detail: l10n.tasksRepeatAfterDoneDetail,
                  trailing: VSwitch(
                    value: _afterDone,
                    label: l10n.tasksRepeatAfterDone,
                    onChanged: (v) => setState(() => _afterDone = v),
                  ),
                ),
            ],
          ),
          AnimatedSize(
            duration: Motion.base,
            curve: Motion.ease,
            alignment: Alignment.topCenter,
            child: _unit == RecurrenceUnit.weekly && !_afterDone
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
