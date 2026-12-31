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
import '../../../core/widgets/save_once.dart';
import '../../../core/widgets/text_field.dart';
import '../../categories/domain/category.dart';
import '../domain/finance.dart';
import 'entry_parts.dart';

/// The rules by which payments from the bank find their categories.
Future<void> showCategoryRules(BuildContext context) =>
    showVSheet<void>(context, builder: (_) => const CategoryRulesSheet());

class CategoryRulesSheet extends ConsumerWidget {
  const CategoryRulesSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final rules = ref.watch(categoryRulesProvider).value ?? const <CategoryRule>[];
    final lookup = ref.watch(categoryByIdProvider);
    return VSheet(
      title: l10n.rulesTitle,
      footer: VButton(
        label: l10n.rulesNew,
        icon: VIcon.plus,
        expand: true,
        onTap: () => showVSheet<void>(context, builder: (_) => const _RuleSheet()),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.rulesIntro, style: context.text.bodySoft),
          if (rules.isNotEmpty) ...[
            const SizedBox(height: 16),
            FormGroup(
              children: [
                for (final rule in rules)
                  if (lookup[rule.categoryId] case final category)
                    FormRow(
                      icon: category == null ? VIcon.bookmark : VIcon.parse(category.icon),
                      iconColor: category == null ? null : context.colors.hueInk(category.hue),
                      label: rule.words,
                      detail: context.categoryName(category),
                      onTap: () =>
                          showVSheet<void>(context, builder: (_) => _RuleSheet(rule: rule)),
                    ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _RuleSheet extends ConsumerStatefulWidget {
  const _RuleSheet({this.rule});

  final CategoryRule? rule;

  @override
  ConsumerState<_RuleSheet> createState() => _RuleSheetState();
}

class _RuleSheetState extends ConsumerState<_RuleSheet> with SaveOnce {
  late final _words = TextEditingController(text: widget.rule?.words ?? '')
    ..addListener(() => setState(() {}));
  late int? _categoryId = widget.rule?.categoryId;
  late CategoryModule _module =
      ref.read(categoryByIdProvider)[_categoryId]?.module ?? CategoryModule.expense;

  @override
  void dispose() {
    _words.dispose();
    super.dispose();
  }

  Future<void> _save() => saveOnce(() async {
    final repository = ref.read(financeRepositoryProvider);
    if (widget.rule case final old?) await repository.deleteRule(old.id);
    await repository.setRule(_words.text, _categoryId!);
    if (mounted) Navigator.of(context).pop();
  });

  Future<void> _delete() async {
    await ref.read(financeRepositoryProvider).deleteRule(widget.rule!.id);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return VSheet(
      title: widget.rule == null ? l10n.rulesNew : l10n.rulesTitle,
      trailing: widget.rule == null
          ? null
          : IconOrb(icon: VIcon.trash, label: l10n.commonDelete, size: 42, onTap: _delete),
      footer: VButton(
        label: l10n.commonSave,
        expand: true,
        onTap: _words.text.trim().isEmpty || _categoryId == null ? null : _save,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          VTextField(
            controller: _words,
            label: l10n.rulesWords,
            hint: l10n.rulesWordsHint,
            maxLength: 60,
            autofocus: widget.rule == null,
            textInputAction: TextInputAction.done,
          ),
          const SizedBox(height: 18),
          SegmentedGlass(
            value: _module,
            onChanged: (module) => setState(() {
              _module = module;
              _categoryId = null;
            }),
            segments: [
              Segment(CategoryModule.expense, l10n.financeExpense),
              Segment(CategoryModule.income, l10n.financeIncome),
            ],
          ),
          const SizedBox(height: 14),
          CategoryChips(
            module: _module,
            categoryId: _categoryId,
            onChanged: (id) => setState(() => _categoryId = id),
          ),
        ],
      ),
    );
  }
}
