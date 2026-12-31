import 'package:flutter/widgets.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/sortable_column.dart';
import '../../../core/widgets/text_field.dart';

/// A line of a checklist while it is being written.
class CheckField {
  CheckField(String text, {this.done = false}) : controller = TextEditingController(text: text);

  final TextEditingController controller;
  final focus = FocusNode();
  bool done;

  void dispose() {
    controller.dispose();
    focus.dispose();
  }
}

/// The lines of a checklist, which can be written, sorted and ticked off.
class NoteChecklist extends StatelessWidget {
  const NoteChecklist({
    super.key,
    required this.checks,
    required this.doneLast,
    required this.onAdd,
    required this.onRemove,
    required this.onChange,
    required this.onPhoto,
  });

  final List<CheckField> checks;

  /// Whether what is ticked off moves below what is still open.
  final bool doneLast;

  /// Adds a line at this place.
  final ValueChanged<int> onAdd;
  final ValueChanged<List<CheckField>> onRemove;

  /// Runs what it is given and stores the outcome.
  final void Function(VoidCallback change) onChange;
  final VoidCallback onPhoto;

  void _tick(CheckField check, {required bool done}) => onChange(() {
    check.done = done;
    if (!doneLast) return;
    checks.remove(check);
    final firstDone = checks.indexWhere((other) => other.done);
    checks.insert(done || firstDone < 0 ? checks.length : firstDone, check);
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final done = [
      for (final check in checks)
        if (check.done) check,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SortableColumn(
          items: checks,
          onMove: (from, to) => onChange(() => checks.insert(to, checks.removeAt(from))),
          itemBuilder: (context, index, handle) {
            final check = checks[index];
            return Row(
              children: [
                handle,
                VCheck(
                  value: check.done,
                  squared: true,
                  size: 24,
                  label: check.controller.text,
                  onChanged: (v) => _tick(check, done: v),
                ),
                const SizedBox(width: 2),
                Expanded(
                  child: VEditable(
                    controller: check.controller,
                    focusNode: check.focus,
                    hint: l10n.notesItemHint,
                    textInputAction: TextInputAction.next,
                    style: context.text.body.copyWith(
                      fontSize: 16,
                      color: check.done ? context.colors.inkFaint : null,
                      decoration: check.done ? TextDecoration.lineThrough : null,
                    ),
                    onSubmitted: (_) => onAdd(index + 1),
                  ),
                ),
                IconOrb(
                  icon: VIcon.close,
                  label: l10n.notesItemRemove,
                  size: 36,
                  quiet: true,
                  onTap: () => onRemove([check]),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            VButton(
              label: l10n.notesItemHint,
              icon: VIcon.plus,
              kind: ButtonKind.glass,
              compact: true,
              onTap: () => onAdd(checks.length),
            ),
            VButton(
              label: l10n.notesPhotosAdd,
              icon: VIcon.photo,
              kind: ButtonKind.glass,
              compact: true,
              onTap: onPhoto,
            ),
            if (done.isNotEmpty)
              VButton(
                label: l10n.notesDoneClear(done.length),
                icon: VIcon.check,
                kind: ButtonKind.glass,
                compact: true,
                onTap: () => onRemove(done),
              ),
          ],
        ),
      ],
    );
  }
}
