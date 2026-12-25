import '../../../core/domain/hue.dart';

enum CategoryModule { task, habit, goal, note, expense, income }

class Category {
  const Category({
    required this.id,
    required this.module,
    required this.name,
    required this.presetKey,
    required this.hue,
    required this.icon,
    required this.sortOrder,
  });

  final int id;
  final CategoryModule module;

  /// The user's own name, or empty while the category is an untouched preset.
  final String name;

  /// Identifies a built-in category so its name can be localized.
  final String? presetKey;
  final Hue hue;
  final String icon;
  final int sortOrder;
}

class CategoryDraft {
  const CategoryDraft({
    this.id,
    required this.module,
    required this.name,
    required this.hue,
    required this.icon,
  });

  final int? id;
  final CategoryModule module;
  final String name;
  final Hue hue;
  final String icon;
}

abstract interface class CategoryRepository {
  Stream<List<Category>> watchAll();
  Future<int> save(CategoryDraft draft);

  /// Moves the category to the trash and returns its place there. [title] is
  /// what it is called on the screen; presets have no name of their own.
  Future<int?> delete(int id, {required String title});
}
