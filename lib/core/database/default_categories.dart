import 'package:drift/drift.dart';

import '../../features/categories/domain/category.dart';
import '../domain/hue.dart';
import 'app_database.dart';

const _presets = <CategoryModule, List<(String, Hue, String)>>{
  CategoryModule.task: [
    ('personal', Hue.dawn, 'user'),
    ('work', Hue.sky, 'briefcase'),
    ('home', Hue.gold, 'home'),
    ('errands', Hue.tide, 'cart'),
    ('study', Hue.iris, 'book'),
  ],
  CategoryModule.habit: [
    ('health', Hue.leaf, 'heart'),
    ('mind', Hue.iris, 'spark'),
    ('movement', Hue.dawn, 'pulse'),
    ('growth', Hue.sky, 'sprout'),
  ],
  CategoryModule.goal: [
    ('career', Hue.sky, 'briefcase'),
    ('wellbeing', Hue.leaf, 'heart'),
    ('learning', Hue.iris, 'book'),
    ('finances', Hue.gold, 'wallet'),
    ('relationships', Hue.rose, 'users'),
  ],
  CategoryModule.note: [
    ('ideas', Hue.gold, 'bulb'),
    ('work', Hue.sky, 'briefcase'),
    ('personal', Hue.dawn, 'user'),
    ('reference', Hue.tide, 'bookmark'),
  ],
  CategoryModule.expense: [
    ('groceries', Hue.leaf, 'cart'),
    ('housing', Hue.clay, 'home'),
    ('transport', Hue.sky, 'car'),
    ('dining', Hue.dawn, 'cup'),
    ('leisure', Hue.iris, 'ticket'),
    ('health', Hue.rose, 'heart'),
    ('shopping', Hue.gold, 'bag'),
    ('subscriptions', Hue.tide, 'repeat'),
  ],
  CategoryModule.income: [
    ('salary', Hue.leaf, 'briefcase'),
    ('freelance', Hue.sky, 'pen'),
    ('gifts', Hue.rose, 'gift'),
    ('otherIncome', Hue.gold, 'coins'),
  ],
};

final List<CategoriesCompanion> defaultCategories = [
  for (final MapEntry(key: module, value: presets) in _presets.entries)
    for (final (index, (key, hue, icon)) in presets.indexed)
      CategoriesCompanion.insert(
        module: module,
        name: '',
        presetKey: Value(key),
        hue: hue,
        icon: icon,
        sortOrder: index,
      ),
];
