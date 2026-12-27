import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/core/widgets/overlays.dart';
import 'package:vaelo/features/categories/domain/category.dart';
import 'package:vaelo/features/finance/domain/account.dart';
import 'package:vaelo/features/finance/domain/finance.dart';

import '../support/app_harness.dart';

final _now = DateTime(2026, 7, 22, 14, 20);

/// Where the money lies, and the files banks have about it.
void main() {
  setUpAll(loadFonts);

  Finder field(int index) => find
      .descendant(of: find.byType(VSheet).last, matching: find.byType(EditableText))
      .at(index);

  Future<void> addAccount(
    AppHarness app,
    String name,
    String amount, {
    bool debt = false,
  }) async {
    await app.tap(find.bySemanticsLabel('New account').hitTestable().first);
    await app.tester.enterText(field(0), name);
    if (debt) await app.tap(find.text('Debt'));
    await app.tester.enterText(field(1), amount);
    await app.settle(2);
    await app.tap(find.text('Save'));
  }

  testWidgets('accounts are added, paid from and moved between', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/finance');
    await app.scrollTo(find.text('Accounts'));
    await app.tap(find.text('Accounts'));
    expect(find.text('Where your money lies'), findsOneWidget);
    await addAccount(app, 'Bank', '1000');
    await addAccount(app, 'Card', '250.50', debt: true);
    expect(find.text(r'$1,000.00'), findsOneWidget);
    expect(find.textContaining(r'$250.50'), findsOneWidget);
    expect(find.text(r'$749.50'), findsOneWidget, reason: 'all of them together');

    await app.tap(find.bySemanticsLabel('Transfer money'));
    await tester.enterText(field(0), '100');
    await app.settle(2);
    await app.tap(find.text('Save'));
    expect(find.text(r'$900.00'), findsOneWidget);
    expect(find.text('Bank to Card'), findsOneWidget);
    expect(find.text(r'$749.50'), findsOneWidget, reason: 'nothing was spent');
    expect(app.container.read(entriesProvider).value, isEmpty);

    await app.go('/finance/accounts/1');
    expect(find.text('To Card'), findsOneWidget);
    await app.tap(find.bySemanticsLabel('New entry').hitTestable().first);
    await tester.enterText(field(0), '40');
    await app.settle(2);
    expect(
      find.descendant(of: find.byType(VSheet), matching: find.text('Bank')),
      findsOneWidget,
    );
    await app.tap(find.text('Save'));
    await app.dismissCelebrations();
    expect(app.container.read(entriesProvider).value!.single.accountId, 1);
    expect(find.text(r'$860.00'), findsOneWidget);

    await app.tap(find.bySemanticsLabel('Edit'));
    await app.tap(find.bySemanticsLabel('Delete'));
    await app.tap(find.text('Delete').last);
    expect(app.container.read(accountsProvider).value!.single.name, 'Card');
    expect(app.container.read(entriesProvider).value!.single.accountId, isNull);
    await app.tap(find.text('Undo'));
    expect(app.container.read(entriesProvider).value!.single.accountId, 1);
    await app.stop();
  });

  testWidgets('a transfer needs two accounts', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await tester.runAsync(() async {
      for (final name in ['Bank', 'Cash']) {
        await app.container
            .read(financeRepositoryProvider)
            .saveAccount(AccountDraft(name: name, hue: Hue.sky, icon: 'bank'));
      }
    });
    await app.go('/finance/accounts');
    await app.tap(find.bySemanticsLabel('Transfer money'));
    await tester.enterText(field(0), '100');
    await app.tap(find.text('To'));
    await app.tap(
      find.descendant(of: find.byType(VSheet).last, matching: find.text('Bank')).last,
    );
    await app.tap(find.text('Save'));
    expect(find.text('Choose two different accounts'), findsOneWidget);
    expect(app.container.read(transfersProvider).value, isEmpty);
    await app.stop();
  });

  const file = '''
Buchungstag;Text;Betrag
21.07.2026;REWE 4711;-23,45
20.07.2026;Gehalt;2.500,00
19.07.2026;REWE 4712;-10,00
01.08.2026;Not yet;-5,00
''';

  testWidgets('the payments of a bank statement are added once', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    final finance = app.container.read(financeRepositoryProvider);
    final categories = await tester.runAsync(
      () => app.container.read(categoryRepositoryProvider).watchAll().first,
    );
    final groceries = categories!.firstWhere(
      (c) => c.module == CategoryModule.expense && c.presetKey == 'groceries',
    );
    await tester.runAsync(
      () => finance.saveEntry(
        LedgerDraft(
          kind: EntryKind.expense,
          amount: 10000,
          categoryId: groceries.id,
          description: 'Rewe 4712',
          day: Day(2026, 7, 19),
        ),
      ),
    );
    await app.dismissCelebrations();
    app.files.next = utf8.encode(file);
    await app.go('/finance/history');
    await app.tap(find.bySemanticsLabel('Import bank statement'));
    expect(find.text('2 new payments'), findsOneWidget);
    expect(find.textContaining('1 payment is already in Vaelo'), findsOneWidget);
    expect(find.text('Order in the date'), findsNothing, reason: 'the 21st tells it');

    await app.tap(find.text('Amounts without a minus'));
    await app.tap(find.text('Expense').last);
    expect(find.text('3 new payments'), findsOneWidget, reason: 'all the other way round');
    await app.tap(find.text('Amounts without a minus'));
    await app.tap(find.text('Income').last);
    await app.tap(find.text('Add'));
    expect(find.text('2 payments added'), findsOneWidget);

    List<LedgerEntry> entries() => app.container.read(entriesProvider).value!;
    final shop = entries().firstWhere((e) => e.description == 'REWE 4711');
    expect((shop.amount, shop.categoryId), (23450, groceries.id));
    expect(entries().firstWhere((e) => e.description == 'Gehalt').kind, EntryKind.income);
    await app.tap(find.text('Undo'));
    expect(entries(), hasLength(1));

    await app.go('/settings/data');
    await app.scrollTo(find.text('Import bank statement'));
    await app.tap(find.text('Import bank statement'));
    await app.tap(find.text('Add'));
    await app.waitForMessages();
    await app.tap(find.text('Import bank statement'));
    expect(find.text('No new payments'), findsOneWidget);
    await app.tap(find.text('Add'));
    expect(entries(), hasLength(3), reason: 'there is nothing to add');
    await app.stop();
  });

  testWidgets('a file without payments says so', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    app.files.next = utf8.encode('Dear diary, today was nice.');
    await app.go('/finance/history');
    await app.tap(find.bySemanticsLabel('Import bank statement'));
    expect(find.text('No payments found. Choose a CSV file from your bank.'), findsOneWidget);
    await app.stop();
  });
}
