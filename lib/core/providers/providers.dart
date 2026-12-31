import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/achievements/data/experience_providers.dart';
import '../../features/calendar/data/event_providers.dart';
import '../../features/finance/data/money_providers.dart';
import '../../features/finance/domain/finance.dart';
import '../../features/focus/data/focus_providers.dart';
import '../../features/goals/data/goal_providers.dart';
import '../../features/habits/data/habit_providers.dart';
import '../../features/journal/data/journal_providers.dart';
import '../../features/notes/data/note_providers.dart';
import '../../features/notes/domain/note.dart';
import '../../features/review/data/review_providers.dart';
import '../../features/settings/data/settings_providers.dart';
import '../../features/tasks/data/task_providers.dart';
import '../domain/data_snapshot.dart';
import '../domain/photo.dart';
import 'base_providers.dart';

export '../../features/achievements/data/experience_providers.dart';
export '../../features/calendar/data/event_providers.dart';
export '../../features/categories/data/category_providers.dart';
export '../../features/finance/data/money_providers.dart';
export '../../features/focus/data/focus_providers.dart';
export '../../features/goals/data/goal_providers.dart';
export '../../features/habits/data/habit_providers.dart';
export '../../features/journal/data/journal_providers.dart';
export '../../features/notes/data/note_providers.dart';
export '../../features/review/data/review_providers.dart';
export '../../features/settings/data/settings_providers.dart';
export '../../features/tasks/data/task_providers.dart';
export 'base_providers.dart';

/// What a picture shows, kept only while it can be seen.
final photoProvider = FutureProvider.autoDispose.family<Uint8List?, Photo>(
  (ref, photo) => switch (photo) {
    NotePhoto() => ref.watch(noteRepositoryProvider).photo(photo.id),
    EntryPhoto() => ref.watch(financeRepositoryProvider).photo(photo.id),
    FreshPhoto(:final draft) => draft.content,
    _ => null,
  },
);

/// What a day needs. It is read before the rest, which grows with the years.
final firstSnapshotProvider = Provider<AsyncValue<DataSnapshot>>((ref) {
  final tasks = ref.watch(tasksProvider);
  final progress = ref.watch(habitProgressProvider);
  final events = ref.watch(eventsProvider);
  final goals = ref.watch(goalsProvider);
  final sessions = ref.watch(sessionsProvider);
  final today = ref.watch(todayProvider);
  final (plan, firstWeekday) = ref.watch(
    settingsProvider.select((s) => (s.focusPlan, s.firstWeekday)),
  );
  return _together(
    [tasks, progress, events, goals, sessions],
    () => DataSnapshot(
      today: today,
      tasks: tasks.value!,
      habitProgress: progress.value!,
      events: events.value!,
      goals: goals.value!,
      sessions: sessions.value!,
      focusPlan: plan,
      firstWeekday: firstWeekday,
    ),
  );
});

/// All data combined once every source has loaded.
final snapshotProvider = Provider<AsyncValue<DataSnapshot>>((ref) {
  final first = ref.watch(firstSnapshotProvider);
  final day = first.value;
  // The database answers one question after another. Asked for everything at
  // once, it would have the day ready only at the very end.
  if (day == null) return first;

  final habits = ref.watch(habitsProvider);
  final postponements = ref.watch(postponementsProvider);
  final entries = ref.watch(entriesProvider);
  final budgets = ref.watch(budgetsProvider);
  final subscriptions = ref.watch(subscriptionsProvider);
  final accounts = ref.watch(accountsProvider);
  final transfers = ref.watch(transfersProvider);
  final journal = ref.watch(journalProvider);
  final reviews = ref.watch(reviewsProvider);
  final intentions = ref.watch(intentionsProvider);
  final xp = ref.watch(xpProvider);
  final unlocks = ref.watch(unlocksProvider);
  final notes = ref.watch(notesProvider);
  final moneyMonths = ref.watch(settingsProvider.select((s) => s.moneyMonths));
  return _together(
    [
      habits,
      postponements,
      entries,
      budgets,
      subscriptions,
      accounts,
      transfers,
      journal,
      reviews,
      intentions,
      xp,
      unlocks,
      notes,
    ],
    () => DataSnapshot(
      today: day.today,
      tasks: day.tasks,
      postponements: postponements.value!,
      habits: habits.value!,
      habitProgress: day.habitProgress,
      goals: day.goals,
      notes: notes.value!,
      entries: entries.value!,
      budgets: budgets.value!,
      subscriptions: subscriptions.value!,
      accounts: accounts.value!,
      transfers: transfers.value!,
      events: day.events,
      sessions: day.sessions,
      journal: journal.value!,
      reviews: reviews.value!,
      intentions: intentions.value!,
      xp: xp.value!,
      unlocks: unlocks.value!,
      focusPlan: day.focusPlan,
      firstWeekday: day.firstWeekday,
      moneyMonths: moneyMonths,
    ),
  );
});

/// What [build] makes of [sources] once each of them has a value.
AsyncValue<T> _together<T>(List<AsyncValue<Object?>> sources, T Function() build) {
  for (final source in sources) {
    if (source.hasError && !source.hasValue) {
      return AsyncValue.error(source.error!, source.stackTrace ?? StackTrace.empty);
    }
  }
  if (sources.any((source) => !source.hasValue)) return AsyncValue<T>.loading();
  return AsyncValue.data(build());
}
