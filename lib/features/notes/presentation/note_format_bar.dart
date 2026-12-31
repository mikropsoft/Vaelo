import 'package:flutter/widgets.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/glass.dart';
import '../domain/rich_document.dart';
import 'rich_text_controller.dart';

/// The buttons that change how the selected text looks.
class NoteFormatBar extends StatelessWidget {
  const NoteFormatBar({
    super.key,
    required this.controller,
    required this.onToggled,
    required this.onPhoto,
  });

  final RichTextController controller;
  final VoidCallback onToggled;
  final VoidCallback onPhoto;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final marks = [
      (TextMark.heading, VIcon.headline, l10n.notesFormatHeading),
      (TextMark.bold, VIcon.bold, l10n.notesFormatBold),
      (TextMark.italic, VIcon.italic, l10n.notesFormatItalic),
      (TextMark.underline, VIcon.underline, l10n.notesFormatUnderline),
      (TextMark.strike, VIcon.strike, l10n.notesFormatStrike),
      (TextMark.highlight, VIcon.marker, l10n.notesFormatHighlight),
      (TextMark.quote, VIcon.quote, l10n.notesFormatQuote),
    ];
    return TextFieldTapRegion(
      child: GlassPanel(
        blur: true,
        radius: 27,
        padding: const EdgeInsets.all(6),
        child: ListenableBuilder(
          listenable: controller,
          builder: (context, _) => ClipRRect(
            borderRadius: BorderRadius.circular(21),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FormatButton(icon: VIcon.photo, label: l10n.notesPhotosAdd, onTap: onPhoto),
                  _FormatButton(
                    icon: VIcon.undo,
                    label: l10n.commonUndo,
                    onTap: controller.canUndo ? controller.undo : null,
                  ),
                  _FormatButton(
                    icon: VIcon.redo,
                    label: l10n.commonRedo,
                    onTap: controller.canRedo ? controller.redo : null,
                  ),
                  for (final (mark, icon, label) in marks)
                    _FormatButton(
                      icon: icon,
                      label: label,
                      active: controller.isActive(mark),
                      onTap: () {
                        controller.toggle(mark);
                        onToggled();
                      },
                    ),
                  _FormatButton(
                    icon: VIcon.bullets,
                    label: l10n.notesFormatBullets,
                    active: controller.inBulletLine,
                    onTap: controller.toggleBullets,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FormatButton extends StatelessWidget {
  const _FormatButton({
    required this.icon,
    required this.label,
    this.active = false,
    required this.onTap,
  });

  final VIcon icon;
  final String label;
  final bool active;

  /// Null while there is nothing to do.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 2),
    child: IconOrb(
      icon: icon,
      label: label,
      size: 40,
      active: active,
      quiet: !active,
      color: onTap == null ? context.colors.inkFaint.withValues(alpha: 0.5) : null,
      onTap: onTap,
    ),
  );
}
