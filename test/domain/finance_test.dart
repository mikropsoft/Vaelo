import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/l10n/l10n.dart';
import 'package:vaelo/features/finance/domain/finance.dart';
import 'package:vaelo/features/finance/domain/finance_summary.dart';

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
    expect(parseAmount('12.50'), 1250);
    expect(parseAmount('12,5'), 1250);
    expect(parseAmount('1,234.56'), 123456);
    expect(parseAmount('1.234,56'), 123456);
    expect(parseAmount('abc'), isNull);
  });

  test('money is written for the language and currency', () {
    final formats = Formats(l10n: english, currency: 'USD', use24Hour: false);
    expect(formats.money(123456), r'$1,234.56');
    expect(formats.money(-500), r'−$5.00');
    expect(formats.compactMoney(0), r'$0');
    expect(formats.compactMoney(150000), r'$1.5K');
  });

  test('an amount can be edited in the way it was typed', () {
    for (final code in ['en', 'de', 'ar', 'hi', 'zh_Hant']) {
      final formats = Formats(
        l10n: lookupAppLocalizations(parseLocale(code)),
        currency: 'EUR',
        use24Hour: true,
      );
      expect(parseAmount(formats.amountInput(123450)), 123450, reason: code);
    }
  });
}
