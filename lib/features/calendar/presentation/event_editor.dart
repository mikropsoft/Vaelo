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
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/reminder_field.dart';
import '../../../core/widgets/text_field.dart';
import '../../../core/widgets/unsaved_guard.dart';
import '../domain/calendar_event.dart';

Future<void> showEventEditor(BuildContext context, {CalendarEvent? event, Day? day}) =>
    showVSheet<void>(
      context,
      builder: (context) => EventEditor(event: event, day: day),
    );

class EventEditor extends ConsumerStatefulWidget {
  const EventEditor({super.key, this.event, this.day});

  final CalendarEvent? event;
  final Day? day;

  @override
  ConsumerState<EventEditor> createState() => _EventEditorState();
}

class _EventEditorState extends ConsumerState<EventEditor> {
  late final _event = widget.event;
  late final _title = TextEditingController(text: _event?.title ?? '');
  late final _location = TextEditingController(text: _event?.location ?? '');
  late final _notes = TextEditingController(text: _event?.description ?? '');
  late Day _startDay = _event?.startDay ?? widget.day ?? ref.read(todayProvider);
  late Day _endDay = _event?.endDay ?? _startDay;
  late bool _allDay = _event?.isAllDay ?? false;
  late int _start = _event?.startMinutes ?? _nextHour();
  late int _end = _event?.endMinutes ?? (_start + 60).clamp(0, 1439);
  late Hue _hue = _event?.hue ?? Hue.sky;
  late int? _reminder = _event?.reminderOffset;
  bool _submitted = false;
  bool _saving = false;
  bool _changed = false;

  int _nextHour() => ((ref.read(nowProvider).hour + 1) * 60).clamp(0, 23 * 60);

  @override
  void initState() {
    super.initState();
    for (final controller in [_title, _location, _notes]) {
      controller.addListener(() {
        _changed = true;
        if (_submitted) setState(() {});
      });
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _location.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _set(VoidCallback change) => setState(() {
    _changed = true;
    change();
  });

  bool get _endInvalid =>
      _endDay.isBefore(_startDay) || !_allDay && _endDay == _startDay && _end < _start;

  Future<void> _save() async {
    setState(() => _submitted = true);
    if (_title.text.trim().isEmpty || _endInvalid || _saving) return;
    _saving = true;
    await ref
        .read(eventRepositoryProvider)
        .save(
          EventDraft(
            id: _event?.id,
            title: _title.text,
            description: _notes.text,
            location: _location.text,
            startDay: _startDay,
            endDay: _endDay,
            startMinutes: _allDay ? null : _start,
            endMinutes: _allDay ? null : _end,
            hue: _hue,
            reminderOffset: _reminder,
          ),
        );
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final l10n = context.l10n;
    final ok = await confirmAction(
      context,
      title: l10n.calendarDeleteTitle,
      message: l10n.calendarDeleteMessage,
      confirmLabel: l10n.commonDelete,
    );
    if (!ok) return;
    await ref.read(eventRepositoryProvider).delete(_event!.id);
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _pickStartDay() async {
    final picked = await pickDay(
      context,
      today: ref.read(todayProvider),
      initial: _startDay,
      title: context.l10n.calendarFieldStarts,
    );
    if (picked?.value case final day?) {
      _set(() {
        final length = _endDay.difference(_startDay);
        _startDay = day;
        _endDay = day.addDays(length < 0 ? 0 : length);
      });
    }
  }

  Future<void> _pickEndDay() async {
    final picked = await pickDay(
      context,
      today: ref.read(todayProvider),
      initial: _endDay,
      first: _startDay,
      title: context.l10n.calendarFieldEnds,
    );
    if (picked?.value case final day?) _set(() => _endDay = day);
  }

  Future<void> _pickTime({required bool start}) async {
    final picked = await pickTime(context, initial: start ? _start : _end);
    if (picked?.value case final minutes?) {
      _set(() {
        if (start) {
          final length = _end - _start;
          _start = minutes;
          if (length > 0 && _startDay == _endDay) _end = (minutes + length).clamp(0, 1439);
        } else {
          _end = minutes;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final today = ref.watch(todayProvider);
    final endError = _submitted && _endInvalid;

    Widget moment({
      required String label,
      required Day day,
      required int minutes,
      required bool start,
    }) => Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(18, 8, 10, 8),
      child: Row(
        children: [
          Expanded(flex: 2, child: FitText(label, style: context.text.body)),
          const SizedBox(width: 10),
          Expanded(
            flex: 5,
            child: Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              runSpacing: 8,
              children: [
                VChip(
                  label: fmt.relative(day, today),
                  onTap: start ? _pickStartDay : _pickEndDay,
                ),
                if (!_allDay)
                  VChip(
                    label: fmt.time(minutes),
                    onTap: () => _pickTime(start: start),
                  ),
              ],
            ),
          ),
        ],
      ),
    );

    return UnsavedGuard(
      dirty: () => _changed,
      child: VSheet(
        title: _event == null ? l10n.calendarNewEvent : l10n.calendarEditEvent,
        trailing: _event == null
            ? null
            : IconOrb(icon: VIcon.trash, label: l10n.commonDelete, size: 42, onTap: _delete),
        footer: VButton(label: l10n.commonSave, expand: true, onTap: _save),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            VTextField(
              controller: _title,
              label: l10n.calendarFieldTitle,
              hint: l10n.calendarFieldTitleHint,
              maxLength: 120,
              autofocus: _event == null,
              error: _submitted && _title.text.trim().isEmpty ? l10n.commonRequired : null,
            ),
            const SizedBox(height: 18),
            FormGroup(
              children: [
                FormRow(
                  icon: VIcon.sun,
                  label: l10n.calendarFieldAllDay,
                  trailing: VSwitch(
                    value: _allDay,
                    label: l10n.calendarFieldAllDay,
                    onChanged: (v) => _set(() => _allDay = v),
                  ),
                ),
                moment(
                  label: l10n.calendarFieldStarts,
                  day: _startDay,
                  minutes: _start,
                  start: true,
                ),
                moment(
                  label: l10n.calendarFieldEnds,
                  day: _endDay,
                  minutes: _end,
                  start: false,
                ),
                if (endError) FormRow(label: l10n.calendarEndInvalid, danger: true),
                ReminderField(offset: _reminder, onChanged: (v) => _set(() => _reminder = v)),
              ],
            ),
            const SizedBox(height: 18),
            VTextField(
              controller: _location,
              label: l10n.calendarFieldLocation,
              hint: l10n.calendarFieldLocationHint,
              icon: VIcon.place,
              maxLength: 120,
            ),
            const SizedBox(height: 18),
            VTextField(
              controller: _notes,
              label: l10n.calendarFieldNotes,
              hint: l10n.calendarFieldNotesHint,
              minLines: 2,
              maxLines: 6,
              maxLength: 2000,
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
}
