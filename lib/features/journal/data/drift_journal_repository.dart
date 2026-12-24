import 'package:collection/collection.dart';
import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/trash_store.dart';
import '../../../core/domain/day.dart';
import '../../../core/domain/trash.dart';
import '../../../core/utils/clock.dart';
import '../../achievements/data/xp_ledger.dart';
import '../../achievements/domain/experience.dart';
import '../domain/journal.dart';

class DriftJournalRepository implements JournalRepository {
  DriftJournalRepository(this._db, this._clock)
    : _xp = XpLedger(_db, _clock),
      _trash = TrashStore(_db, _clock);

  final AppDatabase _db;
  final Clock _clock;
  final XpLedger _xp;
  final TrashStore _trash;

  @override
  Stream<List<JournalItem>> watchAll() => _db.observe(
    [_db.journalEntries, _db.journalAnswers],
    () => _db.transaction(() async {
      final entries = await (_db.select(
        _db.journalEntries,
      )..orderBy([(e) => OrderingTerm.desc(e.day)])).get();
      final answers = await _db.select(_db.journalAnswers).get();
      final byEntry = answers.groupListsBy((a) => a.entryId);
      return [
        for (final entry in entries)
          JournalItem(entry: entry, answers: byEntry[entry.id] ?? const []),
      ];
    }),
  );

  @override
  Future<void> save(JournalDraft draft) => _db.transaction(() async {
    final now = _clock().toUtc();
    final existing = await _entryOn(draft.day);
    if (existing == null && draft.isBlank) return;

    final fields = JournalEntriesCompanion(
      day: Value(draft.day),
      mood: Value(draft.mood),
      rating: Value(draft.rating),
      highlight: Value(draft.highlight.trim()),
      reflection: Value(draft.reflection.trim()),
      updatedAt: Value(now),
    );
    final int id;
    if (existing == null) {
      id = await _db.into(_db.journalEntries).insert(fields.copyWith(createdAt: Value(now)));
    } else {
      id = existing.id;
      await _db.claim('journal_entries', id);
      await (_db.update(_db.journalEntries)..where((e) => e.id.equals(id))).write(fields);
    }

    await (_db.delete(_db.journalAnswers)..where((a) => a.entryId.equals(id))).go();
    for (final MapEntry(key: prompt, value: answer) in draft.answers.entries) {
      if (answer.trim().isEmpty) continue;
      await _db
          .into(_db.journalAnswers)
          .insert(
            JournalAnswersCompanion.insert(entryId: id, prompt: prompt, answer: answer.trim()),
          );
    }

    final hasWords =
        draft.highlight.trim().isNotEmpty ||
        draft.reflection.trim().isNotEmpty ||
        draft.answers.values.any((a) => a.trim().isNotEmpty);
    if (hasWords) {
      await _xp.award('journal:${draft.day.iso}', XpSource.journal, XpRules.journal);
    }
  });

  @override
  Future<void> setMood(Day day, Mood mood) => _db.transaction(() async {
    final now = _clock().toUtc();
    final existing = await _entryOn(day);
    if (existing == null) {
      await _db
          .into(_db.journalEntries)
          .insert(
            JournalEntriesCompanion.insert(
              day: day,
              mood: Value(mood),
              highlight: '',
              reflection: '',
              createdAt: now,
              updatedAt: now,
            ),
          );
    } else {
      await _db.claim('journal_entries', existing.id);
      await (_db.update(_db.journalEntries)..where((e) => e.id.equals(existing.id))).write(
        JournalEntriesCompanion(mood: Value(mood), updatedAt: Value(now)),
      );
    }
  });

  @override
  Future<int?> delete(int id) async {
    final entry = await (_db.select(
      _db.journalEntries,
    )..where((e) => e.id.equals(id))).getSingleOrNull();
    return entry == null ? null : _trash.discard(TrashKind.journal, id, title: entry.day.iso);
  }

  Future<JournalEntry?> _entryOn(Day day) =>
      (_db.select(_db.journalEntries)..where((e) => e.day.equalsValue(day))).getSingleOrNull();
}
