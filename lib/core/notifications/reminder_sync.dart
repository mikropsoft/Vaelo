import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/device_store.dart';
import '../domain/day.dart';
import '../providers/providers.dart';
import '../utils/trouble.dart';
import 'notification_id.dart';
import 'reminder_planner.dart';

/// Keeps the alarms registered with Android equal to what the data asks for.
class ReminderSync {
  ReminderSync(this._ref);

  /// Remembers on which day every reminder was last set anew.
  static const _renewedKey = 'remindersRenewed';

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

  static void _report(Object error, StackTrace stack) =>
      reportTrouble(error, stack, 'reminders');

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
      if (!NotificationId.isPlanned(id) || wanted.contains(id)) continue;
      // One that is on the screen, or was put off, stays while it is useful.
      final outside =
          NotificationId.isSnoozed(id) || !(reminder?.when.isAfter(planner.now) ?? true);
      if (reminder != null && outside && planner.isOpen(reminder, data)) {
        // Put off before that was hidden, it would still show its own words.
        final veiled = planner.veiled(reminder);
        if (reminder.when.isAfter(planner.now) && veiled.payload != reminder.payload) {
          await _schedule(veiled);
        }
        continue;
      }
      await gateway.cancel(id);
      known.remove(id);
    }

    final all = _renewAll || starting && await _device.read(_renewedKey) != today;
    _renewAll = false;
    final renewBefore = starting ? planner.now.add(_alwaysAhead) : planner.now;
    for (final reminder in planned) {
      final set = known[reminder.id]?.payload == reminder.payload;
      if (set && !all && reminder.when.isAfter(renewBefore)) continue;
      await _schedule(reminder);
    }
    if (all) await _device.write(_renewedKey, today);
    if (starting || all) {
      await _device.write(DeviceStore.use24Hour, '${planner.formats.use24Hour}');
    }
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

  DeviceStore get _device => _ref.read(deviceStoreProvider);
}

final reminderSyncProvider = Provider<ReminderSync>((ref) {
  final sync = ReminderSync(ref);
  ref.onDispose(sync.dispose);
  ref.listen(
    snapshotProvider.select(
      (data) => switch (data.value) {
        // What ReminderPlanner reads.
        final data? => (
          data.today,
          data.tasks,
          data.habitProgress,
          data.events,
          data.subscriptions,
          data.goals,
          data.journal,
          data.reviews,
          data.firstDay,
        ),
        null => null,
      },
    ),
    (_, parts) {
      if (parts != null) sync.request();
    },
    fireImmediately: true,
  );
  ref.listen(
    settingsProvider.select(
      (s) => (
        s.mutedTopics.fold(0, (bits, topic) => bits | 1 << topic.index),
        s.allDayReminderMinutes,
        s.journalMinutes,
        s.reviewMinutes,
        s.summaryMinutes,
        s.snoozeMinutes,
        s.hideTitles,
        s.hideButtons,
        s.lastBackup,
      ),
    ),
    (_, _) => sync.request(),
  );
  // Language, currency and clock format change the texts of pending reminders.
  ref.listen(formatsProvider, (_, _) => sync.request());
  return sync;
});
