import 'dart:async';
import 'dart:io';

import 'package:flutter/widgets.dart' show WidgetsBinding;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../../features/achievements/data/drift_experience_repository.dart';
import '../../features/achievements/domain/experience.dart';
import '../../features/calendar/data/drift_event_repository.dart';
import '../../features/calendar/domain/calendar_event.dart';
import '../../features/categories/data/drift_category_repository.dart';
import '../../features/categories/domain/category.dart';
import '../../features/finance/data/drift_finance_repository.dart';
import '../../features/finance/domain/account.dart';
import '../../features/finance/domain/finance.dart';
import '../../features/focus/data/drift_focus_repository.dart';
import '../../features/focus/domain/focus.dart';
import '../../features/goals/data/drift_goal_repository.dart';
import '../../features/goals/domain/goal.dart';
import '../../features/habits/data/drift_habit_repository.dart';
import '../../features/habits/domain/habit.dart';
import '../../features/habits/domain/habit_math.dart';
import '../../features/journal/data/drift_journal_repository.dart';
import '../../features/journal/domain/journal.dart';
import '../../features/notes/data/drift_note_repository.dart';
import '../../features/notes/domain/note.dart';
import '../../features/review/data/drift_review_repository.dart';
import '../../features/review/domain/weekly_review.dart';
import '../../features/settings/data/drift_settings_repository.dart';
import '../../features/settings/domain/app_settings.dart';
import '../../features/statistics/domain/data_snapshot.dart';
import '../../features/tasks/data/drift_task_repository.dart';
import '../../features/tasks/domain/task.dart';
import '../database/app_database.dart';
import '../database/aside_vaults.dart';
import '../database/backup_service.dart';
import '../database/open_database.dart';
import '../database/trash_store.dart';
import '../domain/day.dart';
import '../domain/trash.dart';
import '../files/file_store.dart';
import '../files/folder_store.dart';
import '../files/photo_store.dart';
import '../l10n/l10n.dart';
import '../notifications/local_notification_gateway.dart';
import '../notifications/notification_gateway.dart';
import '../system/system_bridge.dart';
import '../utils/clock.dart';

final clockProvider = Provider<Clock>((ref) => DateTime.now);

/// Measures time that nobody can change by setting the clock of the phone.
final stopwatchProvider = Provider<Stopwatch Function()>((ref) => Stopwatch.new);

/// The current minute. Everything that depends on "now" listens to this.
class NowNotifier extends Notifier<DateTime> {
  Timer? _timer;

  @override
  DateTime build() {
    ref.onDispose(() => _timer?.cancel());
    final now = ref.watch(clockProvider)();
    _arm(now);
    return now;
  }

  void _arm(DateTime now) {
    _timer?.cancel();
    final wait = Duration(seconds: 60 - now.second, milliseconds: 40 - now.millisecond);
    _timer = Timer(wait, refresh);
  }

  /// Also called when the app returns to the foreground.
  void refresh() {
    final now = ref.read(clockProvider)();
    state = now;
    _arm(now);
  }
}

final nowProvider = NotifierProvider<NowNotifier, DateTime>(NowNotifier.new);
final todayProvider = Provider<Day>((ref) => Day.of(ref.watch(nowProvider)));

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase(openVault(ref.watch(appFolderProvider)));
  ref.onDispose(db.close);
  return db;
});

/// Where Android lets the app keep files that nobody else can read.
final appFolderProvider = Provider<Future<Directory> Function()>(
  (ref) => getApplicationSupportDirectory,
);

/// For files that only exist for a moment.
final scratchFolderProvider = Provider<Future<Directory> Function()>(
  (ref) => getTemporaryDirectory,
);

final fileStoreProvider = Provider<FileStore>((ref) => const SystemFileStore());
final folderStoreProvider = Provider<FolderStore>((ref) => const AndroidFolderStore());
final photoStoreProvider = Provider<PhotoStore>((ref) => const AndroidPhotoStore());

final asideVaultsProvider = Provider(
  (ref) => AsideVaults(ref.watch(appFolderProvider), ref.watch(clockProvider)),
);

final systemBridgeProvider = Provider<SystemBridge>((ref) => AndroidSystemBridge());

final notificationGatewayProvider = Provider<NotificationGateway>(
  (ref) => LocalNotificationGateway(),
);

final backupServiceProvider = Provider(
  (ref) => BackupService(ref.watch(databaseProvider), ref.watch(clockProvider)),
);

final trashRepositoryProvider = Provider<TrashRepository>(
  (ref) => TrashStore(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final trashProvider = StreamProvider<List<TrashItem>>(
  (ref) => ref.watch(trashRepositoryProvider).watchAll(),
);

final categoryRepositoryProvider = Provider<CategoryRepository>(
  (ref) => DriftCategoryRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final taskRepositoryProvider = Provider<TaskRepository>(
  (ref) => DriftTaskRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final habitRepositoryProvider = Provider<HabitRepository>(
  (ref) => DriftHabitRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final goalRepositoryProvider = Provider<GoalRepository>(
  (ref) => DriftGoalRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final noteRepositoryProvider = Provider<NoteRepository>(
  (ref) => DriftNoteRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final financeRepositoryProvider = Provider<FinanceRepository>(
  (ref) => DriftFinanceRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final eventRepositoryProvider = Provider<EventRepository>(
  (ref) => DriftEventRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final focusRepositoryProvider = Provider<FocusRepository>(
  (ref) => DriftFocusRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final journalRepositoryProvider = Provider<JournalRepository>(
  (ref) => DriftJournalRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final reviewRepositoryProvider = Provider<ReviewRepository>(
  (ref) => DriftReviewRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final experienceRepositoryProvider = Provider<ExperienceRepository>(
  (ref) => DriftExperienceRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => DriftSettingsRepository(ref.watch(databaseProvider)),
);

final settingsStreamProvider = StreamProvider<AppSettings>(
  (ref) => ref.watch(settingsRepositoryProvider).watch(),
);
final settingsProvider = Provider<AppSettings>(
  (ref) => ref.watch(settingsStreamProvider).value ?? const AppSettings(),
);

final use24HourProvider = Provider(
  (ref) => WidgetsBinding.instance.platformDispatcher.alwaysUse24HourFormat,
);

/// Texts and formats in the chosen language, also outside the widget tree.
final formatsProvider = Provider<Formats>((ref) {
  final (localeCode, currency, firstWeekday) = ref.watch(
    settingsProvider.select((s) => (s.localeCode, s.currency, s.firstWeekday)),
  );
  final device = WidgetsBinding.instance.platformDispatcher.locales;
  return Formats(
    l10n: lookupAppLocalizations(resolveLocale(localeCode, device)),
    currency: currency,
    use24Hour: ref.watch(use24HourProvider),
    firstWeekday: firstWeekday,
  );
});

/// Applies a change on top of the stored settings. Changes run one after
/// another, so two quick ones cannot undo each other.
final updateSettingsProvider =
    Provider<Future<void> Function(AppSettings Function(AppSettings current))>((ref) {
      final repository = ref.watch(settingsRepositoryProvider);
      var queue = Future<void>.value();
      return (change) {
        final saved = queue.then((_) async => repository.save(change(await repository.load())));
        queue = saved.then((_) {}, onError: (_) {});
        return saved;
      };
    });

final categoriesProvider = StreamProvider<List<Category>>(
  (ref) => ref.watch(categoryRepositoryProvider).watchAll(),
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
final goalsProvider = StreamProvider<List<GoalItem>>(
  (ref) => ref.watch(goalRepositoryProvider).watchAll(),
);
final notesProvider = StreamProvider<List<NoteItem>>(
  (ref) => ref.watch(noteRepositoryProvider).watchAll(),
);
final entriesProvider = StreamProvider<List<LedgerEntry>>(
  (ref) => ref.watch(financeRepositoryProvider).watchEntries(),
);
final budgetsProvider = StreamProvider<List<Budget>>(
  (ref) => ref.watch(financeRepositoryProvider).watchBudgets(),
);
final subscriptionsProvider = StreamProvider<List<Subscription>>(
  (ref) => ref.watch(financeRepositoryProvider).watchSubscriptions(),
);
final accountsProvider = StreamProvider<List<Account>>(
  (ref) => ref.watch(financeRepositoryProvider).watchAccounts(),
);
final transfersProvider = StreamProvider<List<Transfer>>(
  (ref) => ref.watch(financeRepositoryProvider).watchTransfers(),
);
final eventsProvider = StreamProvider<List<CalendarEvent>>(
  (ref) => ref.watch(eventRepositoryProvider).watchAll(),
);
final sessionsProvider = StreamProvider<List<FocusSession>>(
  (ref) => ref.watch(focusRepositoryProvider).watchSessions(),
);
final activeFocusProvider = StreamProvider<ActiveFocus?>(
  (ref) => ref.watch(focusRepositoryProvider).watchActive(),
);
final journalProvider = StreamProvider<List<JournalItem>>(
  (ref) => ref.watch(journalRepositoryProvider).watchAll(),
);
final reviewsProvider = StreamProvider<List<WeeklyReview>>(
  (ref) => ref.watch(reviewRepositoryProvider).watchReviews(),
);
final intentionsProvider = StreamProvider<List<WeeklyIntention>>(
  (ref) => ref.watch(reviewRepositoryProvider).watchIntentions(),
);
final xpProvider = StreamProvider<List<XpEvent>>(
  (ref) => ref.watch(experienceRepositoryProvider).watchEvents(),
);
final unlocksProvider = StreamProvider<List<AchievementUnlock>>(
  (ref) => ref.watch(experienceRepositoryProvider).watchUnlocks(),
);

/// All data combined once every source has loaded.
final snapshotProvider = Provider<AsyncValue<DataSnapshot>>((ref) {
  final sources = <AsyncValue<Object?>>[];
  T? read<T>(AsyncValue<T> value) {
    sources.add(value);
    return value.value;
  }

  final tasks = read(ref.watch(tasksProvider));
  final postponements = read(ref.watch(postponementsProvider));
  final habits = read(ref.watch(habitsProvider));
  final habitProgress = read(ref.watch(habitProgressProvider));
  final goals = read(ref.watch(goalsProvider));
  final notes = read(ref.watch(notesProvider));
  final entries = read(ref.watch(entriesProvider));
  final budgets = read(ref.watch(budgetsProvider));
  final subscriptions = read(ref.watch(subscriptionsProvider));
  final accounts = read(ref.watch(accountsProvider));
  final transfers = read(ref.watch(transfersProvider));
  final events = read(ref.watch(eventsProvider));
  final sessions = read(ref.watch(sessionsProvider));
  final journal = read(ref.watch(journalProvider));
  final reviews = read(ref.watch(reviewsProvider));
  final intentions = read(ref.watch(intentionsProvider));
  final xp = read(ref.watch(xpProvider));
  final unlocks = read(ref.watch(unlocksProvider));
  final today = ref.watch(todayProvider);
  final (plan, firstWeekday, moneyMonths) = ref.watch(
    settingsProvider.select((s) => (s.focusPlan, s.firstWeekday, s.moneyMonths)),
  );

  for (final source in sources) {
    if (source.hasError && !source.hasValue) {
      return AsyncValue.error(source.error!, source.stackTrace ?? StackTrace.empty);
    }
  }
  if (sources.any((s) => !s.hasValue)) return const AsyncValue.loading();
  return AsyncValue.data(
    DataSnapshot(
      today: today,
      tasks: tasks!,
      postponements: postponements!,
      habits: habits!,
      habitProgress: habitProgress!,
      goals: goals!,
      notes: notes!,
      entries: entries!,
      budgets: budgets!,
      subscriptions: subscriptions!,
      accounts: accounts!,
      transfers: transfers!,
      events: events!,
      sessions: sessions!,
      journal: journal!,
      reviews: reviews!,
      intentions: intentions!,
      xp: xp!,
      unlocks: unlocks!,
      focusPlan: plan,
      firstWeekday: firstWeekday,
      moneyMonths: moneyMonths,
    ),
  );
});
