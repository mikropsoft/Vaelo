import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/trash_store.dart';
import '../../../core/domain/day.dart';
import '../../../core/domain/trash.dart';
import '../../../core/utils/clock.dart';
import '../domain/finance.dart';

class DriftFinanceRepository implements FinanceRepository {
  DriftFinanceRepository(this._db, this._clock) : _trash = TrashStore(_db, _clock);

  final AppDatabase _db;
  final Clock _clock;
  final TrashStore _trash;

  @override
  Stream<List<LedgerEntry>> watchEntries() => _db.observe(
    [_db.ledgerEntries],
    () => (_db.select(
      _db.ledgerEntries,
    )..orderBy([(e) => OrderingTerm.desc(e.day), (e) => OrderingTerm.desc(e.id)])).get(),
  );

  @override
  Stream<List<Budget>> watchBudgets() =>
      _db.observe([_db.budgets], _db.select(_db.budgets).get);

  @override
  Stream<List<Subscription>> watchSubscriptions() => _db.observe(
    [_db.subscriptions],
    () =>
        (_db.select(_db.subscriptions)..orderBy([
              (s) => OrderingTerm(expression: s.paused),
              (s) => OrderingTerm(expression: s.nextDue),
            ]))
            .get(),
  );

  @override
  Future<int> saveEntry(LedgerDraft draft) async {
    if (draft.amount <= 0) {
      throw ArgumentError.value(draft.amount, 'amount', 'must be positive');
    }
    final fields = LedgerEntriesCompanion(
      kind: Value(draft.kind),
      amount: Value(draft.amount),
      categoryId: Value(draft.categoryId),
      description: Value(draft.description.trim()),
      day: Value(draft.day),
      starred: Value(draft.starred),
    );
    final id = draft.id;
    if (id != null) {
      await _db.claim('ledger_entries', id);
      await (_db.update(_db.ledgerEntries)..where((e) => e.id.equals(id))).write(fields);
      return id;
    }
    return _db
        .into(_db.ledgerEntries)
        .insert(fields.copyWith(createdAt: Value(_clock().toUtc())));
  }

  @override
  Future<void> setStarred(int id, {required bool starred}) => (_db.update(
    _db.ledgerEntries,
  )..where((e) => e.id.equals(id))).write(LedgerEntriesCompanion(starred: Value(starred)));

  @override
  Future<int?> deleteEntry(int id) async {
    final entry = await (_db.select(
      _db.ledgerEntries,
    )..where((e) => e.id.equals(id))).getSingleOrNull();
    return entry == null ? null : _trash.discard(TrashKind.entry, id, title: entry.description);
  }

  @override
  Future<void> setBudget({required int? categoryId, required int? amount}) =>
      _db.transaction(() async {
        await (_db.delete(_db.budgets)..where(
              (b) =>
                  categoryId == null ? b.categoryId.isNull() : b.categoryId.equals(categoryId),
            ))
            .go();
        if (amount != null && amount > 0) {
          await _db
              .into(_db.budgets)
              .insert(BudgetsCompanion.insert(categoryId: Value(categoryId), amount: amount));
        }
      });

  @override
  Future<int> saveSubscription(SubscriptionDraft draft) async {
    if (draft.amount <= 0) {
      throw ArgumentError.value(draft.amount, 'amount', 'must be positive');
    }
    final id = await _db.transaction(() async {
      final today = Day.of(_clock());
      final calendar = RenewalCalendar(startDay: draft.startDay, cycle: draft.cycle);
      final fields = SubscriptionsCompanion(
        name: Value(draft.name.trim()),
        amount: Value(draft.amount),
        kind: Value(draft.kind),
        cycle: Value(draft.cycle),
        categoryId: Value(draft.categoryId),
        hue: Value(draft.hue),
        startDay: Value(draft.startDay),
        reminderDays: Value(draft.reminderDays),
        note: Value(draft.note.trim()),
      );
      if (draft.id == null) {
        return _db
            .into(_db.subscriptions)
            .insert(
              fields.copyWith(
                nextDue: Value(calendar.firstOnOrAfter(today)),
                paused: const Value(false),
                createdAt: Value(_clock().toUtc()),
              ),
            );
      }
      final id = draft.id!;
      await _db.claim('subscriptions', id);
      final existing = await _findSubscription(id);
      final datesChanged =
          existing != null &&
          (existing.startDay != draft.startDay || existing.cycle != draft.cycle);
      await (_db.update(_db.subscriptions)..where((s) => s.id.equals(id))).write(
        datesChanged
            ? fields.copyWith(nextDue: Value(await _firstUnbooked(id, calendar, today)))
            : fields,
      );
      return id;
    });
    await bookDueRenewals();
    return id;
  }

  @override
  Future<void> setSubscriptionPaused(int id, {required bool paused}) async {
    await _db.transaction(() async {
      final existing = await _findSubscription(id);
      if (existing == null || existing.paused == paused) return;
      final calendar = RenewalCalendar(startDay: existing.startDay, cycle: existing.cycle);
      await (_db.update(_db.subscriptions)..where((s) => s.id.equals(id))).write(
        SubscriptionsCompanion(
          paused: Value(paused),
          nextDue: paused
              ? const Value.absent()
              : Value(await _firstUnbooked(id, calendar, Day.of(_clock()))),
        ),
      );
    });
    if (!paused) await bookDueRenewals();
  }

  @override
  Future<int?> deleteSubscription(int id) async {
    final sub = await _findSubscription(id);
    return sub == null ? null : _trash.discard(TrashKind.subscription, id, title: sub.name);
  }

  @override
  Future<int> bookDueRenewals() => _db.transaction(() async {
    final now = _clock();
    final today = Day.of(now);
    final due = await (_db.select(
      _db.subscriptions,
    )..where((s) => s.paused.equals(false) & s.nextDue.isSmallerOrEqualValue(today.iso))).get();
    var booked = 0;
    for (final sub in due) {
      final calendar = RenewalCalendar(startDay: sub.startDay, cycle: sub.cycle);
      var renewal = sub.nextDue;
      while (!renewal.isAfter(today)) {
        final inserted = await _db
            .into(_db.ledgerEntries)
            .insertReturningOrNull(
              LedgerEntriesCompanion.insert(
                kind: sub.kind,
                amount: sub.amount,
                categoryId: Value(sub.categoryId),
                description: sub.name,
                day: renewal,
                starred: false,
                subscriptionId: Value(sub.id),
                subscriptionDue: Value(renewal),
                createdAt: now.toUtc(),
              ),
              mode: InsertMode.insertOrIgnore,
            );
        if (inserted != null) booked++;
        renewal = calendar.after(renewal);
      }
      await (_db.update(_db.subscriptions)..where((s) => s.id.equals(sub.id))).write(
        SubscriptionsCompanion(nextDue: Value(renewal)),
      );
    }
    return booked;
  });

  Future<Subscription?> _findSubscription(int id) =>
      (_db.select(_db.subscriptions)..where((s) => s.id.equals(id))).getSingleOrNull();

  Future<Day> _firstUnbooked(int id, RenewalCalendar calendar, Day today) async {
    final booked = await (_db.select(
      _db.ledgerEntries,
    )..where((e) => e.subscriptionId.equals(id))).get();
    final days = booked.map((e) => e.subscriptionDue).nonNulls.toSet();
    var candidate = calendar.firstOnOrAfter(today);
    while (days.contains(candidate)) {
      candidate = calendar.after(candidate);
    }
    return candidate;
  }
}
