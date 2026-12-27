import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/l10n/l10n.dart';
import 'package:vaelo/features/finance/domain/finance.dart';
import 'package:vaelo/features/finance/domain/finance_summary.dart';
import 'package:vaelo/features/finance/domain/money_months.dart';

import '../support/test_vault.dart';

void main() {
  test('renewals on the 31st do not drift', () {
    final calendar = RenewalCalendar(startDay: Day(2026, 1, 31), cycle: BillingCycle.monthly);
    expect(calendar.within(DayRange(Day(2026, 1, 1), Day(2026, 5, 31))), [
      Day(2026, 1, 31),
      Day(2026, 2, 28),
      Day(2026, 3, 31),
      Day(2026, 4, 30),
      Day(2026, 5, 31),
    ]);
  });

  test('the next renewal is found for every cycle, even years later', () {
    for (final cycle in BillingCycle.values) {
      final calendar = RenewalCalendar(startDay: Day(2020, 2, 29), cycle: cycle);
      final next = calendar.firstOnOrAfter(Day(2026, 3, 11));
      expect(next.isBefore(Day(2026, 3, 11)), isFalse);
      expect(calendar.after(next).isAfter(next), isTrue);
    }
  });

  test('budget levels change at 85 and above 100 percent', () {
    BudgetLevel at(int spent) => BudgetStatus(
      budget: const Budget(id: 1, categoryId: null, amount: 1000),
      spent: spent,
    ).level;
    expect(at(849), BudgetLevel.calm);
    expect(at(850), BudgetLevel.close);
    expect(at(1000), BudgetLevel.close);
    expect(at(1001), BudgetLevel.over);
  });

  test('typed amounts are read in many spellings', () {
    final formats = Formats(l10n: english, currency: 'USD', use24Hour: false);
    expect(formats.readAmount('12.50'), 12500);
    expect(formats.readAmount('12,5'), 12500);
    expect(formats.readAmount('1,234.56'), 1234560);
    expect(formats.readAmount('1.234,56'), 1234560);
    expect(formats.readAmount('0,500'), 500);
    expect(formats.readAmount('abc'), isNull);
  });

  test('a mark with three digits behind it is read as the currency needs it', () {
    Formats of(String code, String currency) => Formats(
      l10n: lookupAppLocalizations(parseLocale(code)),
      currency: currency,
      use24Hour: true,
    );
    expect(of('en', 'KWD').readAmount('1.250'), 1250, reason: 'fils are thousandths');
    expect(of('en', 'KWD').money(1250), contains('1.250'));
    expect(of('en', 'USD').readAmount('1.250'), 1250000);
    expect(of('tr', 'TRY').readAmount('1.250'), 1250000);
  });

  test('money is written for the language and currency', () {
    final formats = Formats(l10n: english, currency: 'USD', use24Hour: false);
    expect(formats.money(1234560), r'$1,234.56');
    expect(formats.money(-5000), r'−$5.00');
    expect(formats.compactMoney(0), r'$0');
    expect(formats.compactMoney(1500000), r'$1.5K');
  });

  test('an amount can be edited in the way it was typed', () {
    for (final code in ['en', 'de', 'ar', 'hi', 'zh_Hant']) {
      for (final (currency, amount) in [('EUR', 1234500), ('JPY', 1234000), ('KWD', 1234567)]) {
        final formats = Formats(
          l10n: lookupAppLocalizations(parseLocale(code)),
          currency: currency,
          use24Hour: true,
        );
        final written = formats.amountInput(amount);
        expect(formats.readAmount(written), amount, reason: '$code: $written');
      }
    }
  });

  group('a month that begins on payday', () {
    test('is named after the calendar month most of it lies in', () {
      const late = MoneyMonths(startDay: 25);
      expect(late.of(Day(2026, 3, 1)), DayRange(Day(2026, 2, 25), Day(2026, 3, 24)));
      expect(late.monthOf(Day(2026, 3, 24)), Day(2026, 3, 1));
      expect(late.monthOf(Day(2026, 3, 25)), Day(2026, 4, 1));
      const early = MoneyMonths(startDay: 10);
      expect(early.of(Day(2026, 3, 1)), DayRange(Day(2026, 3, 10), Day(2026, 4, 9)));
      expect(early.monthOf(Day(2026, 3, 9)), Day(2026, 2, 1));
    });

    test('leaves no day out and counts none twice', () {
      for (var start = 1; start <= 31; start++) {
        final months = MoneyMonths(startDay: start);
        var month = Day(2027, 12, 1);
        for (var i = 0; i < 5; i++) {
          final range = months.of(month);
          final next = months.of(month.addMonths(1));
          expect(next.start, range.end.addDays(1), reason: 'start $start');
          for (final day in range.days) {
            expect(months.monthOf(day), month, reason: 'start $start, ${day.iso}');
          }
          month = month.addMonths(1);
        }
      }
    });
  });

  test('what is left of a budget can go to the next month', () {
    var id = 0;
    LedgerEntry spent(Day day, int amount) => LedgerEntry(
      id: ++id,
      kind: EntryKind.expense,
      amount: amount,
      categoryId: null,
      description: '',
      day: day,
      starred: false,
      subscriptionId: null,
      subscriptionDue: null,
      createdAt: DateTime.utc(2026),
    );
    BudgetStatus march(
      List<LedgerEntry> entries, {
      CarryOver carryOver = CarryOver.last,
      Day? since,
      int carried = 0,
    }) {
      final months = MoneyMonths(carryOver: carryOver);
      final range = months.of(Day(2026, 3, 1));
      return budgetStatuses(
        FinanceSummary(range: range, entries: entries),
        budgets: [
          Budget(id: 1, categoryId: null, amount: 100000, sinceDay: since, carried: carried),
        ],
        entries: entries,
        months: months,
      ).single;
    }

    final frugal = [spent(Day(2026, 2, 3), 70000), spent(Day(2026, 3, 2), 110000)];
    expect(march(frugal).carried, 30000);
    expect(march(frugal).level, BudgetLevel.calm);
    expect(march(frugal, carryOver: CarryOver.off).level, BudgetLevel.over);
    final wasteful = [spent(Day(2026, 2, 3), 150000), spent(Day(2026, 3, 2), 10000)];
    expect(march(wasteful).limit, 100000, reason: 'debts are not carried over');
    expect(march([spent(Day(2026, 3, 2), 10000)]).carried, 0, reason: 'nothing was kept');

    // 40 are left in December, January uses up 10 of them, February keeps 30.
    final long = [
      spent(Day(2025, 12, 5), 60000),
      spent(Day(2026, 1, 5), 110000),
      spent(Day(2026, 2, 5), 70000),
    ];
    int adding(Day? since, {int carried = 0, List<LedgerEntry>? entries}) => march(
      entries ?? long,
      carryOver: CarryOver.all,
      since: since,
      carried: carried,
    ).carried;
    expect(adding(Day(2025, 12, 20)), 60000);
    expect(adding(Day(2026, 1, 1)), 30000, reason: 'debts are forgotten');
    expect(adding(Day(2026, 1, 1), carried: 25000), 45000);
    expect(adding(null), 30000, reason: 'the last month alone');
    expect(adding(Day(2026, 3, 9), carried: 7000), 7000, reason: 'set this month');
    expect(adding(Day(2026, 4, 9), carried: 7000), 0, reason: 'before it was set');
    expect(march(long, since: Day(2025, 12, 1)).carried, 30000);
    final gap = [spent(Day(2025, 12, 5), 60000), spent(Day(2026, 2, 5), 70000)];
    expect(adding(Day(2025, 12, 1), entries: gap), 70000, reason: 'January adds nothing');
  });
}
