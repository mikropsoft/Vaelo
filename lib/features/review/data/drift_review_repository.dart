import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/trash_store.dart';
import '../../../core/domain/day.dart';
import '../../../core/domain/trash.dart';
import '../../../core/utils/clock.dart';
import '../../achievements/data/xp_ledger.dart';
import '../../achievements/domain/experience.dart';
import '../domain/weekly_review.dart';

class DriftReviewRepository implements ReviewRepository {
  DriftReviewRepository(this._db, this._clock)
    : _xp = XpLedger(_db, _clock),
      _trash = TrashStore(_db, _clock);

  final AppDatabase _db;
  final Clock _clock;
  final XpLedger _xp;
  final TrashStore _trash;

  @override
  Stream<List<WeeklyReview>> watchReviews() => _db.observe(
    [_db.weeklyReviews],
    () =>
        (_db.select(_db.weeklyReviews)..orderBy([(r) => OrderingTerm.desc(r.weekStart)])).get(),
  );

  @override
  Stream<List<WeeklyIntention>> watchIntentions() => _db.observe(
    [_db.weeklyIntentions],
    () =>
        (_db.select(_db.weeklyIntentions)..orderBy([
              (i) => OrderingTerm(expression: i.weekStart),
              (i) => OrderingTerm(expression: i.sortOrder),
            ]))
            .get(),
  );

  @override
  Future<void> saveReview({
    required Day weekStart,
    required String wins,
    required String lessons,
  }) => _db.transaction(() async {
    final now = _clock().toUtc();
    final existing = await (_db.select(
      _db.weeklyReviews,
    )..where((r) => r.weekStart.equalsValue(weekStart))).getSingleOrNull();
    if (existing != null) await _db.claim('weekly_reviews', existing.id);
    await _db
        .into(_db.weeklyReviews)
        .insert(
          WeeklyReviewsCompanion.insert(
            weekStart: weekStart,
            wins: wins.trim(),
            lessons: lessons.trim(),
            updatedAt: now,
          ),
          onConflict: DoUpdate(
            (_) => WeeklyReviewsCompanion(
              wins: Value(wins.trim()),
              lessons: Value(lessons.trim()),
              updatedAt: Value(now),
            ),
            target: [_db.weeklyReviews.weekStart],
          ),
        );
    if (wins.trim().isNotEmpty || lessons.trim().isNotEmpty) {
      await _xp.award('review:${weekStart.iso}', XpSource.review, XpRules.review);
    }
  });

  @override
  Future<void> addIntention(Day weekStart, String title) => _db.transaction(() async {
    if (title.trim().isEmpty) return;
    final last = _db.weeklyIntentions.sortOrder.max();
    final row = await (_db.selectOnly(_db.weeklyIntentions)..addColumns([last])).getSingle();
    await _db
        .into(_db.weeklyIntentions)
        .insert(
          WeeklyIntentionsCompanion.insert(
            weekStart: weekStart,
            title: title.trim(),
            done: false,
            sortOrder: (row.read(last) ?? -1) + 1,
          ),
        );
  });

  @override
  Future<void> setIntentionDone(int id, {required bool done}) => (_db.update(
    _db.weeklyIntentions,
  )..where((i) => i.id.equals(id))).write(WeeklyIntentionsCompanion(done: Value(done)));

  @override
  Future<int?> deleteIntention(int id) async {
    final intention = await (_db.select(
      _db.weeklyIntentions,
    )..where((i) => i.id.equals(id))).getSingleOrNull();
    return intention == null
        ? null
        : _trash.discard(TrashKind.intention, id, title: intention.title);
  }
}
