import '../../features/calendar/domain/calendar_event.dart';
import '../../features/finance/domain/finance.dart';
import '../../features/habits/domain/habit_math.dart';
import '../../features/settings/domain/app_settings.dart';
import '../../features/tasks/domain/task.dart';
import '../domain/day.dart';
import '../l10n/formats.dart';

/// A notification that should appear at a local wall-clock moment.
class PlannedReminder {
  const PlannedReminder({
    required this.id,
    required this.topic,
    required this.when,
    required this.title,
    required this.body,
    required this.route,
  });

  final int id;
  final ReminderTopic topic;
  final DateTime when;
  final String title;
  final String body;

  /// Where a tap leads.
  final String route;

  String get signature => '$id|${when.millisecondsSinceEpoch}|$title|$body';
}

/// Works out every upcoming reminder from the data. It has no side effects, so
/// it can be recomputed after any change, reboot or time zone move.
class ReminderPlanner {
  const ReminderPlanner({required this.now, required this.settings, required this.formats});

  final DateTime now;
  final AppSettings settings;
  final Formats formats;

  /// Android allows an app 500 pending alarms; this leaves headroom.
  static const limit = 300;
  static const habitHorizonDays = 14;

  static const _taskBase = 100000000;
  static const _eventBase = 200000000;
  static const _subscriptionBase = 300000000;
  static const _habitBase = 400000000;
  static const firstId = _taskBase;
  static const lastId = 899999999;

  List<PlannedReminder> plan({
    Iterable<TaskItem> tasks = const [],
    Iterable<HabitProgress> habits = const [],
    Iterable<CalendarEvent> events = const [],
    Iterable<Subscription> subscriptions = const [],
  }) {
    bool wanted(ReminderTopic topic) => !settings.mutedTopics.contains(topic);
    final all = <PlannedReminder>[
      if (wanted(ReminderTopic.tasks)) ...tasks.map(_task).nonNulls,
      if (wanted(ReminderTopic.events)) ...events.map(_event).nonNulls,
      if (wanted(ReminderTopic.subscriptions)) ...subscriptions.map(_subscription).nonNulls,
      if (wanted(ReminderTopic.habits)) ...habits.expand(_habit),
    ].where((r) => r.when.isAfter(now)).toList()..sort((a, b) => a.when.compareTo(b.when));
    return all.take(limit).toList();
  }

  DateTime _moment(Day day, int? minutes, int offset) {
    final base = day.at(minutes ?? settings.allDayReminderMinutes);
    return DateTime(base.year, base.month, base.day, base.hour, base.minute - offset);
  }

  String _dueText(Day day, int? minutes, DateTime when) {
    final relative = formats.relative(day, Day.of(when));
    return minutes == null ? relative : formats.l10n.dayAtTime(relative, formats.time(minutes));
  }

  PlannedReminder? _task(TaskItem item) {
    final task = item.task;
    if (task.isDone || task.dueDay == null || task.reminderOffset == null) return null;
    final when = _moment(task.dueDay!, task.dueMinutes, task.reminderOffset!);
    return PlannedReminder(
      id: _taskBase + task.id,
      topic: ReminderTopic.tasks,
      when: when,
      title: task.title,
      body: formats.l10n.notifyTaskBody(_dueText(task.dueDay!, task.dueMinutes, when)),
      route: '/tasks/${task.id}',
    );
  }

  PlannedReminder? _event(CalendarEvent event) {
    if (event.reminderOffset == null) return null;
    final when = _moment(event.startDay, event.startMinutes, event.reminderOffset!);
    final time = _dueText(event.startDay, event.startMinutes, when);
    return PlannedReminder(
      id: _eventBase + event.id,
      topic: ReminderTopic.events,
      when: when,
      title: event.title,
      body: event.location.isEmpty ? time : '$time · ${event.location}',
      route: '/calendar?day=${event.startDay.iso}',
    );
  }

  PlannedReminder? _subscription(Subscription sub) {
    if (sub.paused || sub.reminderDays == null) return null;
    final when = _moment(sub.nextDue.addDays(-sub.reminderDays!), null, 0);
    return PlannedReminder(
      id: _subscriptionBase + sub.id,
      topic: ReminderTopic.subscriptions,
      when: when,
      title: formats.l10n.notifySubscriptionTitle(sub.name),
      body: formats.l10n.notifySubscriptionBody(
        formats.money(sub.amount),
        formats.relative(sub.nextDue, Day.of(when)),
      ),
      route: '/finance/subscriptions',
    );
  }

  Iterable<PlannedReminder> _habit(HabitProgress progress) sync* {
    final habit = progress.habit;
    if (habit.isArchived || habit.reminderMinutes == null) return;
    final today = Day.of(now);
    final streak = habit.schedule.isFlexible ? 0 : progress.currentStreak(today);
    for (var i = 0; i < habitHorizonDays; i++) {
      final day = today.addDays(i);
      if (day.isBefore(habit.startDay) || progress.isDoneOn(day)) continue;
      if (!progress.isRelevantOn(day)) continue;
      yield PlannedReminder(
        id: _habitBase + habit.id * 16 + day.epoch % 16,
        topic: ReminderTopic.habits,
        when: day.at(habit.reminderMinutes!),
        title: habit.name,
        body: i == 0 && streak > 1
            ? formats.l10n.notifyHabitStreak(streak)
            : formats.l10n.notifyHabitBody,
        route: '/habits/${habit.id}',
      );
    }
  }
}
