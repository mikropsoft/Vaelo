import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/base_providers.dart';
import '../domain/category.dart';
import 'drift_category_repository.dart';

final categoryRepositoryProvider = Provider<CategoryRepository>(
  (ref) => DriftCategoryRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final categoriesProvider = StreamProvider<List<Category>>(
  (ref) => ref.watch(categoryRepositoryProvider).watchAll(),
);
