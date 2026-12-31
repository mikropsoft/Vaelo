import 'package:drift/drift.dart';

import 'app_database.dart';
import 'app_database.steps.dart';
import 'raw_rows.dart';

typedef MigrationStep = Future<void> Function(AppDatabase db, Migrator m);
typedef BackupStep = void Function(TableRows tables);

/// Steps keyed by the schema version they lead to.
///
/// To change the schema: raise [AppDatabase.currentSchema], add the step here
/// and in [backupSteps], then run `dart run drift_dev make-migrations` to
/// snapshot the new schema and refresh the migration tests.
const Map<int, MigrationStep> migrationSteps = {
  2: _databaseTo2,
  3: _databaseTo3,
  4: _databaseTo4,
  5: _databaseTo5,
  6: _databaseTo6,
};

/// The same changes for rows that were written by an older version, in a
/// backup or in the trash. New tables and columns that may be empty or have a
/// default need nothing; everything else has to be filled in here.
const Map<int, BackupStep> backupSteps = {
  2: _rowsTo2,
  3: _rowsTo3,
  4: _rowsTo4,
  5: _rowsTo5,
  6: _rowsTo6,
};

Future<void> _databaseTo2(AppDatabase db, Migrator m) async {
  final schema = Schema2(database: db);
  await m.addColumn(schema.goals, schema.goals.startValue);
  await m.addColumn(schema.tasks, schema.tasks.seriesDay);
  await m.addColumn(schema.habits, schema.habits.goalId);
  await m.addColumn(schema.subscriptions, schema.subscriptions.kind);
  await m.addColumn(schema.calendarEvents, schema.calendarEvents.recurrence);
  await m.addColumn(schema.calendarEvents, schema.calendarEvents.untilDay);
  await m.addColumn(schema.calendarEvents, schema.calendarEvents.skippedDays);
  await m.createTable(schema.habitChanges);
  await m.createTable(schema.habitPauses);
  await m.createIndex(schema.habitPausesHabit);
  await m.createTable(schema.trashItems);
  await m.createTable(schema.safetyCopies);
  await m.createTable(schema.sampleMarks);
}

void _rowsTo2(TableRows tables) {
  for (final subscription in tables['subscriptions'] ?? const <TableRow>[]) {
    subscription['kind'] ??= 'expense';
  }
}

Future<void> _databaseTo3(AppDatabase db, Migrator m) async {
  final schema = Schema3(database: db);
  await m.addColumn(schema.habits, schema.habits.unit);
}

void _rowsTo3(TableRows tables) {}

/// Amounts were kept in hundredths, which is not enough for currencies such as
/// the Kuwaiti dinar.
const _amountTables = ['ledger_entries', 'subscriptions', 'budgets'];

Future<void> _databaseTo4(AppDatabase db, Migrator m) async {
  final schema = Schema4(database: db);
  await m.addColumn(schema.tasks, schema.tasks.untilDay);
  await m.addColumn(schema.tasks, schema.tasks.timesLeft);
  for (final table in _amountTables) {
    await db.customStatement('UPDATE "$table" SET amount = amount * 10');
  }
}

void _rowsTo4(TableRows tables) {
  for (final table in _amountTables) {
    for (final row in tables[table] ?? const <TableRow>[]) {
      row['amount'] = (row['amount']! as int) * 10;
    }
  }
}

Future<void> _databaseTo5(AppDatabase db, Migrator m) async {
  final schema = Schema5(database: db);
  await m.addColumn(schema.tasks, schema.tasks.extraReminders);
  await m.createIndex(schema.tasksSpawnedFrom);
  await m.addColumn(schema.habits, schema.habits.focusMinutes);
  await m.createTable(schema.notePhotos);
  await m.createIndex(schema.notePhotosNote);
  await m.createTable(schema.accounts);
  await m.createTable(schema.transfers);
  await m.addColumn(schema.subscriptions, schema.subscriptions.accountId);
  await m.addColumn(schema.ledgerEntries, schema.ledgerEntries.accountId);
  await m.addColumn(schema.budgets, schema.budgets.sinceDay);
  await m.addColumn(schema.budgets, schema.budgets.carried);
  await m.addColumn(schema.focusSessions, schema.focusSessions.habitId);
  await m.addColumn(schema.activeFocusRows, schema.activeFocusRows.habitId);
}

void _rowsTo5(TableRows tables) {}

/// What only concerned one phone was kept among the settings.
const _ofThisDevice = ['remindersRenewed', 'device24Hour', 'budgetNotice:%', 'budgetClose:%'];

Future<void> _databaseTo6(AppDatabase db, Migrator m) async {
  final schema = Schema6(database: db);
  await m.addColumn(schema.goals, schema.goals.sortOrder);
  await m.addColumn(schema.tasks, schema.tasks.plannedMinutes);
  await m.addColumn(schema.habits, schema.habits.extraReminders);
  await m.addColumn(schema.subscriptions, schema.subscriptions.interval);
  await m.addColumn(schema.subscriptions, schema.subscriptions.untilDay);
  await m.createTable(schema.entryParts);
  await m.createIndex(schema.entryPartsEntry);
  await m.createTable(schema.entryPhotos);
  await m.createIndex(schema.entryPhotosEntry);
  await m.createTable(schema.categoryRules);
  await m.addColumn(schema.calendarEvents, schema.calendarEvents.extraReminders);
  await m.createTable(schema.journalQuestions);
  await m.createTable(schema.ownAnswers);
  await m.createTable(schema.deviceRows);
  final moved = _ofThisDevice.map((key) => "key LIKE '$key'").join(' OR ');
  await db.customStatement(
    'INSERT INTO device_rows SELECT key, value FROM setting_rows WHERE $moved',
  );
  await db.customStatement('DELETE FROM setting_rows WHERE $moved');
}

void _rowsTo6(TableRows tables) {
  tables['setting_rows']?.removeWhere(
    (row) => _ofThisDevice.any((key) => '${row['key']}'.startsWith(key.replaceAll('%', ''))),
  );
}

/// Brings rows of an older schema up to date.
void upgradeRows(TableRows tables, {required int from}) {
  for (var version = from + 1; version <= AppDatabase.currentSchema; version++) {
    backupSteps[version]!(tables);
  }
}

/// Runs every step between two versions in order, then verifies that no
/// foreign key was left dangling. Everything happens in one transaction, so a
/// failed upgrade leaves the old data as it was.
Future<void> runMigrations(
  AppDatabase db,
  Migrator m, {
  required int from,
  required int to,
  Map<int, MigrationStep> steps = migrationSteps,
}) async {
  await db.customStatement('PRAGMA foreign_keys = OFF');
  await db.transaction(() async {
    for (var version = from + 1; version <= to; version++) {
      final step = steps[version];
      if (step == null) {
        throw StateError('No migration step leads to schema $version');
      }
      await step(db, m);
    }
    final broken = await db.customSelect('PRAGMA foreign_key_check').get();
    if (broken.isNotEmpty) {
      throw StateError('Migration $from to $to left ${broken.length} broken references');
    }
  });
}
