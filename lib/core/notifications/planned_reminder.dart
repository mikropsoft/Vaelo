import 'dart:convert';

import '../../features/focus/domain/focus.dart' show FocusPhase, FocusStep;
import '../../features/settings/domain/app_settings.dart';
import '../domain/day.dart';

/// What the buttons on a notification and the widget do.
enum ReminderAction {
  done,
  snooze,

  /// The buttons on the running focus timer.
  focusPause,
  focusResume,
  focusFinish,

  /// Begins what follows the phase that has just ended.
  focusNext,

  /// Nobody taps this one. Android sends it when a phase is over.
  focusEnd,

  /// Nothing by itself. Reminders and widget are brought up to date.
  refresh,

  /// What is due once a day. Android sends this one as well.
  upkeep;

  /// Whether it is about one task, habit or event.
  bool get needsReminder => this == done || this == snooze;
}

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
    this.habitId,
    this.day,
    this.doneLabel,
    this.snoozeLabel,
    this.nextLabel,
    this.nextStep,
  });

  final int id;
  final ReminderTopic topic;
  final DateTime when;
  final String title;
  final String body;

  /// Where a tap leads.
  final String route;

  /// The task, habit or event this is about, and the day of it. For the focus
  /// timer it is the task that it runs for.
  final int? sourceId;

  /// The habit that the focus timer runs for.
  final int? habitId;
  final Day? day;

  /// Texts of the buttons, or null for none.
  final String? doneLabel;
  final String? snoozeLabel;
  final String? nextLabel;

  /// What the button called [nextLabel] begins, also when the app has long
  /// forgotten the phase that ended.
  final FocusStep? nextStep;

  /// Android keeps this next to the notification. It is enough to answer a
  /// button, and tells whether a reminder that is already set still fits.
  String get payload => jsonEncode({
    'topic': topic.name,
    'when': when.millisecondsSinceEpoch,
    'title': title,
    'body': body,
    'route': route,
    'source': ?sourceId,
    'habit': ?habitId,
    'day': ?day?.iso,
    'done': ?doneLabel,
    'snooze': ?snoozeLabel,
    'next': ?nextLabel,
    if (nextStep case (:final phase, :final round)?) ...{'phase': phase.name, 'round': round},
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
        habitId: json['habit'] as int?,
        day: Day.tryParse(json['day'] as String? ?? ''),
        doneLabel: json['done'] as String?,
        snoozeLabel: json['snooze'] as String?,
        nextLabel: json['next'] as String?,
        nextStep: switch ((FocusPhase.values.asNameMap()[json['phase']], json['round'])) {
          (final phase?, final int round) => (phase: phase, round: round),
          _ => null,
        },
      );
    } on Object {
      return null;
    }
  }

  static String? routeOf(String? payload) => read(0, payload)?.route ?? payload;

  /// The same reminder once more, under a number of its own.
  PlannedReminder again(int id, DateTime when) => _with(id: id, when: when);

  /// The same reminder in other words.
  PlannedReminder saying({required String title, required String body}) =>
      _with(title: title, body: body);

  /// The same reminder without anything to tap but itself.
  PlannedReminder withoutButtons() => PlannedReminder(
    id: id,
    topic: topic,
    when: when,
    title: title,
    body: body,
    route: route,
    sourceId: sourceId,
    habitId: habitId,
    day: day,
  );

  PlannedReminder _with({int? id, DateTime? when, String? title, String? body}) =>
      PlannedReminder(
        id: id ?? this.id,
        topic: topic,
        when: when ?? this.when,
        title: title ?? this.title,
        body: body ?? this.body,
        route: route,
        sourceId: sourceId,
        habitId: habitId,
        day: day,
        doneLabel: doneLabel,
        snoozeLabel: snoozeLabel,
        nextLabel: nextLabel,
        nextStep: nextStep,
      );
}
