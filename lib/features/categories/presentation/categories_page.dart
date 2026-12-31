import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/category_lookup.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/page.dart';
import '../../finance/presentation/category_rules_sheet.dart';
import '../../trash/presentation/trash_actions.dart';
import '../domain/category.dart';
import 'category_field.dart';

class CategoriesPage extends ConsumerWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    String title(CategoryModule module) => switch (module) {
      CategoryModule.task => l10n.categoriesTasks,
      CategoryModule.habit => l10n.categoriesHabits,
      CategoryModule.goal => l10n.categoriesGoals,
      CategoryModule.note => l10n.categoriesNotes,
      CategoryModule.expense => l10n.financeExpenses,
      CategoryModule.income => l10n.financeIncomes,
    };

    return VPage(
      title: l10n.categoriesTitle,
      slivers: [
        for (final module in CategoryModule.values)
          PageBox(
            top: 14,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionHeader(
                  title: title(module),
                  top: 8,
                  trailing: IconOrb(
                    icon: VIcon.plus,
                    label: l10n.categoryNew,
                    size: 40,
                    onTap: () => showCategoryEditor(context, module: module),
                  ),
                ),
                if (ref.watch(categoriesOfProvider(module)).isNotEmpty)
                  FormGroup(
                    children: [
                      for (final category in ref.watch(categoriesOfProvider(module)))
                        FormRow(
                          icon: VIcon.parse(category.icon),
                          iconColor: context.colors.hueInk(category.hue),
                          label: context.categoryName(category),
                          onTap: () =>
                              showCategoryEditor(context, module: module, category: category),
                          trailing: IconOrb(
                            icon: VIcon.trash,
                            label: l10n.commonDelete,
                            size: 40,
                            quiet: true,
                            onTap: () => deleteToTrash(
                              context,
                              ref,
                              title: l10n.categoryDeleteTitle,
                              message: l10n.categoryDeleteMessage,
                              delete: () => ref
                                  .read(categoryRepositoryProvider)
                                  .delete(category.id, title: context.categoryName(category)),
                            ),
                          ),
                        ),
                    ],
                  ),
              ],
            ),
          ),
        PageBox(
          top: 22,
          child: FormGroup(
            children: [
              FormRow(
                icon: VIcon.tag,
                label: l10n.tagsField,
                detail: l10n.tagsPageDetail,
                onTap: () => context.push('/categories/tags'),
              ),
              FormRow(
                icon: VIcon.spark,
                label: l10n.rulesTitle,
                detail: l10n.rulesIntro,
                onTap: () => showCategoryRules(context),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
