import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/database/app_database.dart';
import '../core/notifications/reminder_sync.dart' show channelName;
import '../core/providers/category_lookup.dart';
import '../core/providers/providers.dart';
import '../features/finance/domain/finance_summary.dart';
import '../features/settings/domain/app_settings.dart';

/// Tells the user once per month and budget when it runs low, and once more
/// when it is used up.
final budgetWatchProvider = Provider<void>((ref) {
  ref.listen(snapshotProvider, (previous, next) async {
    final data = next.value;
    if (data == null || previous?.value == null) return;
    if (identical(previous!.value!.entries, data.entries)) return;
    if (ref.read(settingsProvider).mutedTopics.contains(ReminderTopic.budgets)) return;

    final gateway = ref.read(notificationGatewayProvider);
    if (!await gateway.isAllowed()) return;

    final month = data.moneyMonths.of(data.moneyMonths.monthOf(data.today));
    final db = ref.read(databaseProvider);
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
      final seen = await (db.select(
        db.settingRows,
      )..where((r) => r.key.equals(key))).getSingleOrNull();
      if (seen != null) continue;
      await db
          .into(db.settingRows)
          .insertOnConflictUpdate(SettingRowsCompanion.insert(key: key, value: '1'));
      final formats = ref.read(formatsProvider);
      final category = ref.read(categoryByIdProvider)[status.budget.categoryId];
      await gateway.show(
        id: 910000000 + (status.budget.categoryId ?? 0),
        topic: ReminderTopic.budgets,
        channelName: channelName(formats.l10n, ReminderTopic.budgets),
        title: over ? formats.l10n.notifyBudgetTitle : formats.l10n.notifyBudgetCloseTitle,
        body: formats.l10n.notifyBudgetBody(
          category == null
              ? formats.l10n.financeOverallBudget
              : categoryLabel(formats.l10n, category),
          formats.money(status.spent),
          formats.money(status.limit),
        ),
        route: '/finance',
      );
    }
  });
});
