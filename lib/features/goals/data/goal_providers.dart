import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/base_providers.dart';
import '../domain/goal.dart';
import 'drift_goal_repository.dart';

final goalRepositoryProvider = Provider<GoalRepository>(
  (ref) => DriftGoalRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final goalsProvider = StreamProvider<List<GoalItem>>(
  (ref) => ref.watch(goalRepositoryProvider).watchAll(),
);
