import 'dart:async';

import 'package:drift/drift.dart';

import '../../features/achievements/domain/experience.dart';
import '../../features/calendar/domain/calendar_event.dart';
import '../../features/categories/domain/category.dart';
import '../../features/finance/domain/account.dart';
import '../../features/finance/domain/finance.dart';
import '../../features/focus/domain/focus.dart';
import '../../features/goals/domain/goal.dart';
import '../../features/habits/domain/habit.dart';
import '../../features/journal/domain/journal.dart';
import '../../features/notes/domain/note.dart';
import '../../features/review/domain/weekly_review.dart';
import '../../features/tasks/domain/task.dart';
import '../domain/day.dart';
import '../domain/failures.dart';
import '../domain/hue.dart';
import '../domain/recurrence.dart';
import '../domain/tag.dart';
import '../domain/trash.dart';
import 'converters.dart';
import 'default_categories.dart';
import 'migrations.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Categories,
    Goals,
    Milestones,
    GoalValues,
    Tasks,
    Subtasks,
    Postponements,
    Tags,
    TaskTags,
    Habits,
    HabitLogs,
    HabitChanges,
    HabitPauses,
    Notes,
    NoteChecks,
    NotePhotos,
    NoteTags,
    Accounts,
    Transfers,
    Subscriptions,
    LedgerEntries,
    EntryParts,
    EntryPhotos,
    CategoryRules,
    Budgets,
    CalendarEvents,
    FocusSessions,
    ActiveFocusRows,
    JournalEntries,
    JournalAnswers,
    JournalQuestions,
    OwnAnswers,
    WeeklyReviews,
    WeeklyIntentions,
    XpEvents,
    AchievementUnlocks,
    TrashItems,
    SafetyCopies,
    SampleMarks,
    DeviceRows,
    SettingRows,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  static const currentSchema = 6;
  var _opened = false;

  @override
  int get schemaVersion => currentSchema;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await insertDefaultCategories();
    },
    onUpgrade: (m, from, to) async {
      try {
        await runMigrations(this, m, from: from, to: to);
      } on Object catch (error, stack) {
        Error.throwWithStackTrace(UpgradeFailure(error), stack);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
      _opened = true;
    },
  );

  /// What kept a database from opening is reported there. It is no reason for
  /// closing it to fail as well.
  @override
  Future<void> close() async {
    try {
      await super.close();
    } on Object {
      if (_opened) rethrow;
    }
  }

  Future<void> insertDefaultCategories() => batch((b) {
    b.insertAll(categories, defaultCategories);
  });

  /// What the user has edited is theirs and no longer sample data.
  Future<void> claim(String table, int id) =>
      (delete(sampleMarks)..where((m) => m.source.equals(table) & m.rowId.equals(id))).go();

  /// Emits [load]'s result now and again after every committed change to
  /// [tables]. Changes that arrive while loading trigger one more load.
  Stream<T> observe<T>(
    List<ResultSetImplementation<HasResultSet, dynamic>> tables,
    Future<T> Function() load,
  ) {
    late final StreamController<T> controller;
    StreamSubscription<void>? updates;
    var loading = false;
    var stale = false;

    Future<void> refresh() async {
      if (loading) {
        stale = true;
        return;
      }
      loading = true;
      do {
        stale = false;
        try {
          final value = await load();
          if (!controller.isClosed) controller.add(value);
        } on Object catch (error, stack) {
          if (!controller.isClosed) controller.addError(error, stack);
        }
      } while (stale && !controller.isClosed);
      loading = false;
    }

    controller = StreamController<T>(
      onListen: () {
        updates = tableUpdates(TableUpdateQuery.onAllTables(tables)).listen((_) => refresh());
        unawaited(refresh());
      },
      onCancel: () async {
        await updates?.cancel();
        unawaited(controller.close());
      },
    );
    return controller.stream;
  }
}
