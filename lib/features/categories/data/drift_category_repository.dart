import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/category.dart';

class DriftCategoryRepository implements CategoryRepository {
  const DriftCategoryRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Category>> watchAll() => _db.observe(
    [_db.categories],
    () =>
        (_db.select(_db.categories)..orderBy([
              (c) => OrderingTerm(expression: c.sortOrder),
              (c) => OrderingTerm(expression: c.id),
            ]))
            .get(),
  );

  @override
  Future<int> save(CategoryDraft draft) => _db.transaction(() async {
    final id = draft.id;
    if (id != null) {
      await (_db.update(_db.categories)..where((c) => c.id.equals(id))).write(
        CategoriesCompanion(
          name: Value(draft.name.trim()),
          presetKey: draft.name.trim().isEmpty ? const Value.absent() : const Value(null),
          hue: Value(draft.hue),
          icon: Value(draft.icon),
        ),
      );
      return id;
    }
    final last = _db.categories.sortOrder.max();
    final row =
        await (_db.selectOnly(_db.categories)
              ..addColumns([last])
              ..where(_db.categories.module.equalsValue(draft.module)))
            .getSingle();
    return _db
        .into(_db.categories)
        .insert(
          CategoriesCompanion.insert(
            module: draft.module,
            name: draft.name.trim(),
            hue: draft.hue,
            icon: draft.icon,
            sortOrder: (row.read(last) ?? -1) + 1,
          ),
        );
  });

  @override
  Future<void> delete(int id) =>
      (_db.delete(_db.categories)..where((c) => c.id.equals(id))).go();
}
