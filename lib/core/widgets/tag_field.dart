import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/tasks/domain/task.dart';
import '../icons/icon_view.dart';
import '../l10n/l10n.dart';
import '../providers/providers.dart';
import '../utils/typed_text.dart';
import 'buttons.dart';
import 'controls.dart';
import 'form.dart';
import 'text_field.dart';

/// Adds and removes tags, suggesting ones already in use.
class TagField extends ConsumerStatefulWidget {
  const TagField({super.key, required this.tags, required this.onChanged});

  final List<String> tags;
  final ValueChanged<List<String>> onChanged;

  @override
  ConsumerState<TagField> createState() => _TagFieldState();
}

class _TagFieldState extends ConsumerState<TagField> {
  final _input = TextEditingController();

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _add(String raw) {
    final name = raw.replaceAll('#', '').trim();
    _input.clear();
    if (name.isEmpty) return;
    final key = searchKey(name);
    if (widget.tags.any((t) => searchKey(t) == key)) return;
    widget.onChanged([...widget.tags, name]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final used = widget.tags.map(searchKey).toSet();
    final suggestions = [
      for (final tag in ref.watch(tagsProvider).value ?? const <Tag>[])
        if (!used.contains(searchKey(tag.name))) tag.name,
    ].take(6);
    return FormBlock(
      label: l10n.tagsField,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          VTextField(
            controller: _input,
            hint: l10n.tagsHint,
            icon: VIcon.tag,
            maxLength: 24,
            textCapitalization: TextCapitalization.none,
            textInputAction: TextInputAction.done,
            onSubmitted: _add,
            suffix: Padding(
              padding: const EdgeInsetsDirectional.only(end: 6),
              child: IconOrb(
                icon: VIcon.plus,
                label: l10n.commonAdd,
                size: 38,
                onTap: () => _add(_input.text),
              ),
            ),
          ),
          if (widget.tags.isNotEmpty || suggestions.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final tag in widget.tags)
                    VChip(
                      label: tag,
                      selected: true,
                      removeLabel: l10n.tagsRemove(tag),
                      onRemove: () => widget.onChanged([...widget.tags]..remove(tag)),
                    ),
                  for (final name in suggestions)
                    VChip(label: name, icon: VIcon.plus, onTap: () => _add(name)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
