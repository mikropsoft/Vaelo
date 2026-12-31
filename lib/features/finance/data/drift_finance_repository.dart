import 'dart:math';

import 'package:collection/collection.dart';
import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/photo_rows.dart';
import '../../../core/database/row_memory.dart';
import '../../../core/database/trash_store.dart';
import '../../../core/domain/day.dart';
import '../../../core/domain/trash.dart';
import '../../../core/utils/clock.dart';
import '../domain/account.dart';
import '../domain/finance.dart';

class DriftFinanceRepository implements FinanceRepository {
  DriftFinanceRepository(this._db, this._clock) : _trash = TrashStore(_db, _clock);

  final AppDatabase _db;
  final Clock _clock;
  final TrashStore _trash;
  late final _entries = RowMemory(_db, _db.ledgerEntries, orderBy: 'day DESC, id DESC');
  late final _photos = PhotoRows(_db, _db.entryPhotos, owner: 'entry_id');

  @override
  Stream<List<LedgerEntry>> watchEntries() => _db.observe(
    [_db.ledgerEntries, _db.entryParts, _db.entryPhotos],
    () => _db.transaction(() async {
      final entries = await _entries.load();
      final parts = (await _db.select(_db.entryParts).get()).groupListsBy((p) => p.entryId);
      final photos = (await _photos.list(
        ({required id, required owner, required width, required height, required sortOrder}) =>
            EntryPhoto(
              id: id,
              entryId: owner,
              width: width,
              height: height,
              sortOrder: sortOrder,
            ),
      )).groupListsBy((p) => p.entryId);
      if (parts.isEmpty && photos.isEmpty) return entries;
      return [
        for (final entry in entries)
          parts.containsKey(entry.id) || photos.containsKey(entry.id)
              ? entry.holding(parts: parts[entry.id], photos: photos[entry.id])
              : entry,
      ];
    }),
  );

  @override
  Stream<List<CategoryRule>> watchRules() => _db.observe([
    _db.categoryRules,
  ], (_db.select(_db.categoryRules)..orderBy([(r) => OrderingTerm(expression: r.id)])).get);

  @override
  Future<void> setRule(String words, int categoryId) => _db.transaction(() async {
    final wanted = words.trim();
    if (wanted.isEmpty) throw ArgumentError.value(words, 'words', 'must not be empty');
    await (_db.delete(_db.categoryRules)..where((r) => r.words.equals(wanted))).go();
    await _db
        .into(_db.categoryRules)
        .insert(
          CategoryRulesCompanion.insert(
            words: wanted,
            categoryId: categoryId,
            createdAt: _clock().toUtc(),
          ),
        );
  });

  @override
  Future<void> deleteRule(int id) =>
      (_db.delete(_db.categoryRules)..where((r) => r.id.equals(id))).go();

  @override
  Future<Uint8List?> photo(int id) => _photos.content(id);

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
  Stream<List<Account>> watchAccounts() => _db.observe(
    [_db.accounts],
    () =>
        (_db.select(_db.accounts)..orderBy([
              (a) => OrderingTerm(expression: a.sortOrder),
              (a) => OrderingTerm(expression: a.id),
            ]))
            .get(),
  );

  @override
  Stream<List<Transfer>> watchTransfers() => _db.observe(
    [_db.transfers],
    () => (_db.select(
      _db.transfers,
    )..orderBy([(t) => OrderingTerm.desc(t.day), (t) => OrderingTerm.desc(t.id)])).get(),
  );

  @override
  Future<int> saveEntry(LedgerDraft draft) => _db.transaction(() async {
    final now = _clock().toUtc();
    final fields = _entry(draft);
    final int id;
    if (draft.id case final old?) {
      id = old;
      await _db.claim('ledger_entries', id);
      await (_db.update(_db.ledgerEntries)..where((e) => e.id.equals(id))).write(fields);
      await (_db.delete(_db.entryParts)..where((p) => p.entryId.equals(id))).go();
    } else {
      id = await _db.into(_db.ledgerEntries).insert(fields.copyWith(createdAt: Value(now)));
    }
    if (draft.parts.fold(0, (sum, part) => sum + _positive(part.amount)) > draft.amount) {
      throw ArgumentError.value(draft.parts, 'parts', 'must not be more than the amount');
    }
    for (final part in draft.parts) {
      await _db
          .into(_db.entryParts)
          .insert(
            EntryPartsCompanion.insert(
              entryId: id,
              categoryId: Value(part.categoryId),
              amount: part.amount,
            ),
          );
    }
    for (final photo in draft.droppedPhotos) {
      await _photos.remove(photo);
    }
    for (final photo in draft.newPhotos) {
      await _photos.add(id, photo, now);
    }
    return id;
  });

  LedgerEntriesCompanion _entry(LedgerDraft draft) => LedgerEntriesCompanion(
    kind: Value(draft.kind),
    amount: Value(_positive(draft.amount)),
    categoryId: Value(draft.categoryId),
    description: Value(draft.description.trim()),
    day: Value(draft.day),
    starred: Value(draft.starred),
    accountId: Value(draft.accountId),
  );

  static int _positive(int amount) =>
      amount > 0 ? amount : throw ArgumentError.value(amount, 'amount', 'must be positive');

  @override
  Future<List<int>> saveEntries(List<LedgerDraft> drafts) => _db.transaction(() async {
    final now = _clock().toUtc();
    return [
      for (final draft in drafts)
        await _db.into(_db.ledgerEntries).insert(_entry(draft).copyWith(createdAt: Value(now))),
    ];
  });

  @override
  Future<void> removeEntries(List<int> ids) => _db.transaction(() async {
    // A question to the database holds only so many values.
    for (final some in ids.slices(1000)) {
      await (_db.delete(_db.ledgerEntries)..where((e) => e.id.isIn(some))).go();
    }
  });

  @override
  Future<int?> deleteEntry(int id) async {
    final entry = await (_db.select(
      _db.ledgerEntries,
    )..where((e) => e.id.equals(id))).getSingleOrNull();
    return entry == null ? null : _trash.discard(TrashKind.entry, id, title: entry.description);
  }

  @override
  Future<void> setBudget({
    required int? categoryId,
    required int? amount,
    Day? since,
    int carried = 0,
  }) => _db.transaction(() async {
    await (_db.delete(_db.budgets)..where(
          (b) => categoryId == null ? b.categoryId.isNull() : b.categoryId.equals(categoryId),
        ))
        .go();
    if (amount != null && amount > 0) {
      await _db
          .into(_db.budgets)
          .insert(
            BudgetsCompanion.insert(
              categoryId: Value(categoryId),
              amount: amount,
              sinceDay: Value(since),
              carried: Value(carried),
            ),
          );
    }
  });

  @override
  Future<void> restartBudgets(Day since) => _db
      .update(_db.budgets)
      .write(BudgetsCompanion(sinceDay: Value(since), carried: const Value(0)));

  @override
  Future<int> saveSubscription(SubscriptionDraft draft) async {
    final amount = _positive(draft.amount);
    final id = await _db.transaction(() async {
      final today = Day.of(_clock());
      final interval = max(1, draft.interval);
      final untilDay = switch (draft.untilDay) {
        final until? => Day.max(until, draft.startDay),
        null => null,
      };
      final calendar = RenewalCalendar(
        startDay: draft.startDay,
        cycle: draft.cycle,
        interval: interval,
        untilDay: untilDay,
      );
      final fields = SubscriptionsCompanion(
        name: Value(draft.name.trim()),
        amount: Value(amount),
        kind: Value(draft.kind),
        cycle: Value(draft.cycle),
        interval: Value(interval),
        categoryId: Value(draft.categoryId),
        hue: Value(draft.hue),
        startDay: Value(draft.startDay),
        untilDay: Value(untilDay),
        reminderDays: Value(draft.reminderDays),
        accountId: Value(draft.accountId),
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
          (existing.startDay != draft.startDay ||
              existing.cycle != draft.cycle ||
              existing.interval != interval ||
              existing.isOver);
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
      final calendar = existing.calendar;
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
  Future<int> saveAccount(AccountDraft draft) => _db.transaction(() async {
    final name = draft.name.trim();
    if (name.isEmpty) throw ArgumentError.value(draft.name, 'name', 'must not be empty');
    final fields = AccountsCompanion(
      name: Value(name),
      hue: Value(draft.hue),
      icon: Value(draft.icon),
      openingBalance: Value(draft.openingBalance),
    );
    if (draft.id case final id?) {
      await _db.claim('accounts', id);
      await (_db.update(_db.accounts)..where((a) => a.id.equals(id))).write(fields);
      return id;
    }
    final last = _db.accounts.sortOrder.max();
    final row = await (_db.selectOnly(_db.accounts)..addColumns([last])).getSingle();
    return _db
        .into(_db.accounts)
        .insert(
          fields.copyWith(
            sortOrder: Value((row.read(last) ?? -1) + 1),
            createdAt: Value(_clock().toUtc()),
          ),
        );
  });

  @override
  Future<void> reorderAccounts(List<int> orderedIds) => _db.transaction(() async {
    for (final (index, id) in orderedIds.indexed) {
      await (_db.update(
        _db.accounts,
      )..where((a) => a.id.equals(id))).write(AccountsCompanion(sortOrder: Value(index)));
    }
  });

  @override
  Future<int?> deleteAccount(int id) async {
    final account = await (_db.select(
      _db.accounts,
    )..where((a) => a.id.equals(id))).getSingleOrNull();
    return account == null ? null : _trash.discard(TrashKind.account, id, title: account.name);
  }

  @override
  Future<int> saveTransfer(TransferDraft draft) async {
    final fields = TransfersCompanion(
      fromId: Value(draft.fromId),
      toId: Value(draft.toId),
      amount: Value(_positive(draft.amount)),
      day: Value(draft.day),
      description: Value(draft.description.trim()),
    );
    if (draft.fromId == draft.toId && draft.fromId != null) {
      throw ArgumentError.value(draft.toId, 'toId', 'must be another account');
    }
    if (draft.id case final id?) {
      await _db.claim('transfers', id);
      await (_db.update(_db.transfers)..where((t) => t.id.equals(id))).write(fields);
      return id;
    }
    return _db.into(_db.transfers).insert(fields.copyWith(createdAt: Value(_clock().toUtc())));
  }

  @override
  Future<int?> deleteTransfer(int id) async {
    final transfer = await (_db.select(
      _db.transfers,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return transfer == null
        ? null
        : _trash.discard(TrashKind.transfer, id, title: transfer.description);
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
      if (sub.isOver) continue;
      final calendar = sub.calendar;
      var renewal = sub.nextDue;
      while (!renewal.isAfter(today) && !calendar.isOverOn(renewal)) {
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
                accountId: Value(sub.accountId),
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
