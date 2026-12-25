import 'dart:async';
import 'dart:isolate';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart'
    show NotificationResponse;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;

import '../../features/focus/presentation/focus_controller.dart';
import '../../features/settings/domain/app_settings.dart';
import '../../features/statistics/domain/data_snapshot.dart';
import '../database/app_database.dart';
import '../database/open_database.dart';
import '../providers/providers.dart';
import '../system/home_widget.dart';
import 'planned_reminder.dart';
import 'reminder_sync.dart';

/// Carries out what the buttons on a reminder promise.
class ReminderActions {
  const ReminderActions(this._ref);

  final Ref _ref;

  /// [reminder] is only missing for actions that do not need one.
  Future<void> run(ReminderAction action, PlannedReminder? reminder) async {
    FocusController focus() => _ref.read(focusControllerProvider);
    switch (action) {
      case ReminderAction.done:
        await _done(reminder!);
      case ReminderAction.snooze:
        await _ref.read(reminderSyncProvider).snooze(reminder!);
      case ReminderAction.focusPause:
        await focus().pause();
      case ReminderAction.focusResume:
        await focus().resume();
      case ReminderAction.focusFinish:
        await focus().finish();
      case ReminderAction.focusNext:
        await focus().goOn();
      case ReminderAction.refresh:
        await _ref.read(homeWidgetProvider).run();
    }
  }

  Future<void> _done(PlannedReminder reminder) async {
    final PlannedReminder(sourceId: id, :day) = reminder;
    if (id == null || day == null) return;
    switch (reminder.topic) {
      case ReminderTopic.tasks:
        await _ref.read(taskRepositoryProvider).setDone(id, done: true);
      case ReminderTopic.habits:
        final data = _ref.read(snapshotProvider).value;
        final habit = data?.activeHabits.where((h) => h.habit.id == id).firstOrNull;
        if (habit == null || habit.isDoneOn(day)) return;
        await _ref.read(habitRepositoryProvider).setCount(id, day, habit.countOn(day) + 1);
      case _:
        break;
    }
  }
}

final reminderActionsProvider = Provider(ReminderActions.new);

const _portName = 'vaelo.reminder_actions';

/// Lets the running app answer the buttons itself, so that its screens change
/// at once and only one side works with the database.
class ReminderActionPort {
  ReminderActionPort(void Function(ReminderAction action, PlannedReminder? reminder) onAction) {
    _port.listen((message) {
      if (message case [
        final SendPort answer,
        final String action,
        final int id,
        final String? payload,
      ]) {
        answer.send(true);
        onAction(ReminderAction.values.byName(action), PlannedReminder.read(id, payload));
      }
    });
    IsolateNameServer.removePortNameMapping(_portName);
    IsolateNameServer.registerPortWithName(_port.sendPort, _portName);
  }

  final _port = ReceivePort();

  void close() {
    IsolateNameServer.removePortNameMapping(_portName);
    _port.close();
  }
}

/// Android calls this in an isolate of its own, whether the app is open or not.
@pragma('vm:entry-point')
void onReminderAction(NotificationResponse response) {
  final action = ReminderAction.values.asNameMap()[response.actionId];
  final reminder = PlannedReminder.read(response.id ?? 0, response.payload);
  if (action == null || action.needsReminder && reminder == null) return;
  _queue = _queue.then((_) => _answer(action, reminder)).catchError((
    Object error,
    StackTrace stack,
  ) {
    FlutterError.reportError(
      FlutterErrorDetails(exception: error, stack: stack, library: 'vaelo reminders'),
    );
  });
}

Future<void> _queue = Future.value();

Future<void> _answer(ReminderAction action, PlannedReminder? reminder) async {
  if (await _handOver(action, reminder)) return;
  DartPluginRegistrant.ensureInitialized();
  final db = AppDatabase(openVault());
  try {
    await answerAlone(action, reminder, db);
  } finally {
    await db.close();
  }
}

/// Returns false if no app is running that could take over.
Future<bool> _handOver(ReminderAction action, PlannedReminder? reminder) async {
  final app = IsolateNameServer.lookupPortByName(_portName);
  if (app == null) return false;
  final answer = ReceivePort();
  app.send([answer.sendPort, action.name, reminder?.id ?? 0, reminder?.payload]);
  final taken = await answer.first
      .then((_) => true)
      .timeout(const Duration(seconds: 3), onTimeout: () => false);
  answer.close();
  return taken;
}

/// Does what the app would do: the action itself, then the reminders and the
/// widget that follow from it.
Future<void> answerAlone(
  ReminderAction action,
  PlannedReminder? reminder,
  AppDatabase db, {
  List<Override> overrides = const [],
}) async {
  final clock = await (db.select(
    db.settingRows,
  )..where((r) => r.key.equals(ReminderSync.clockKey))).getSingleOrNull();

  Future<void> inside(Future<void> Function(ProviderContainer container) work) async {
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        databaseProvider.overrideWithValue(db),
        use24HourProvider.overrideWithValue(clock?.value == 'true'),
        ...overrides,
      ],
    );
    try {
      await container.read(notificationGatewayProvider).refreshTimeZone();
      await _load(container);
      await work(container);
    } finally {
      container.dispose();
    }
  }

  if (action != ReminderAction.refresh) {
    await inside((container) => container.read(reminderActionsProvider).run(action, reminder));
  }
  // The second one begins with what the first has changed.
  await inside((container) async {
    await container.read(reminderSyncProvider).run();
    await container.read(homeWidgetProvider).run();
  });
}

Future<DataSnapshot> _load(ProviderContainer container) async {
  await container.listen(settingsStreamProvider.future, (_, _) {}).read();
  final loaded = Completer<DataSnapshot>();
  container.listen(snapshotProvider, (_, next) {
    if (loaded.isCompleted) return;
    if (next.value case final data?) {
      loaded.complete(data);
    } else if (next.hasError) {
      loaded.completeError(next.error!, next.stackTrace);
    }
  }, fireImmediately: true);
  return loaded.future;
}
