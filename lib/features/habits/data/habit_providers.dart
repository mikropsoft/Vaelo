import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/base_providers.dart';
import '../../settings/data/settings_providers.dart';
import '../domain/habit.dart';
import '../domain/habit_math.dart';
import 'drift_habit_repository.dart';

final habitRepositoryProvider = Provider<HabitRepository>(
  (ref) => DriftHabitRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final habitsProvider = StreamProvider<List<Habit>>(
  (ref) => ref.watch(habitRepositoryProvider).watchHabits(),
);
final habitLogsProvider = StreamProvider<List<HabitLog>>(
  (ref) => ref.watch(habitRepositoryProvider).watchLogs(),
);
final habitChangesProvider = StreamProvider<List<HabitChange>>(
  (ref) => ref.watch(habitRepositoryProvider).watchChanges(),
);
final habitPausesProvider = StreamProvider<List<HabitPause>>(
  (ref) => ref.watch(habitRepositoryProvider).watchPauses(),
);

/// Kept apart from everything else, so that streaks are only counted again when
/// something about habits has changed.
final habitProgressProvider = Provider<AsyncValue<List<HabitProgress>>>((ref) {
  final habits = ref.watch(habitsProvider);
  final logs = ref.watch(habitLogsProvider);
  final changes = ref.watch(habitChangesProvider);
  final pauses = ref.watch(habitPausesProvider);
  final firstWeekday = ref.watch(settingsProvider.select((s) => s.firstWeekday));
  for (final source in [habits, logs, changes, pauses]) {
    if (source.hasValue) continue;
    if (!source.hasError) return const AsyncValue.loading();
    return AsyncValue.error(source.error!, source.stackTrace ?? StackTrace.empty);
  }
  return AsyncValue.data(
    HabitProgress.all(
      habits.value!,
      logs.value!,
      changes: changes.value!,
      pauses: pauses.value!,
      firstWeekday: firstWeekday,
    ),
  );
});
