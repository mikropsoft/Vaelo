import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/overlays.dart';
import '../../categories/domain/category.dart';
import '../domain/finance.dart';
import 'amount_field.dart';

/// What of an amount belongs to other categories, one row for each.
class EntryPartsField extends ConsumerWidget {
  const EntryPartsField({
    super.key,
    required this.module,
    required this.parts,
    required this.left,
    required this.onChanged,
  });

  final CategoryModule module;
  final List<PartDraft> parts;

  /// What stays with the category of the entry itself.
  final int left;
  final ValueChanged<List<PartDraft>> onChanged;

  Future<void> _edit(BuildContext context, [int? index]) async {
    final result = await showVSheet<({PartDraft? part})>(
      context,
      builder: (_) => _PartSheet(module: module, part: index == null ? null : parts[index]),
    );
    if (result == null) return;
    onChanged([
      for (final (i, part) in parts.indexed)
        if (i != index) part else ?result.part,
      if (index == null) ?result.part,
    ]);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final lookup = ref.watch(categoryByIdProvider);
    return FormGroup(
      children: [
        for (final (index, part) in parts.indexed)
          if (lookup[part.categoryId] case final category)
            FormRow(
              icon: category == null ? VIcon.bookmark : VIcon.parse(category.icon),
              iconColor: category == null ? null : context.colors.hueInk(category.hue),
              label: context.categoryName(category),
              value: fmt.money(part.amount),
              onTap: () => _edit(context, index),
            ),
        FormRow(
          icon: VIcon.plus,
          label: l10n.entryPartAdd,
          detail: parts.isEmpty
              ? l10n.entryPartAddDetail
              : left < 0
              ? l10n.entryPartsTooMuch
              : l10n.financeBudgetLeft(fmt.money(left)),
          danger: left < 0,
          onTap: () => _edit(context),
        ),
      ],
    );
  }
}

class _PartSheet extends ConsumerStatefulWidget {
  const _PartSheet({required this.module, required this.part});

  final CategoryModule module;
  final PartDraft? part;

  @override
  ConsumerState<_PartSheet> createState() => _PartSheetState();
}

class _PartSheetState extends ConsumerState<_PartSheet> {
  late final _amount = TextEditingController(
    text: switch (widget.part) {
      null => '',
      final part => ref.read(formatsProvider).amountInput(part.amount),
    },
  )..addListener(() => setState(() {}));
  late int? _categoryId = widget.part?.categoryId;
  bool _submitted = false;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  void _done() {
    final amount = context.fmt.readAmount(_amount.text) ?? 0;
    if (amount <= 0) return setState(() => _submitted = true);
    Navigator.of(context).pop((part: (categoryId: _categoryId, amount: amount)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final invalid = (context.fmt.readAmount(_amount.text) ?? 0) <= 0;
    return VSheet(
      title: l10n.entryPartAdd,
      trailing: widget.part == null
          ? null
          : IconOrb(
              icon: VIcon.trash,
              label: l10n.commonDelete,
              size: 42,
              onTap: () => Navigator.of(context).pop((part: null)),
            ),
      footer: VButton(label: l10n.commonDone, expand: true, onTap: _done),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AmountField(
            controller: _amount,
            label: l10n.financeFieldAmount,
            autofocus: widget.part == null,
            error: _submitted && invalid ? l10n.financeAmountInvalid : null,
          ),
          const SizedBox(height: 16),
          CategoryChips(
            module: widget.module,
            categoryId: _categoryId,
            onChanged: (id) => setState(() => _categoryId = id),
          ),
        ],
      ),
    );
  }
}

/// All categories of money side by side.
class CategoryChips extends ConsumerWidget {
  const CategoryChips({
    super.key,
    required this.module,
    required this.categoryId,
    required this.onChanged,
  });

  final CategoryModule module;
  final int? categoryId;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Wrap(
    spacing: 8,
    children: [
      for (final category in ref.watch(categoriesOfProvider(module)))
        VChip(
          label: context.categoryName(category),
          icon: VIcon.parse(category.icon),
          color: context.colors.hue(category.hue),
          selected: categoryId == category.id,
          onTap: () => onChanged(categoryId == category.id ? null : category.id),
        ),
    ],
  );
}
