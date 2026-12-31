import 'package:collection/collection.dart';
import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/row_memory.dart';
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
  late final _entries = RowMemory(_db, _db.journalEntries, orderBy: 'day DESC');
  late final _answers = RowMemory(_db, _db.journalAnswers, orderBy: 'id');

  @override
  Stream<List<JournalItem>> watchAll() => _db.observe(
    [_db.journalEntries, _db.journalAnswers, _db.journalQuestions, _db.ownAnswers],
    () => _db.transaction(() async {
      final entries = await _entries.load();
      final answers = (await _answers.load()).groupListsBy((a) => a.entryId);
      final own = (await _db.select(_db.ownAnswers).get()).groupListsBy((a) => a.entryId);
      final questions = own.isEmpty ? const <JournalQuestion>[] : await _questions();
      return [
        for (final entry in entries)
          JournalItem(
            entry: entry,
            answers: answers[entry.id] ?? const [],
            own: [
              if (own[entry.id] case final given?)
                for (final question in questions)
                  for (final answer in given)
                    if (answer.questionId == question.id)
                      (question: question, answer: answer.answer),
            ],
          ),
      ];
    }),
  );

  Future<List<JournalQuestion>> _questions() =>
      (_db.select(_db.journalQuestions)..orderBy([
            (q) => OrderingTerm(expression: q.sortOrder),
            (q) => OrderingTerm(expression: q.id),
          ]))
          .get();

  @override
  Stream<List<JournalQuestion>> watchQuestions() =>
      _db.observe([_db.journalQuestions], _questions);

  @override
  Future<int> addQuestion(String question) => _db.transaction(() async {
    final last = _db.journalQuestions.sortOrder.max();
    final row = await (_db.selectOnly(_db.journalQuestions)..addColumns([last])).getSingle();
    return _db
        .into(_db.journalQuestions)
        .insert(
          JournalQuestionsCompanion.insert(
            question: _worded(question),
            sortOrder: (row.read(last) ?? -1) + 1,
            createdAt: _clock().toUtc(),
          ),
        );
  });

  static String _worded(String question) {
    final words = question.trim();
    return words.isEmpty
        ? throw ArgumentError.value(question, 'question', 'must not be empty')
        : words;
  }

  Future<void> _writeQuestion(int id, JournalQuestionsCompanion fields) =>
      (_db.update(_db.journalQuestions)..where((q) => q.id.equals(id))).write(fields);

  @override
  Future<void> renameQuestion(int id, String question) =>
      _writeQuestion(id, JournalQuestionsCompanion(question: Value(_worded(question))));

  @override
  Future<void> reorderQuestions(List<int> orderedIds) => _db.transaction(() async {
    for (final (index, id) in orderedIds.indexed) {
      await _writeQuestion(id, JournalQuestionsCompanion(sortOrder: Value(index)));
    }
  });

  @override
  Future<void> dropQuestion(int id) => _db.transaction(() async {
    final answered =
        await (_db.select(_db.ownAnswers)
              ..where((a) => a.questionId.equals(id))
              ..limit(1))
            .get();
    if (answered.isEmpty) {
      await (_db.delete(_db.journalQuestions)..where((q) => q.id.equals(id))).go();
    } else {
      await _writeQuestion(id, JournalQuestionsCompanion(archivedAt: Value(_clock().toUtc())));
    }
  });

  @override
  Future<void> reviveQuestion(int id) =>
      _writeQuestion(id, const JournalQuestionsCompanion(archivedAt: Value(null)));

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

    await (_db.delete(_db.ownAnswers)..where((a) => a.entryId.equals(id))).go();
    for (final MapEntry(key: question, value: answer) in draft.own.entries) {
      if (answer.trim().isEmpty) continue;
      await _db
          .into(_db.ownAnswers)
          .insert(
            OwnAnswersCompanion.insert(
              entryId: id,
              questionId: question,
              answer: answer.trim(),
            ),
          );
    }

    if (draft.hasWords) {
      await _xp.award(XpSource.journal, draft.day.iso, XpRules.journal);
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
