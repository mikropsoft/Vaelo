import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/categories/domain/category.dart';
import '../l10n/l10n.dart';
import 'providers.dart';

final categoryByIdProvider = Provider<Map<int, Category>>((ref) {
  final all = ref.watch(categoriesProvider).value ?? const [];
  return {for (final category in all) category.id: category};
});

final categoriesOfProvider = Provider.family<List<Category>, CategoryModule>(
  (ref, module) => [
    for (final category in ref.watch(categoriesProvider).value ?? const <Category>[])
      if (category.module == module) category,
  ],
);

String categoryLabel(AppLocalizations l10n, Category category) {
  if (category.name.isNotEmpty) return category.name;
  return switch (category.presetKey) {
    'personal' => l10n.categoryPersonal,
    'work' => l10n.categoryWork,
    'home' => l10n.categoryHome,
    'errands' => l10n.categoryErrands,
    'study' => l10n.categoryStudy,
    'health' => l10n.categoryHealth,
    'mind' => l10n.categoryMind,
    'movement' => l10n.categoryMovement,
    'growth' => l10n.categoryGrowth,
    'career' => l10n.categoryCareer,
    'wellbeing' => l10n.categoryWellbeing,
    'learning' => l10n.categoryLearning,
    'finances' => l10n.categoryFinances,
    'relationships' => l10n.categoryRelationships,
    'ideas' => l10n.categoryIdeas,
    'reference' => l10n.categoryReference,
    'groceries' => l10n.categoryGroceries,
    'housing' => l10n.categoryHousing,
    'transport' => l10n.categoryTransport,
    'dining' => l10n.categoryDining,
    'leisure' => l10n.categoryLeisure,
    'shopping' => l10n.categoryShopping,
    'subscriptions' => l10n.categorySubscriptions,
    'salary' => l10n.categorySalary,
    'freelance' => l10n.categoryFreelance,
    'gifts' => l10n.categoryGifts,
    'otherIncome' => l10n.categoryOtherIncome,
    _ => l10n.categoryNone,
  };
}

/// The names of categories for a search. Things without one have none.
final categoryNamesProvider = Provider.family<String Function(int? id), AppLocalizations>((
  ref,
  l10n,
) {
  final names = {
    for (final category in ref.watch(categoryByIdProvider).values)
      category.id: categoryLabel(l10n, category),
  };
  return (id) => names[id] ?? '';
});

extension CategoryNames on BuildContext {
  String categoryName(Category? category) =>
      category == null ? l10n.categoryNone : categoryLabel(l10n, category);
}
