import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/settings/domain/app_settings.dart';
import '../database/app_database.dart';
import '../domain/day.dart';
import '../l10n/l10n.dart';
import '../providers/providers.dart';
import 'reminder_planner.dart';

String channelName(AppLocalizations l10n, ReminderTopic topic) => switch (topic) {
  ReminderTopic.tasks => l10n.channelTasks,
  ReminderTopic.habits => l10n.channelHabits,
  ReminderTopic.events => l10n.channelEvents,
  ReminderTopic.subscriptions => l10n.channelSubscriptions,
  ReminderTopic.focus => l10n.channelFocus,
  ReminderTopic.budgets => l10n.channelBudgets,
  ReminderTopic.journal => l10n.channelJournal,
  ReminderTopic.review => l10n.channelReview,
  ReminderTopic.backup => l10n.channelBackup,
  ReminderTopic.goals => l10n.channelGoals,
  ReminderTopic.summary => l10n.channelSummary,
};

/// Keeps the alarms registered with Android equal to what the data asks for.
class ReminderSync {
  ReminderSync(this._ref);

  /// Remembers on which day every reminder was last set anew.
  static const _renewedKey = 'remindersRenewed';

  /// The device's clock format, for work done while the app is closed.
  static const clockKey = 'device24Hour';

  /// Android says which reminders it was given, but not that it still keeps
  /// them: stopping an app by force drops its alarms silently. The next ones
  /// are therefore set again at every start, and all of them once a day.
  static const _alwaysAhead = Duration(days: 2);

  final Ref _ref;

  /// What Android was given, by number. Null until it has been asked.
  Map<int, PlannedReminder?>? _known;
  Timer? _debounce;
  bool _renewAll = false;
  bool _running = false;
  bool _again = false;

  void request() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), run);
  }

  void dispose() => _debounce?.cancel();

  /// Schedules everything anew in the next run.
  void invalidate() {
    _renewAll = true;
    request();
  }

  Future<void> run() async {
    if (_running) {
      _again = true;
      return;
    }
    _running = true;
    try {
      do {
        _again = false;
        await _apply();
      } while (_again);
    } on Object catch (error, stack) {
      _report(error, stack);
    } finally {
      _running = false;
    }
  }

  static void _report(Object error, StackTrace stack) => FlutterError.reportError(
    FlutterErrorDetails(exception: error, stack: stack, library: 'vaelo reminders'),
  );

  ReminderPlanner get _planner => ReminderPlanner(
    now: _ref.read(clockProvider)(),
    settings: _ref.read(settingsProvider),
    formats: _ref.read(formatsProvider),
  );

  Future<void> _apply() async {
    final data = _ref.read(snapshotProvider).value;
    if (data == null) return;
    final gateway = _ref.read(notificationGatewayProvider);
    final planner = _planner;
    final today = Day.of(planner.now).iso;
    final planned = planner.plan(data);
    final wanted = {for (final reminder in planned) reminder.id};

    final starting = _known == null;
    final known = _known ??= await gateway.pending();
    for (final MapEntry(key: id, value: reminder) in known.entries.toList()) {
      if (!ReminderPlanner.owns(id) || wanted.contains(id)) continue;
      // One that is on the screen, or was put off, stays while it is useful.
      final outside =
          ReminderPlanner.isSnoozed(id) || !(reminder?.when.isAfter(planner.now) ?? true);
      if (reminder != null && outside && planner.isOpen(reminder, data)) continue;
      await gateway.cancel(id);
      known.remove(id);
    }

    final all = _renewAll || starting && await _stored(_renewedKey) != today;
    _renewAll = false;
    final renewBefore = starting ? planner.now.add(_alwaysAhead) : planner.now;
    for (final reminder in planned) {
      final set = known[reminder.id]?.payload == reminder.payload;
      if (set && !all && reminder.when.isAfter(renewBefore)) continue;
      await _schedule(reminder);
    }
    if (all) await _store(_renewedKey, today);
    if (starting || all) await _store(clockKey, '${planner.formats.use24Hour}');
  }

  /// A reminder that Android refuses must not keep the others from being set.
  Future<void> _schedule(PlannedReminder reminder) async {
    try {
      await _ref
          .read(notificationGatewayProvider)
          .schedule(
            reminder,
            channelName: channelName(_ref.read(formatsProvider).l10n, reminder.topic),
          );
      _known?[reminder.id] = reminder;
    } on Object catch (error, stack) {
      _known?.remove(reminder.id);
      _report(error, stack);
    }
  }

  /// Shows [reminder] once more in a while.
  Future<void> snooze(PlannedReminder reminder) => _schedule(_planner.snoozed(reminder));

  Future<String?> _stored(String key) async {
    final db = _ref.read(databaseProvider);
    final row = await (db.select(
      db.settingRows,
    )..where((r) => r.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<void> _store(String key, String value) async {
    if (await _stored(key) == value) return;
    final db = _ref.read(databaseProvider);
    await db
        .into(db.settingRows)
        .insertOnConflictUpdate(SettingRowsCompanion.insert(key: key, value: value));
  }
}

final reminderSyncProvider = Provider<ReminderSync>((ref) {
  final sync = ReminderSync(ref);
  ref.onDispose(sync.dispose);
  ref.listen(snapshotProvider, (_, next) {
    if (next.hasValue) sync.request();
  });
  ref.listen(
    settingsProvider.select(
      (s) => (
        s.mutedTopics.fold(0, (bits, topic) => bits | 1 << topic.index),
        s.allDayReminderMinutes,
        s.journalMinutes,
        s.reviewMinutes,
        s.summaryMinutes,
        s.snoozeMinutes,
        s.appLock,
        s.lastBackup,
      ),
    ),
    (_, _) => sync.request(),
  );
  // Language, currency and clock format change the texts of pending reminders.
  ref.listen(formatsProvider, (_, _) => sync.request());
  return sync;
});
