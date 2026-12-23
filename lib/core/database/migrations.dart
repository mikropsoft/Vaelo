import 'package:drift/drift.dart';

import 'app_database.dart';

typedef MigrationStep = Future<void> Function(AppDatabase db, Migrator m);

/// Steps keyed by the schema version they lead to.
///
/// To change the schema: raise [AppDatabase.currentSchema], add the step here,
/// then run `dart run drift_dev make-migrations` to snapshot the new schema and
/// refresh the migration tests.
const Map<int, MigrationStep> migrationSteps = {};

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
