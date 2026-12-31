import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';
import '../../../core/domain/recurrence.dart';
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
import '../../../core/widgets/save_once.dart';
import '../../../core/widgets/text_field.dart';
import '../../../core/widgets/unsaved_guard.dart';
import '../../tasks/presentation/recurrence_sheet.dart';
import '../../tasks/presentation/task_labels.dart';
import '../../trash/presentation/trash_actions.dart';
import '../domain/calendar_event.dart';

/// Which dates of a repeating event a change is meant for.
enum _Scope { one, following, all }

/// Creates an event on [day] at [minutes], or edits the event of [date].
Future<void> showEventEditor(BuildContext context, {EventDate? date, Day? day, int? minutes}) =>
    showVSheet<void>(
      context,
      builder: (context) => EventEditor(date: date, day: day, minutes: minutes),
    );

class EventEditor extends ConsumerStatefulWidget {
  const EventEditor({super.key, this.date, this.day, this.minutes});

  final EventDate? date;
  final Day? day;

  /// When a new event begins, or null for the next full hour.
  final int? minutes;

  @override
  ConsumerState<EventEditor> createState() => _EventEditorState();
}

class _EventEditorState extends ConsumerState<EventEditor> with SaveOnce {
  late final _event = widget.date?.event;
  late final _title = TextEditingController(text: _event?.title ?? '');
  late final _location = TextEditingController(text: _event?.location ?? '');
  late final _notes = TextEditingController(text: _event?.description ?? '');
  late Day _startDay = widget.date?.startDay ?? widget.day ?? ref.read(todayProvider);
  late Day _endDay = widget.date?.endDay ?? _startDay;
  late bool _allDay = _event?.isAllDay ?? false;
  late int _start = _event?.startMinutes ?? widget.minutes ?? _nextHour();
  late int _end = _event?.endMinutes ?? (_start + 60).clamp(0, 1439);
  late Hue _hue = _event?.hue ?? Hue.sky;
  late List<int> _reminders = _event?.reminders ?? const [];
  late Recurrence? _recurrence = _event?.recurrence;
  late Day? _until = _event?.untilDay;

  /// Whether another rhythm was chosen, as opposed to one that only follows the
  /// date.
  bool _newRhythm = false;
  bool _submitted = false;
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
    if (_title.text.trim().isEmpty || _endInvalid) return;
    final date = widget.date;
    final scope = date != null && date.event.repeats ? await _askScope(date) : _Scope.all;
    if (scope == null) return;
    await saveOnce(() => _store(scope));
  }

  Future<void> _store(_Scope scope) async {
    final date = widget.date;
    final repository = ref.read(eventRepositoryProvider);
    if (date == null || !date.event.repeats) {
      await repository.save(_draft(id: _event?.id));
    } else {
      final (id, day) = (date.event.id, date.startDay);
      await switch (scope) {
        _Scope.one => repository.replaceDate(id, day, _draft(repeats: false)),
        _Scope.following => repository.saveFollowing(_draft(id: id), from: day),
        _Scope.all => repository.saveSeries(_draft(id: id), from: day),
      };
    }
    if (mounted) Navigator.of(context).pop();
  }

  EventDraft _draft({int? id, bool repeats = true}) => EventDraft(
    id: id,
    title: _title.text,
    description: _notes.text,
    location: _location.text,
    startDay: _startDay,
    endDay: _endDay,
    startMinutes: _allDay ? null : _start,
    endMinutes: _allDay ? null : _end,
    hue: _hue,
    reminderOffset: _reminders.firstOrNull,
    extraReminders: [..._reminders.skip(1)],
    recurrence: !repeats
        ? null
        : _newRhythm || _event == null
        ? _recurrence
        : _event.recurrence,
    untilDay: repeats ? _until : null,
  );

  /// Which dates a change is meant for. A new rhythm cannot be meant for one
  /// date alone. Null if the question was left open.
  Future<_Scope?> _askScope(EventDate date) async {
    if (!_changed) return _Scope.all;
    final rhythm = _newRhythm || _until != _event!.untilDay;
    if (rhythm && date.startDay == date.event.startDay) return _Scope.all;
    final scope = await _pickScope(date, title: context.l10n.calendarSaveTitle, one: !rhythm);
    return mounted ? scope : null;
  }

  Future<_Scope?> _pickScope(EventDate date, {required String title, bool one = true}) async {
    final l10n = context.l10n;
    final day = context.fmt.shortDate(date.startDay);
    final picked = await pickOption<_Scope>(
      context,
      title: title,
      options: [
        if (one) PickOption(_Scope.one, l10n.calendarDeleteOne(day), icon: VIcon.calendar),
        if (date.startDay.isAfter(date.event.startDay))
          PickOption(_Scope.following, l10n.calendarDeleteFollowing(day), icon: VIcon.forward),
        PickOption(_Scope.all, l10n.calendarDeleteAll, icon: VIcon.repeat),
      ],
    );
    return picked?.value;
  }

  Future<void> _delete() async {
    final l10n = context.l10n;
    final date = widget.date!;
    if (date.event.repeats) {
      final scope = await _pickScope(date, title: l10n.calendarDeleteTitle);
      if (scope == null || !mounted) return;
      if (scope != _Scope.all) {
        return _deleteDate(date, following: scope == _Scope.following);
      }
    }
    final repository = ref.read(eventRepositoryProvider);
    final deleted = await deleteToTrash(
      context,
      ref,
      title: l10n.calendarDeleteTitle,
      message: l10n.calendarDeleteMessage,
      delete: () => repository.delete(date.event.id),
    );
    if (deleted && mounted) Navigator.of(context).pop();
  }

  Future<void> _deleteDate(EventDate date, {required bool following}) async {
    final place = await ref
        .read(eventRepositoryProvider)
        .deleteDate(date.event.id, date.startDay, following: following);
    if (!mounted) return;
    if (place != null) offerRestore(context, ref, [place]);
    Navigator.of(context).pop();
  }

  Future<void> _pickRepeat() async {
    final picked = await pickRecurrence(
      context,
      initial: _recurrence,
      day: _startDay,
      canBeDone: false,
    );
    if (picked == null) return;
    _set(() {
      _newRhythm = _newRhythm || picked.value != _recurrence?.plain;
      _recurrence = picked.value;
      if (_recurrence == null) _until = null;
    });
  }

  Future<void> _pickUntil() async {
    final picked = await pickDay(
      context,
      today: ref.read(todayProvider),
      initial: _until,
      first: _startDay,
      title: context.l10n.calendarFieldUntil,
      clearable: true,
    );
    if (picked != null) _set(() => _until = picked.value);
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
        // A series that would end before it begins keeps its length instead.
        if (_until case final until? when until.isBefore(day)) {
          _until = until.addDays(day.difference(_startDay));
        }
        _recurrence = _recurrence?.movedAlong(_startDay, day);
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
      padding: const EdgeInsetsDirectional.fromSTEB(18, 3, 10, 3),
      child: Row(
        children: [
          Expanded(flex: 2, child: FitText(label, style: context.text.body)),
          const SizedBox(width: 10),
          Expanded(
            flex: 5,
            child: Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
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
                    value: _until == null ? l10n.goalsFieldNoEnd : fmt.date(_until!),
                    onTap: _pickUntil,
                  ),
                RemindersField(
                  offsets: _reminders,
                  onChanged: (v) => _set(() => _reminders = v),
                ),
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
