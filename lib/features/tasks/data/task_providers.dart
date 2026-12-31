import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/tag.dart';
import '../../../core/providers/base_providers.dart';
import '../domain/task.dart';
import 'drift_task_repository.dart';

final taskRepositoryProvider = Provider<TaskRepository>(
  (ref) => DriftTaskRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final tasksProvider = StreamProvider<List<TaskItem>>(
  (ref) => ref.watch(taskRepositoryProvider).watchAll(),
);
final tagsProvider = StreamProvider<List<Tag>>(
  (ref) => ref.watch(taskRepositoryProvider).watchTags(),
);
final postponementsProvider = StreamProvider<List<Postponement>>(
  (ref) => ref.watch(taskRepositoryProvider).watchPostponements(),
);
