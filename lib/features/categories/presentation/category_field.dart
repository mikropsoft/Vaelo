import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/hue.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/save_once.dart';
import '../../../core/widgets/text_field.dart';
import '../domain/category.dart';

/// Picks a category, with a way to create one on the spot.
class CategoryField extends ConsumerWidget {
  const CategoryField({
    super.key,
    required this.module,
    required this.categoryId,
    required this.onChanged,
  });

  final CategoryModule module;
  final int? categoryId;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final category = ref.watch(categoryByIdProvider)[categoryId];
    return FormRow(
      icon: category == null ? VIcon.bookmark : VIcon.parse(category.icon),
      iconColor: category == null ? null : context.colors.hueInk(category.hue),
      label: context.l10n.categoryField,
      value: context.categoryName(category),
      onTap: () async {
        final picked = await pickCategory(context, ref, module, selected: categoryId);
        if (picked != null) onChanged(picked.value);
      },
    );
  }
}

/// Asks for a category of [module], or for none. Null if the user backed out.
Future<Picked<int?>?> pickCategory(
  BuildContext context,
  WidgetRef ref,
  CategoryModule module, {
  int? selected,
}) async {
  const createNew = -1;
  final l10n = context.l10n;
  final picked = await pickOption<int?>(
    context,
    title: l10n.categoryField,
    selected: selected,
    options: [
      PickOption(null, l10n.categoryNone, icon: VIcon.close),
      for (final c in ref.read(categoriesOfProvider(module)))
        PickOption(
          c.id,
          categoryLabel(l10n, c),
          icon: VIcon.parse(c.icon),
          color: context.colors.hueInk(c.hue),
        ),
      PickOption(createNew, l10n.categoryNew, icon: VIcon.plus),
    ],
  );
  if (picked?.value != createNew) return picked;
  if (!context.mounted) return null;
  final id = await showCategoryEditor(context, module: module);
  return id == null ? null : Picked(id);
}

Future<int?> showCategoryEditor(
  BuildContext context, {
  required CategoryModule module,
  Category? category,
}) => showVSheet(
  context,
  builder: (context) => _CategoryEditor(module: module, category: category),
);

class _CategoryEditor extends ConsumerStatefulWidget {
  const _CategoryEditor({required this.module, required this.category});

  final CategoryModule module;
  final Category? category;

  @override
  ConsumerState<_CategoryEditor> createState() => _CategoryEditorState();
}

class _CategoryEditorState extends ConsumerState<_CategoryEditor> with SaveOnce {
  final _name = TextEditingController();
  late Hue _hue = widget.category?.hue ?? Hue.sky;
  late VIcon _icon = widget.category == null
      ? VIcon.bookmark
      : VIcon.parse(widget.category!.icon);
  String? _presetName;
  bool _submitted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final category = widget.category;
    if (category != null && _presetName == null) {
      _presetName = context.categoryName(category);
      _name.text = _presetName!;
    }
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _submitted = true);
    final name = _name.text.trim();
    if (name.isEmpty) return;
    await saveOnce(() => _store(name));
  }

  Future<void> _store(String name) async {
    final untouchedPreset = widget.category?.presetKey != null && name == _presetName;
    final id = await ref
        .read(categoryRepositoryProvider)
        .save(
          CategoryDraft(
            id: widget.category?.id,
            module: widget.module,
            name: untouchedPreset ? '' : name,
            hue: _hue,
            icon: _icon.name,
          ),
        );
    if (mounted) Navigator.of(context).pop(id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final color = context.colors.hue(_hue);
    return VSheet(
      title: widget.category == null ? l10n.categoryNew : l10n.categoryEdit,
      trailing: IconBadge(icon: _icon, color: color),
      footer: VButton(label: l10n.commonSave, expand: true, onTap: _save),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          VTextField(
            controller: _name,
            label: l10n.categoryName,
            hint: l10n.categoryNameHint,
            maxLength: 32,
            autofocus: widget.category == null,
            error: _submitted && _name.text.trim().isEmpty ? l10n.commonRequired : null,
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 20),
          FormBlock(
            label: l10n.categoryColor,
            child: GlassPanel(
              shadow: false,
              padding: const EdgeInsets.all(10),
              child: HuePicker(value: _hue, onChanged: (h) => setState(() => _hue = h)),
            ),
          ),
          const SizedBox(height: 20),
          FormBlock(
            label: l10n.categoryIcon,
            child: IconPicker(
              value: _icon,
              color: color,
              onChanged: (i) => setState(() => _icon = i),
            ),
          ),
        ],
      ),
    );
  }
}
