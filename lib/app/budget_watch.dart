import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/domain/data_snapshot.dart';
import '../core/notifications/notification_id.dart';
import '../core/notifications/reminder_planner.dart' show channelName;
import '../core/providers/category_lookup.dart';
import '../core/providers/providers.dart';
import '../core/utils/trouble.dart';
import '../features/finance/domain/finance_summary.dart';
import '../features/settings/domain/app_settings.dart';

/// Tells the user once per month and budget when it runs low, and once more
/// when it is used up.
class BudgetWatch {
  const BudgetWatch(this._ref);

  final Ref _ref;

  Future<void> check(DataSnapshot data) async {
    final ref = _ref;
    if (ref.read(settingsProvider).mutedTopics.contains(ReminderTopic.budgets)) return;

    final gateway = ref.read(notificationGatewayProvider);
    if (!await gateway.isAllowed()) return;

    final month = data.moneyMonths.of(data.moneyMonths.monthOf(data.today));
    final device = ref.read(deviceStoreProvider);
    for (final status in budgetStatuses(
      FinanceSummary(range: month, entries: data.entries),
      budgets: data.budgets,
      entries: data.entries,
      months: data.moneyMonths,
    )) {
      if (status.level == BudgetLevel.calm) continue;
      final over = status.level == BudgetLevel.over;
      final notice = over ? 'budgetNotice' : 'budgetClose';
      final key = '$notice:${status.budget.categoryId ?? 'all'}:${month.start.iso}';
      if (await device.read(key) != null) continue;
      await device.write(key, '1');
      // Those of earlier months have done their work.
      for (final old in ['budgetNotice:', 'budgetClose:']) {
        await device.forget(old, except: (key) => key.endsWith(':${month.start.iso}'));
      }
      final formats = ref.read(formatsProvider);
      final category = ref.read(categoryByIdProvider)[status.budget.categoryId];
      await gateway.show(
        id: NotificationId.budget(status.budget.categoryId),
        topic: ReminderTopic.budgets,
        channelName: channelName(formats.l10n, ReminderTopic.budgets),
        title: over ? formats.l10n.notifyBudgetTitle : formats.l10n.notifyBudgetCloseTitle,
        body: ref.read(settingsProvider).hideTitles
            ? formats.l10n.notifyHidden
            : formats.l10n.notifyBudgetBody(
                category == null
                    ? formats.l10n.financeOverallBudget
                    : categoryLabel(formats.l10n, category),
                formats.money(status.spent),
                formats.money(status.limit),
              ),
        route: '/finance',
      );
    }
  }
}

final budgetWatchProvider = Provider<BudgetWatch>((ref) {
  final watch = BudgetWatch(ref);
  ref.listen(snapshotProvider, (previous, next) {
    final (before, data) = (previous?.value, next.value);
    if (data == null || before == null || identical(before.entries, data.entries)) return;
    watch.check(data).unattended('budgets');
  });
  return watch;
});
