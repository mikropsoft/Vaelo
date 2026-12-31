import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/save_once.dart';
import '../../../core/widgets/unsaved_guard.dart';
import '../domain/focus.dart';
import 'focus_aim.dart';

/// Corrects [session], or adds one that was not timed.
Future<void> showSessionEditor(BuildContext context, [FocusSession? session]) =>
    showVSheet<void>(context, builder: (_) => _SessionEditor(session: session));

class _SessionEditor extends ConsumerStatefulWidget {
  const _SessionEditor({this.session});

  final FocusSession? session;

  @override
  ConsumerState<_SessionEditor> createState() => _SessionEditorState();
}

class _SessionEditorState extends ConsumerState<_SessionEditor> with SaveOnce {
  late final DateTime _now = ref.read(clockProvider)();
  late int _minutes = switch (widget.session) {
    final session? => session.elapsedSeconds ~/ 60,
    null => ref.read(settingsProvider).focusPlan.focusMinutes,
  };
  late DateTime _start =
      widget.session?.startedAt.toLocal() ?? _now.subtract(Duration(minutes: _minutes));
  late FocusAim _aim = widget.session?.aim ?? noFocusAim;
  bool _changed = false;

  Day get _day => Day.of(_start);
  bool get _isOver => !_start.add(Duration(minutes: _minutes)).isAfter(_now);

  void _set(VoidCallback change) => setState(() {
    _changed = true;
    change();
  });

  Future<void> _save() => saveOnce(() async {
    await ref
        .read(focusRepositoryProvider)
        .saveSession(
          FocusSessionDraft(
            id: widget.session?.id,
            startedAt: _start,
            minutes: _minutes,
            aim: _aim,
          ),
        );
    if (mounted) Navigator.of(context).pop();
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final today = ref.watch(todayProvider);
    final minutes = _start.hour * 60 + _start.minute;
    return UnsavedGuard(
      dirty: () => _changed,
      child: VSheet(
        title: widget.session == null ? l10n.focusSessionAdd : l10n.focusSessionEdit,
        footer: VButton(label: l10n.commonSave, expand: true, onTap: _isOver ? _save : null),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FormGroup(
              children: [
                FormRow(
                  icon: _aim.habitId == null ? VIcon.tasks : VIcon.habits,
                  label: l10n.focusTask,
                  value: ref.watch(focusAimNameProvider(_aim)) ?? l10n.focusTaskNone,
                  onTap: () async {
                    final aim = await pickFocusAim(context, ref, _aim);
                    if (aim != null && mounted) _set(() => _aim = aim);
                  },
                ),
                FormRow(
                  icon: VIcon.calendar,
                  label: l10n.financeFieldDay,
                  value: fmt.relative(_day, today),
                  onTap: () async {
                    final picked = await pickDay(
                      context,
                      today: today,
                      initial: _day,
                      last: today,
                    );
                    if (picked?.value case final day? when mounted) {
                      _set(() => _start = day.at(minutes));
                    }
                  },
                ),
                FormRow(
                  icon: VIcon.clock,
                  label: l10n.calendarFieldStarts,
                  value: fmt.timeOf(_start),
                  onTap: () async {
                    final picked = await pickTime(context, initial: minutes);
                    if (picked?.value case final time? when mounted) {
                      _set(() => _start = _day.at(time));
                    }
                  },
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(18, 9, 10, 9),
                  child: SplitRow(
                    start: Text(l10n.focusSessionLength, style: context.text.label),
                    end: VStepper(
                      value: _minutes,
                      min: 1,
                      max: ActiveFocus.longest.inMinutes,
                      stepAt: (value) => value < 10 ? 1 : 5,
                      decreaseLabel: l10n.commonDecrease,
                      increaseLabel: l10n.commonIncrease,
                      format: fmt.duration,
                      onChanged: (value) => _set(() => _minutes = value),
                    ),
                  ),
                ),
              ],
            ),
            if (!_isOver)
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 6, top: 8),
                child: Text(
                  l10n.focusSessionAhead,
                  style: context.text.caption.copyWith(color: context.colors.danger),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
