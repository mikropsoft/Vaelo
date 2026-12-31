import 'package:flutter_local_notifications/flutter_local_notifications.dart'
    show NotificationResponse;

import '../../features/settings/domain/app_settings.dart';
import 'planned_reminder.dart';

/// The only door to Android notifications, so everything else can be tested
/// without a device.
abstract interface class NotificationGateway {
  /// [onOpen] receives the route of a tapped notification, including the one
  /// that launched the app. [onButton] is called in an isolate of its own, so
  /// it has to be a function outside of any class.
  Future<void> initialize({
    required void Function(String route) onOpen,
    required void Function(NotificationResponse response) onButton,
  });

  Future<bool> isAllowed();
  Future<bool> requestPermission();
  Future<void> openSystemSettings();

  /// Whether Android lets the app fire at the exact minute.
  Future<bool> canScheduleExact();
  Future<void> requestExact();

  /// Re-reads the device time zone. Returns true if it changed.
  Future<bool> refreshTimeZone();

  /// Every reminder that has not appeared yet, by its number. One that an
  /// older version of the app set is null.
  Future<Map<int, PlannedReminder?>> pending();
  Future<void> schedule(PlannedReminder reminder, {required String channelName});
  Future<void> show({
    required int id,
    required ReminderTopic topic,
    required String channelName,
    required String title,
    required String body,
    required String route,
  });

  /// A silent notification with a live clock and [buttons]. It counts down to
  /// [endsAt] or up from [since], and stands still without either.
  Future<void> showCountdown({
    required int id,
    required String channelName,
    required String title,
    required String body,
    DateTime? endsAt,
    DateTime? since,
    required String route,
    Map<ReminderAction, String> buttons = const {},
  });
  Future<void> cancel(int id);
}
