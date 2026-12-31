import 'package:flutter_local_notifications/flutter_local_notifications.dart'
    show NotificationResponse;
import 'package:vaelo/core/notifications/notification_gateway.dart';
import 'package:vaelo/core/notifications/reminder_planner.dart';
import 'package:vaelo/features/settings/domain/app_settings.dart';

/// Remembers what would have been handed to Android.
class FakeNotificationGateway implements NotificationGateway {
  FakeNotificationGateway({this.allowed = true});

  bool allowed;
  bool exact = true;
  bool zoneChanged = false;
  void Function(String route)? onOpen;
  final Map<int, PlannedReminder> scheduled = {};
  final Map<int, DateTime?> countdowns = {};
  final Map<int, Map<ReminderAction, String>> buttons = {};
  final Set<String> refused = {};
  int scheduleCalls = 0;
  final List<({int id, String title, String body, String route})> shown = [];

  @override
  Future<void> initialize({
    required void Function(String route) onOpen,
    required void Function(NotificationResponse response) onButton,
  }) async {
    this.onOpen = onOpen;
  }

  @override
  Future<bool> isAllowed() async => allowed;

  @override
  Future<bool> requestPermission() async => allowed;

  @override
  Future<void> openSystemSettings() async {}

  @override
  Future<bool> canScheduleExact() async => exact;

  @override
  Future<void> requestExact() async => exact = true;

  @override
  Future<bool> refreshTimeZone() async => zoneChanged;

  @override
  Future<Map<int, PlannedReminder?>> pending() async => {...scheduled};

  @override
  Future<void> schedule(PlannedReminder reminder, {required String channelName}) async {
    scheduleCalls++;
    if (refused.contains(reminder.title)) throw StateError('refused');
    scheduled[reminder.id] = reminder;
  }

  @override
  Future<void> show({
    required int id,
    required ReminderTopic topic,
    required String channelName,
    required String title,
    required String body,
    required String route,
  }) async {
    shown.add((id: id, title: title, body: body, route: route));
  }

  @override
  Future<void> showCountdown({
    required int id,
    required String channelName,
    required String title,
    required String body,
    DateTime? endsAt,
    DateTime? since,
    required String route,
    Map<ReminderAction, String> buttons = const {},
  }) async {
    countdowns[id] = endsAt ?? since;
    this.buttons[id] = buttons;
  }

  @override
  Future<void> cancel(int id) async {
    scheduled.remove(id);
    countdowns.remove(id);
  }
}
