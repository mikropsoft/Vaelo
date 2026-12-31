import '../../../core/database/app_database.dart';
import '../../../core/database/tag_store.dart';
import '../../achievements/domain/experience.dart';

/// Knows which rows came with the sample data, so that they can go again
/// without anything the user has added or edited.
class SampleStore {
  const SampleStore(this._db);

  final AppDatabase _db;

  static const _tables = [
    'goals',
    'tasks',
    'habits',
    'notes',
    'accounts',
    'transfers',
    'subscriptions',
    'ledger_entries',
    'budgets',
    'calendar_events',
    'focus_sessions',
    'journal_entries',
    'weekly_reviews',
    'weekly_intentions',
  ];

  /// What rows of a table are called in the XP history.
  static const _xpNames = {
    'goals': XpSource.goal,
    'milestones': XpSource.milestone,
    'tasks': XpSource.task,
    'habits': XpSource.habit,
    'focus_sessions': XpSource.focus,
  };

  static final _journal = XpSource.journal.keyOf('');
  static final _review = XpSource.review.keyOf('');
  static final _achievement = XpSource.achievement.keyOf('');

  static const _marked = 'SELECT row_id FROM sample_marks WHERE source';

  /// Remembers everything that is there now as sample data.
  Future<void> markAll() => _db.transaction(() async {
    for (final table in [..._tables, 'milestones', 'xp_events']) {
      await _mark("SELECT '$table', id FROM \"$table\"");
    }
    await _mark("SELECT '$_achievement' || key, 0 FROM achievement_unlocks");
  });

  Future<void> _mark(String select) =>
      _db.customStatement('INSERT OR IGNORE INTO sample_marks (source, row_id) $select');

  /// Whether any of it is left.
  Stream<bool> watchAny() => _db.observe(_db.allTables.toList(), () async {
    for (final table in _tables) {
      final found = await _db
          .customSelect("SELECT 1 FROM \"$table\" WHERE id IN ($_marked = '$table') LIMIT 1")
          .get();
      if (found.isNotEmpty) return true;
    }
    return false;
  });

  /// Deletes what is still marked, and what has grown out of it: the next
  /// occurrence of a sample task, renewals of a sample subscription, and XP.
  Future<void> remove() async {
    await _db.transaction(() async {
      await _mark(
        "SELECT 'tasks', id FROM (WITH RECURSIVE later(id) AS ($_marked = 'tasks' "
        'UNION SELECT tasks.id FROM tasks JOIN later ON tasks.spawned_from_id = later.id) '
        'SELECT id FROM later)',
      );
      await _mark(
        "SELECT 'ledger_entries', id FROM ledger_entries "
        "WHERE subscription_id IN ($_marked = 'subscriptions')",
      );
      for (final table in _tables) {
        await _db.customStatement("DELETE FROM \"$table\" WHERE id IN ($_marked = '$table')");
      }
      for (final MapEntry(key: table, value: source) in _xpNames.entries) {
        final key = source.keyOf('');
        await _db.customStatement(
          "DELETE FROM xp_events WHERE EXISTS (SELECT 1 FROM sample_marks WHERE source = '$table' "
          'AND row_id NOT IN (SELECT id FROM "$table") '
          "AND (key = '$key' || row_id OR key LIKE '$key' || row_id || ':%'))",
        );
      }
      await _db.customStatement(
        "DELETE FROM xp_events WHERE id IN ($_marked = 'xp_events') AND ("
        "key LIKE '$_journal%' AND substr(key, ${_journal.length + 1}) "
        'NOT IN (SELECT day FROM journal_entries) '
        "OR key LIKE '$_review%' AND substr(key, ${_review.length + 1}) "
        'NOT IN (SELECT week_start FROM weekly_reviews) '
        "OR key LIKE '$_achievement%')",
      );
      await _db.customStatement(
        "DELETE FROM achievement_unlocks WHERE '$_achievement' || key IN "
        '(SELECT source FROM sample_marks)',
      );
      await _db.delete(_db.sampleMarks).go();
      await TagStore(_db).prune();
    });
    _db.markTablesUpdated(_db.allTables);
  }
}
