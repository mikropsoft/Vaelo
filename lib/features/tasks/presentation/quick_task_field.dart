import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/error_log.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/text_field.dart';
import '../domain/quick_task.dart';
import '../domain/task.dart';
import 'task_editor.dart';
import 'task_labels.dart';

/// One line that becomes a task, with what Vaelo reads out of it below.
class QuickTaskField extends ConsumerStatefulWidget {
  const QuickTaskField({
    super.key,
    required this.hint,
    required this.onAdded,
    required this.onEdit,
    this.usual,
    this.waiting = false,
  });

  final String hint;

  /// When a task is due if the line does not say it.
  final Day? usual;
  final ValueChanged<TaskDraft> onAdded;

  /// Gets the task so far, to go on with all of its fields.
  final ValueChanged<TaskDraft> onEdit;

  /// Whether the user has come to write, so that the keyboard opens at once.
  final bool waiting;

  @override
  ConsumerState<QuickTaskField> createState() => QuickTaskFieldState();
}

class QuickTaskFieldState extends ConsumerState<QuickTaskField> {
  final _line = TextEditingController();
  final _focus = FocusNode();

  /// Words that look like a day or a rhythm but belong to the title.
  String? _notDay;
  String? _notRepeat;
  bool _saving = false;

  @override
  void dispose() {
    _line.dispose();
    _focus.dispose();
    super.dispose();
  }

  QuickTask _read() => QuickTask.read(
    _line.text,
    words: ref.read(dayWordsProvider),
    repeats: ref.read(repeatWordsProvider),
    today: ref.read(todayProvider),
    notDay: _notDay,
    notRepeat: _notRepeat,
  );

  TaskDraft _draft(QuickTask quick) => quick.draft(ref.read(nowProvider), usual: widget.usual);

  void _clear() {
    _line.clear();
    _notDay = null;
    _notRepeat = null;
  }

  void edit() {
    final draft = _draft(_read());
    _clear();
    widget.onEdit(draft);
  }

  Future<void> add() async {
    if (_saving) return;
    final draft = _draft(_read());
    if (draft.title.isEmpty) return edit();
    _saving = true;
    final line = _line.text;
    _clear();
    try {
      await ref.read(taskRepositoryProvider).save(draft);
    } on Object catch (error, stack) {
      errorLog.add(error, stack, during: 'saving a quick task');
      if (!mounted) return;
      _line.text = line;
      Toasts.show(context, context.l10n.saveFailed, icon: VIcon.alert);
      return;
    } finally {
      _saving = false;
    }
    if (!mounted) return;
    _focus.requestFocus();
    widget.onAdded(draft);
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      VTextField(
        controller: _line,
        focusNode: _focus,
        autofocus: widget.waiting,
        hint: widget.hint,
        icon: VIcon.plus,
        maxLength: 160,
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => add(),
        suffix: IconOrb(icon: VIcon.pen, label: context.l10n.tasksNew, size: 38, onTap: edit),
      ),
      ListenableBuilder(
        listenable: Listenable.merge([_line, _focus]),
        builder: (context, _) => AnimatedSize(
          duration: Motion.quick,
          curve: Motion.ease,
          alignment: AlignmentDirectional.topStart,
          child: widget.waiting || _focus.hasFocus
              ? _preview(_read())
              : const SizedBox(width: double.infinity),
        ),
      ),
    ],
  );

  Widget _preview(QuickTask quick) => _QuickPreview(
    blank: _line.text.trim().isEmpty,
    draft: _draft(quick),
    onNoDay: switch (quick.dayText) {
      null => null,
      final text => () => setState(() => _notDay = text),
    },
    onNoRepeat: () => setState(() => _notRepeat = quick.repeatText),
  );
}

/// What Vaelo has read out of the line, or how to write it.
class _QuickPreview extends ConsumerWidget {
  const _QuickPreview({
    required this.blank,
    required this.draft,
    required this.onNoDay,
    required this.onNoRepeat,
  });

  final bool blank;
  final TaskDraft draft;

  /// Says that no day was meant. Null if the line has none.
  final VoidCallback? onNoDay;
  final VoidCallback onNoRepeat;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final colors = context.colors;
    final chips = [
      if (draft.recurrence case final repeat?)
        VChip(
          label: recurrenceLabel(fmt, repeat),
          icon: VIcon.repeat,
          selected: true,
          onRemove: onNoRepeat,
          removeLabel: l10n.tasksRepeatStop,
        ),
      if (draft.dueMinutes != null || onNoDay != null || draft.recurrence != null)
        VChip(
          label: switch ((
            fmt.relative(draft.dueDay!, ref.watch(todayProvider)),
            draft.dueMinutes,
          )) {
            (final day, final minutes?) => l10n.dayAtTime(day, fmt.time(minutes)),
            (final day, _) => day,
          },
          icon: draft.dueMinutes == null ? VIcon.calendar : VIcon.clock,
          selected: true,
          onRemove: onNoDay,
          removeLabel: l10n.tasksNoDate,
        ),
      if (draft.priority != TaskPriority.none)
        VChip(
          label: priorityLabel(l10n, draft.priority),
          icon: VIcon.flag,
          color: priorityColor(colors, draft.priority),
          selected: true,
        ),
      for (final tag in draft.tags) VChip(label: '#$tag', selected: true),
    ];
    if (!blank && chips.isEmpty) return const SizedBox(width: double.infinity);
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(4, 10, 4, 0),
      child: SizedBox(
        width: double.infinity,
        child: blank
            ? Text(l10n.tasksQuickHelp(fmt.time(18 * 60 + 30)), style: context.text.caption)
            : TextFieldTapRegion(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: chips,
                ),
              ),
      ),
    );
  }
}

/// Writes a task down in one line, from anywhere in the app.
Future<void> showQuickTask(BuildContext context) async {
  final more = await showVSheet<TaskDraft>(context, builder: (_) => const _QuickTaskSheet());
  if (more != null && context.mounted) await showTaskEditor(context, draft: more);
}

class _QuickTaskSheet extends ConsumerStatefulWidget {
  const _QuickTaskSheet();

  @override
  ConsumerState<_QuickTaskSheet> createState() => _QuickTaskSheetState();
}

class _QuickTaskSheetState extends ConsumerState<_QuickTaskSheet> {
  final _field = GlobalKey<QuickTaskFieldState>();

  void _added(TaskDraft draft) {
    final l10n = context.l10n;
    final day = draft.dueDay;
    Navigator.of(context).pop();
    Toasts.show(
      context,
      l10n.tasksQuickAdded(
        day == null ? l10n.tasksNoDate : context.fmt.relative(day, ref.read(todayProvider)),
      ),
      icon: VIcon.calendar,
    );
  }

  @override
  Widget build(BuildContext context) => VSheet(
    title: context.l10n.tasksNew,
    footer: VButton(
      label: context.l10n.commonAdd,
      expand: true,
      onTap: () => _field.currentState?.add(),
    ),
    child: QuickTaskField(
      key: _field,
      hint: context.l10n.tasksQuickAdd,
      usual: ref.watch(todayProvider),
      waiting: true,
      onAdded: _added,
      onEdit: (draft) => Navigator.of(context).pop(draft),
    ),
  );
}
