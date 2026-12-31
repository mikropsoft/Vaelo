import 'package:flutter/widgets.dart';

import '../../../core/domain/hue.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/tag_field.dart';
import '../../categories/domain/category.dart';
import '../../categories/presentation/category_field.dart';

/// What a note has besides its words.
typedef NoteDetails = ({int? categoryId, Hue? hue, List<String> tags});

class NoteDetailsSheet extends StatefulWidget {
  const NoteDetailsSheet({super.key, required this.details, required this.onChanged});

  final NoteDetails details;
  final ValueChanged<NoteDetails> onChanged;

  @override
  State<NoteDetailsSheet> createState() => _NoteDetailsSheetState();
}

class _NoteDetailsSheetState extends State<NoteDetailsSheet> {
  late var _details = widget.details;

  void _set(NoteDetails details) {
    setState(() => _details = details);
    widget.onChanged(details);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (:categoryId, :hue, :tags) = _details;
    void setHue(Hue? hue) => _set((categoryId: categoryId, hue: hue, tags: tags));
    return VSheet(
      title: l10n.notesDetails,
      footer: VButton(
        label: l10n.commonDone,
        expand: true,
        onTap: () => Navigator.of(context).pop(),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FormGroup(
            children: [
              CategoryField(
                module: CategoryModule.note,
                categoryId: categoryId,
                onChanged: (id) => _set((categoryId: id, hue: hue, tags: tags)),
              ),
            ],
          ),
          const SizedBox(height: 18),
          FormBlock(
            label: l10n.notesColor,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlassPanel(
                  shadow: false,
                  padding: const EdgeInsets.all(10),
                  child: HuePicker(value: hue, onChanged: setHue),
                ),
                const SizedBox(height: 10),
                VChip(
                  label: l10n.notesNoColor,
                  selected: hue == null,
                  onTap: () => setHue(null),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          TagField(
            tags: tags,
            onChanged: (tags) => _set((categoryId: categoryId, hue: hue, tags: tags)),
          ),
        ],
      ),
    );
  }
}
