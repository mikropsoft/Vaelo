import 'dart:math' as math;

import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/domain/day.dart';
import '../../../core/utils/clock.dart';
import '../domain/experience.dart';

/// Pays and takes back XP. Repositories call it inside the transaction of the
/// activity itself, so activity and XP can never drift apart.
class XpLedger {
  const XpLedger(this._db, this._clock);

  final AppDatabase _db;
  final Clock _clock;

  Future<void> award(XpSource source, Object id, int amount) async {
    final now = _clock();
    final day = Day.of(now);
    var granted = amount;

    final cap = XpRules.dailyCap[source];
    if (cap != null) {
      final sum = _db.xpEvents.amount.sum();
      final row =
          await (_db.selectOnly(_db.xpEvents)
                ..addColumns([sum])
                ..where(
                  _db.xpEvents.source.equalsValue(source) & _db.xpEvents.day.equalsValue(day),
                ))
              .getSingle();
      granted = math.min(amount, cap - (row.read(sum) ?? 0));
    }
    if (granted <= 0) return;

    await _db
        .into(_db.xpEvents)
        .insert(
          XpEventsCompanion.insert(
            key: source.keyOf(id),
            source: source,
            amount: granted,
            day: day,
            createdAt: now.toUtc(),
          ),
          mode: InsertMode.insertOrIgnore,
        );
  }

  Future<void> revoke(XpSource source, Object id) =>
      (_db.delete(_db.xpEvents)..where((e) => e.key.equals(source.keyOf(id)))).go();
}
