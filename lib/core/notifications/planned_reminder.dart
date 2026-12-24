import 'dart:convert';

import '../../features/settings/domain/app_settings.dart';
import '../domain/day.dart';

/// What the buttons on a reminder do.
enum ReminderAction { done, snooze }

/// A notification that should appear at a local wall-clock moment.
class PlannedReminder {
  const PlannedReminder({
    required this.id,
    required this.topic,
    required this.when,
    required this.title,
    required this.body,
    required this.route,
    this.sourceId,
    this.day,
    this.doneLabel,
    this.snoozeLabel,
  });

  final int id;
  final ReminderTopic topic;
  final DateTime when;
  final String title;
  final String body;

  /// Where a tap leads.
  final String route;

  /// The task, habit or event this is about, and the day of it.
  final int? sourceId;
  final Day? day;

  /// Texts of the buttons, or null for none.
  final String? doneLabel;
  final String? snoozeLabel;

  /// Android keeps this next to the notification. It is enough to answer a
  /// button, and tells whether a reminder that is already set still fits.
  String get payload => jsonEncode({
    'topic': topic.name,
    'when': when.millisecondsSinceEpoch,
    'title': title,
    'body': body,
    'route': route,
    'source': ?sourceId,
    'day': ?day?.iso,
    'done': ?doneLabel,
    'snooze': ?snoozeLabel,
  });

  /// Null for anything [payload] did not write.
  static PlannedReminder? read(int id, String? payload) {
    if (payload == null || !payload.startsWith('{')) return null;
    try {
      final json = jsonDecode(payload) as Map<String, dynamic>;
      return PlannedReminder(
        id: id,
        topic: ReminderTopic.values.byName(json['topic'] as String),
        when: DateTime.fromMillisecondsSinceEpoch(json['when'] as int),
        title: json['title'] as String,
        body: json['body'] as String,
        route: json['route'] as String,
        sourceId: json['source'] as int?,
        day: Day.tryParse(json['day'] as String? ?? ''),
        doneLabel: json['done'] as String?,
        snoozeLabel: json['snooze'] as String?,
      );
    } on Object {
      return null;
    }
  }

  static String? routeOf(String? payload) => read(0, payload)?.route ?? payload;

  /// The same reminder once more, under a number of its own.
  PlannedReminder again(int id, DateTime when) => PlannedReminder(
    id: id,
    topic: topic,
    when: when,
    title: title,
    body: body,
    route: route,
    sourceId: sourceId,
    day: day,
    doneLabel: doneLabel,
    snoozeLabel: snoozeLabel,
  );
}
