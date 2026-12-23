import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/settings/domain/app_settings.dart';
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
};

/// Keeps the alarms registered with Android equal to what the data asks for.
class ReminderSync {
  ReminderSync(this._ref);

  final Ref _ref;
  final Map<int, String> _scheduled = {};
  Timer? _debounce;
  bool _knowsPending = false;
  bool _running = false;
  bool _again = false;

  void request() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), run);
  }

  void dispose() => _debounce?.cancel();

  /// Forgets what is registered, so the next run schedules everything anew.
  void invalidate() {
    _scheduled.clear();
    _knowsPending = false;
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
      FlutterError.reportError(
        FlutterErrorDetails(exception: error, stack: stack, library: 'vaelo reminders'),
      );
    } finally {
      _running = false;
    }
  }

  Future<void> _apply() async {
    final data = _ref.read(snapshotProvider).value;
    if (data == null) return;
    final gateway = _ref.read(notificationGatewayProvider);
    final formats = _ref.read(formatsProvider);
    final planned =
        ReminderPlanner(
          now: _ref.read(clockProvider)(),
          settings: _ref.read(settingsProvider),
          formats: formats,
        ).plan(
          tasks: data.tasks,
          habits: data.activeHabits,
          events: data.events,
          subscriptions: data.subscriptions,
        );
    final wanted = {for (final reminder in planned) reminder.id: reminder};

    final known = _knowsPending ? _scheduled.keys.toSet() : await gateway.pendingIds();
    _knowsPending = true;
    for (final id in known) {
      final ours = id >= ReminderPlanner.firstId && id <= ReminderPlanner.lastId;
      if (ours && !wanted.containsKey(id)) {
        await gateway.cancel(id);
        _scheduled.remove(id);
      }
    }
    for (final reminder in planned) {
      if (_scheduled[reminder.id] == reminder.signature) continue;
      await gateway.schedule(reminder, channelName: channelName(formats.l10n, reminder.topic));
      _scheduled[reminder.id] = reminder.signature;
    }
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
      ),
    ),
    (_, _) => sync.request(),
  );
  // Language, currency and clock format change the texts of pending reminders.
  ref.listen(formatsProvider, (_, _) => sync.request());
  return sync;
});
