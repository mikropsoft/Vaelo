import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/domain/photo.dart';
import 'package:vaelo/features/categories/domain/category.dart';
import 'package:vaelo/features/finance/domain/finance.dart';
import 'package:vaelo/features/finance/domain/finance_summary.dart';

import '../support/test_vault.dart';

void main() {
  PhotoDraft photo(int seed) =>
      PhotoDraft(content: Uint8List.fromList([seed, 2, 3]), width: 4, height: 2);

  group('an entry in parts', () {
    late TestVault v;
    late int food;
    late int home;

    setUp(() async {
      v = TestVault();
      food = await v.category(CategoryModule.expense, 'groceries');
      home = await v.category(CategoryModule.expense, 'housing');
    });

    Future<LedgerEntry> only() async => (await v.finance.watchEntries().first).single;

    Future<int> shopping({int? id, List<PartDraft> parts = const []}) => v.finance.saveEntry(
      LedgerDraft(
        id: id,
        kind: EntryKind.expense,
        amount: 100000,
        categoryId: food,
        day: v.today,
        parts: parts,
      ),
    );

    test('counts for every category it belongs to', () async {
      final id = await shopping(parts: [(categoryId: home, amount: 30000)]);
      var entry = await only();
      expect(entry.shares, [
        (categoryId: food, amount: 70000),
        (categoryId: home, amount: 30000),
      ]);
      expect((entry.isIn(home), entry.isIn(null)), (true, false));
      final month = FinanceSummary(range: DayRange.month(v.today), entries: [entry]);
      expect(month.expense, 100000);
      expect(month.expenseByCategory, {food: 70000, home: 30000});

      await shopping(id: id, parts: [(categoryId: home, amount: 100000)]);
      entry = await only();
      expect(entry.shares, [(categoryId: home, amount: 100000)], reason: 'nothing is left');
      await shopping(id: id);
      expect((await only()).shares, [(categoryId: food, amount: 100000)]);
    });

    test('never adds up to more than was paid', () async {
      await expectLater(
        shopping(parts: [(categoryId: home, amount: 60000), (categoryId: null, amount: 50000)]),
        throwsArgumentError,
      );
      expect(await v.finance.watchEntries().first, isEmpty, reason: 'nothing half done');
    });

    test('keeps its parts and its receipt through the trash and a backup', () async {
      final id = await v.finance.saveEntry(
        LedgerDraft(
          kind: EntryKind.expense,
          amount: 100000,
          categoryId: food,
          day: v.today,
          parts: [(categoryId: home, amount: 30000)],
          newPhotos: [photo(1), photo(9)],
        ),
      );
      final item = await v.finance.deleteEntry(id);
      expect(await v.finance.watchEntries().first, isEmpty);
      await v.trash.restore(item!);
      expect((await only()).photos.map((p) => p.aspect), [2, 2]);

      final other = TestVault();
      await other.backup.restoreText(await v.backup.exportText());
      final entry = (await other.finance.watchEntries().first).single;
      expect(entry.parts.single.amount, 30000);
      expect(await other.finance.photo(entry.photos.last.id), [9, 2, 3]);

      await v.finance.saveEntry(
        LedgerDraft(
          id: id,
          kind: EntryKind.expense,
          amount: 100000,
          day: v.today,
          droppedPhotos: {(await only()).photos.first.id},
          newPhotos: [photo(5)],
        ),
      );
      final contents = [for (final p in (await only()).photos) await v.finance.photo(p.id)];
      expect(contents.map((c) => c!.first), [9, 5]);
    });

    test('stays readable when the category of a part is gone', () async {
      await shopping(parts: [(categoryId: home, amount: 30000)]);
      await v.categories.delete(home, title: 'Housing');
      expect((await only()).shares.last, (categoryId: null, amount: 30000));
    });
  });

  group('something that renews', () {
    SubscriptionDraft draft(
      TestVault v, {
      int? id,
      BillingCycle cycle = BillingCycle.weekly,
      int interval = 4,
      Day? start,
      Day? until,
    }) => SubscriptionDraft(
      id: id,
      name: 'Phone',
      amount: 60000,
      cycle: cycle,
      interval: interval,
      hue: Hue.sky,
      startDay: start ?? v.today,
      untilDay: until,
    );

    test('every four weeks costs thirteen times a year', () async {
      final v = TestVault();
      await v.finance.saveSubscription(draft(v));
      final sub = (await v.finance.watchSubscriptions().first).single;
      expect(sub.perYear, 780000);
      expect(sub.perMonth, 65000);
      expect(sub.nextDue, v.today.addDays(28), reason: 'the first one is booked');
      v.now = v.now.add(const Duration(days: 60));
      expect(await v.finance.bookDueRenewals(), 2);
    });

    test('ends with the last instalment', () async {
      final v = TestVault();
      final start = Day(2026, 1, 31);
      final plan = RenewalCalendar(startDay: start, cycle: BillingCycle.monthly).ending(3);
      expect((plan.untilDay, plan.times), (Day(2026, 3, 31), 3));
      final id = await v.finance.saveSubscription(
        draft(v, cycle: BillingCycle.monthly, interval: 1, start: start, until: plan.untilDay),
      );
      Future<Subscription> sub() async => (await v.finance.watchSubscriptions().first).single;
      expect((await sub()).nextDue, Day(2026, 3, 31));
      v.now = DateTime(2026, 8, 5, 9);
      expect(await v.finance.bookDueRenewals(), 1);
      expect(await v.finance.bookDueRenewals(), 0);
      expect(((await sub()).isOver, (await sub()).isRunning), (true, false));
      expect(SubscriptionTotals([await sub()]).monthly, 0);

      // Going on again begins now and does not make up for the months between.
      await v.finance.saveSubscription(
        draft(v, id: id, cycle: BillingCycle.monthly, interval: 1, start: start),
      );
      expect((await sub()).nextDue, Day(2026, 8, 31));
      expect(await v.finance.watchEntries().first, hasLength(1));
    });
  });

  test('a rule takes the place of an older one with the same words', () async {
    final v = TestVault();
    final food = await v.category(CategoryModule.expense, 'groceries');
    final home = await v.category(CategoryModule.expense, 'housing');
    await v.finance.setRule('Market', food);
    await v.finance.setRule(' market ', home);
    final rule = (await v.finance.watchRules().first).single;
    expect((rule.words, rule.categoryId), ('market', home));
    await v.categories.delete(home, title: 'Housing');
    expect(await v.finance.watchRules().first, isEmpty);
  });
}
