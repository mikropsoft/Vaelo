import 'dart:convert';

import 'package:drift/drift.dart' show QueryExecutor;
import 'package:drift/native.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/database/app_database.dart';
import 'package:vaelo/core/database/backup_service.dart';
import 'package:vaelo/core/database/trash_store.dart';
import 'package:vaelo/core/domain/data_snapshot.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/l10n/l10n.dart';
import 'package:vaelo/features/achievements/data/drift_experience_repository.dart';
import 'package:vaelo/features/achievements/domain/experience.dart';
import 'package:vaelo/features/calendar/data/drift_event_repository.dart';
import 'package:vaelo/features/categories/data/drift_category_repository.dart';
import 'package:vaelo/features/categories/domain/category.dart';
import 'package:vaelo/features/finance/data/drift_finance_repository.dart';
import 'package:vaelo/features/focus/data/drift_focus_repository.dart';
import 'package:vaelo/features/goals/data/drift_goal_repository.dart';
import 'package:vaelo/features/habits/data/drift_habit_repository.dart';
import 'package:vaelo/features/habits/domain/habit_math.dart';
import 'package:vaelo/features/journal/data/drift_journal_repository.dart';
import 'package:vaelo/features/notes/data/drift_note_repository.dart';
import 'package:vaelo/features/review/data/drift_review_repository.dart';
import 'package:vaelo/features/settings/data/drift_settings_repository.dart';
import 'package:vaelo/features/tasks/data/drift_task_repository.dart';

final english = lookupAppLocalizations(const Locale('en'));

/// A real database in memory, all repositories, and a clock to move by hand.
class TestVault {
  TestVault([DateTime? start, QueryExecutor? file])
    : now = start ?? DateTime(2026, 3, 11, 9, 30),
      db = AppDatabase(file ?? NativeDatabase.memory()) {
    addTearDown(db.close);
  }

  final AppDatabase db;
  DateTime now;

  DateTime _clock() => now;
  Day get today => Day.of(now);

  late final tasks = DriftTaskRepository(db, _clock);
  late final habits = DriftHabitRepository(db, _clock);
  late final goals = DriftGoalRepository(db, _clock);
  late final notes = DriftNoteRepository(db, _clock);
  late final finance = DriftFinanceRepository(db, _clock);
  late final events = DriftEventRepository(db, _clock);
  late final focus = DriftFocusRepository(db, _clock);
  late final journal = DriftJournalRepository(db, _clock);
  late final reviews = DriftReviewRepository(db, _clock);
  late final experience = DriftExperienceRepository(db, _clock);
  late final categories = DriftCategoryRepository(db, _clock);
  late final settings = DriftSettingsRepository(db);
  late final backup = BackupService(db, _clock);
  late final trash = TrashStore(db, _clock);

  Future<int> category(CategoryModule module, String preset) async =>
      (await categories.watchAll().first)
          .firstWhere((c) => c.module == module && c.presetKey == preset)
          .id;

  Future<List<XpEvent>> xp(XpSource source) async =>
      (await experience.watchEvents().first).where((e) => e.source == source).toList();

  Future<int> totalXp() async =>
      (await experience.watchEvents().first).fold<int>(0, (sum, e) => sum + e.amount);

  Future<DataSnapshot> snapshot() async => DataSnapshot(
    today: today,
    tasks: await tasks.watchAll().first,
    postponements: await tasks.watchPostponements().first,
    habits: await habits.watchHabits().first,
    habitProgress: HabitProgress.all(
      await habits.watchHabits().first,
      await habits.watchLogs().first,
      changes: await habits.watchChanges().first,
      pauses: await habits.watchPauses().first,
    ),
    goals: await goals.watchAll().first,
    notes: await notes.watchAll().first,
    entries: await finance.watchEntries().first,
    accounts: await finance.watchAccounts().first,
    transfers: await finance.watchTransfers().first,
    subscriptions: await finance.watchSubscriptions().first,
    budgets: await finance.watchBudgets().first,
    events: await events.watchAll().first,
    sessions: await focus.watchSessions().first,
    journal: await journal.watchAll().first,
    reviews: await reviews.watchReviews().first,
    intentions: await reviews.watchIntentions().first,
    xp: await experience.watchEvents().first,
    unlocks: await experience.watchUnlocks().first,
  );
}

/// The text of a backup, which is easier to look into and to change.
extension BackupTexts on BackupService {
  Future<String> exportText() async => utf8.decode((await export()).bytes);

  Future<void> restoreText(String raw, {bool keepCopy = true}) async =>
      replaceWith(await readText(raw), keepCopy: keepCopy);
}

Future<BackupContent> readText(String raw) => BackupService.read(utf8.encode(raw));
