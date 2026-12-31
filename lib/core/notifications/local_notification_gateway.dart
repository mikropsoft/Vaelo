import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_10y.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../../features/settings/domain/app_settings.dart';
import 'notification_gateway.dart';
import 'planned_reminder.dart';

class LocalNotificationGateway implements NotificationGateway {
  final _plugin = FlutterLocalNotificationsPlugin();
  String? _zone;

  static const _tint = Color(0xFFFF7A59);

  AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();

  @override
  Future<void> initialize({
    required void Function(String route) onOpen,
    required void Function(NotificationResponse response) onButton,
  }) async {
    await refreshTimeZone();
    void open(NotificationResponse? response) {
      final route = PlannedReminder.routeOf(response?.payload);
      if (route != null && route.isNotEmpty) onOpen(route);
    }

    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_notification'),
      ),
      onDidReceiveNotificationResponse: open,
      onDidReceiveBackgroundNotificationResponse: onButton,
    );
    final launch = await _plugin.getNotificationAppLaunchDetails();
    if (launch?.didNotificationLaunchApp ?? false) open(launch?.notificationResponse);
  }

  @override
  Future<bool> refreshTimeZone() async {
    if (_zone == null) tz_data.initializeTimeZones();
    final name = (await FlutterTimezone.getLocalTimezone()).identifier;
    if (name == _zone) return false;
    try {
      tz.setLocalLocation(tz.getLocation(name));
    } on tz.LocationNotFoundException {
      debugPrint('Unknown time zone $name, keeping ${tz.local.name}');
    }
    final changed = _zone != null;
    _zone = name;
    return changed;
  }

  @override
  Future<bool> isAllowed() async => await _android?.areNotificationsEnabled() ?? false;

  @override
  Future<bool> requestPermission() async =>
      await _android?.requestNotificationsPermission() ?? false;

  @override
  Future<void> openSystemSettings() async => _plugin.openAppNotificationSettings();

  @override
  Future<bool> canScheduleExact() async =>
      await _android?.canScheduleExactNotifications() ?? false;

  Future<bool>? _exact;

  /// The same answer for a whole batch of reminders, instead of asking Android
  /// again for each one.
  Future<bool> _mayBeExact() {
    if (_exact case final answer?) return answer;
    Timer(const Duration(seconds: 2), () => _exact = null);
    return _exact = canScheduleExact();
  }

  @override
  Future<void> requestExact() async => _android?.requestExactAlarmsPermission();

  @override
  Future<Map<int, PlannedReminder?>> pending() async => {
    for (final request in await _plugin.pendingNotificationRequests())
      request.id: PlannedReminder.read(request.id, request.payload),
  };

  NotificationDetails _details(
    ReminderTopic topic,
    String channelName, {
    Map<ReminderAction, String?> buttons = const {},
    String? wholeText,
  }) => NotificationDetails(
    android: AndroidNotificationDetails(
      'vaelo_${topic.name}',
      channelName,
      importance: topic == ReminderTopic.focus ? Importance.max : Importance.high,
      priority: Priority.high,
      color: _tint,
      category: switch (topic) {
        ReminderTopic.focus => AndroidNotificationCategory.alarm,
        ReminderTopic.events => AndroidNotificationCategory.event,
        _ => AndroidNotificationCategory.reminder,
      },
      visibility: NotificationVisibility.private,
      styleInformation: wholeText == null ? null : BigTextStyleInformation(wholeText),
      actions: [
        for (final MapEntry(key: action, value: label) in buttons.entries)
          if (label != null) AndroidNotificationAction(action.name, label),
      ],
    ),
  );

  @override
  Future<void> schedule(PlannedReminder reminder, {required String channelName}) async {
    await _plugin.zonedSchedule(
      id: reminder.id,
      title: reminder.title,
      body: reminder.body,
      payload: reminder.payload,
      // Converts the moment, so it stays right even in a zone the package lacks.
      scheduledDate: tz.TZDateTime.from(reminder.when, tz.local),
      notificationDetails: _details(
        reminder.topic,
        channelName,
        buttons: {
          ReminderAction.done: reminder.doneLabel,
          ReminderAction.snooze: reminder.snoozeLabel,
          ReminderAction.focusNext: reminder.nextLabel,
        },
        wholeText: reminder.topic == ReminderTopic.summary ? reminder.body : null,
      ),
      androidScheduleMode: await _mayBeExact()
          ? AndroidScheduleMode.exactAllowWhileIdle
          : AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  @override
  Future<void> show({
    required int id,
    required ReminderTopic topic,
    required String channelName,
    required String title,
    required String body,
    required String route,
  }) => _plugin.show(
    id: id,
    title: title,
    body: body,
    payload: route,
    notificationDetails: _details(topic, channelName),
  );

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
  }) => _plugin.show(
    id: id,
    title: title,
    body: body,
    payload: route,
    notificationDetails: NotificationDetails(
      android: AndroidNotificationDetails(
        'vaelo_focus_live',
        channelName,
        importance: Importance.low,
        priority: Priority.low,
        color: _tint,
        ongoing: (endsAt ?? since) != null,
        autoCancel: false,
        onlyAlertOnce: true,
        usesChronometer: (endsAt ?? since) != null,
        chronometerCountDown: endsAt != null,
        showWhen: (endsAt ?? since) != null,
        when: (endsAt ?? since)?.millisecondsSinceEpoch,
        timeoutAfter: endsAt
            ?.difference(DateTime.now())
            .inMilliseconds
            .clamp(1000, const Duration(hours: 12).inMilliseconds),
        category: AndroidNotificationCategory.stopwatch,
        visibility: NotificationVisibility.private,
        actions: [
          for (final MapEntry(key: action, value: label) in buttons.entries)
            // It is replaced or removed once the button has done its work.
            AndroidNotificationAction(action.name, label, cancelNotification: false),
        ],
      ),
    ),
  );

  @override
  Future<void> cancel(int id) => _plugin.cancel(id: id);
}
