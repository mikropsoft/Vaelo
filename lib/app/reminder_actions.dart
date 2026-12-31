import 'dart:async';
import 'dart:isolate';
import 'dart:ui';

import 'package:flutter_local_notifications/flutter_local_notifications.dart'
    show NotificationResponse;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;

import '../core/database/app_database.dart';
import '../core/database/device_store.dart';
import '../core/database/open_database.dart';
import '../core/domain/data_snapshot.dart';
import '../core/notifications/planned_reminder.dart';
import '../core/notifications/reminder_sync.dart';
import '../core/providers/providers.dart';
import '../core/utils/trouble.dart';
import '../features/focus/presentation/focus_controller.dart';
import '../features/settings/domain/app_settings.dart';
import 'budget_watch.dart';
import 'error_watch.dart';
import 'home_widget.dart';
import 'upkeep.dart';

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
        await focus().goOn(
          promised: reminder?.nextStep,
          aim: (taskId: reminder?.sourceId, habitId: reminder?.habitId),
        );
      case ReminderAction.focusEnd:
        await focus().settle();
      case ReminderAction.refresh:
        if (await _ref.read(notificationGatewayProvider).refreshTimeZone()) {
          _ref.read(reminderSyncProvider).invalidate();
        }
        await _ref.read(homeWidgetProvider).run();
      case ReminderAction.upkeep:
        await _ref.read(upkeepProvider).run();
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
        final repository = _ref.read(habitRepositoryProvider);
        habit.targetOn(day) > 1
            ? await repository.addCount(id, day, 1)
            : await repository.setCount(id, day, 1);
      case _:
        break;
    }
  }
}

final reminderActionsProvider = Provider(ReminderActions.new);

const _portName = 'vaelo.reminder_actions';

/// What the running app answers, first at once and then when it is done.
const _taken = 'taken';
const _finished = 'finished';

/// Lets the running app answer the buttons itself, so that its screens change
/// at once and only one side works with the database.
class ReminderActionPort {
  ReminderActionPort(
    Future<void> Function(ReminderAction action, PlannedReminder? reminder) onAction,
  ) {
    _port.listen((message) async {
      if (message case [
        final SendPort answer,
        final String action,
        final int id,
        final String? payload,
      ]) {
        answer.send(_taken);
        await onAction(ReminderAction.values.byName(action), PlannedReminder.read(id, payload));
        answer.send(_finished);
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
  if (!_watched) {
    DartPluginRegistrant.ensureInitialized();
    watchForErrors();
    _watched = true;
  }
  _queue = _queue
      .then((_) => answerFromOutside(action, reminder))
      .catchError((Object error, StackTrace stack) => reportTrouble(error, stack, 'reminders'));
}

Future<void> _queue = Future.value();
bool _watched = false;

/// Passes [action] on to the app if it is running, and takes care of it alone
/// otherwise.
Future<void> answerFromOutside(ReminderAction action, PlannedReminder? reminder) async {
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
  final answers = StreamIterator(answer);
  Future<bool> next(Duration most) => answers.moveNext().timeout(most, onTimeout: () => false);
  final taken = await next(const Duration(seconds: 3));
  // Android lets the phone sleep again as soon as this one returns.
  if (taken && action == ReminderAction.upkeep) await next(const Duration(minutes: 5));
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
  final use24Hour = await DeviceStore(db).read(DeviceStore.use24Hour) == 'true';

  Future<void> inside(Future<void> Function(ProviderContainer container) work) async {
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        databaseProvider.overrideWithValue(db),
        use24HourProvider.overrideWithValue(use24Hour),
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
    if (action == ReminderAction.upkeep) {
      await container.read(budgetWatchProvider).check(container.read(snapshotProvider).value!);
    }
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
