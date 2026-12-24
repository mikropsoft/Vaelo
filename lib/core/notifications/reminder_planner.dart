import '../../features/calendar/domain/calendar_event.dart';
import '../../features/finance/domain/finance.dart';
import '../../features/habits/domain/habit_math.dart';
import '../../features/settings/domain/app_settings.dart';
import '../../features/statistics/domain/data_snapshot.dart';
import '../../features/tasks/domain/task.dart';
import '../domain/day.dart';
import '../l10n/formats.dart';
import 'planned_reminder.dart';

export 'planned_reminder.dart';

/// Works out every upcoming reminder from the data. It has no side effects, so
/// it can be recomputed after any change, reboot or time zone move.
class ReminderPlanner {
  const ReminderPlanner({required this.now, required this.settings, required this.formats});

  final DateTime now;
  final AppSettings settings;
  final Formats formats;

  /// Android allows an app 500 pending alarms; this leaves headroom.
  static const limit = 300;

  /// What happens once is never pushed out by what repeats every day, and the
  /// other way round this much is left for what repeats.
  static const _onceLimit = 200;

  /// How far ahead repeating things are planned. The app may stay closed that
  /// long before they fall silent.
  static const horizonDays = 60;
  static const _backupEvery = 30;

  static const _taskBase = 100000000;
  static const _eventBase = 200000000;
  static const _subscriptionBase = 300000000;
  static const _habitBase = 400000000;
  static const _journalBase = 500000000;
  static const _reviewBase = 500000100;
  static const _backupId = 500000200;
  static const _snoozeBase = 1000000000;

  /// Whether [id] was given out here, and not by the focus timer or a budget.
  static bool owns(int id) => id >= _taskBase && id < 900000000 || isSnoozed(id);
  static bool isSnoozed(int id) => id >= _snoozeBase;

  static const snooze = Duration(hours: 1);

  /// [reminder] once more after a while.
  PlannedReminder snoozed(PlannedReminder reminder) => reminder.again(
    isSnoozed(reminder.id) ? reminder.id : _snoozeBase + reminder.id,
    now.add(snooze),
  );

  /// One number per day, unique within the horizon.
  static int _daily(int base, int id, Day day) => base + id * 64 + day.epoch % 64;

  List<PlannedReminder> plan(DataSnapshot data) {
    final once = _upcoming([
      ...data.tasks.map(_task).nonNulls,
      ...data.events.where((e) => !e.repeats).expand(_event),
      ...data.subscriptions.map(_subscription).nonNulls,
      ..._reviews(data),
      ?_backup(data),
    ]).take(_onceLimit).toList();
    final repeating = _upcoming([
      ...data.activeHabits.expand(_habit),
      ...data.events.where((e) => e.repeats).expand(_event),
      ..._journal(data),
    ]).take(limit - once.length);
    return _upcoming([...once, ...repeating]);
  }

  List<PlannedReminder> _upcoming(List<PlannedReminder> reminders) => [
    for (final reminder in reminders)
      if (reminder.when.isAfter(now) && _wanted(reminder.topic)) reminder,
  ]..sort((a, b) => a.when.compareTo(b.when));

  bool _wanted(ReminderTopic topic) => !settings.mutedTopics.contains(topic);

  /// Whether a reminder that was shown or snoozed still has a point.
  bool isOpen(PlannedReminder reminder, DataSnapshot data) {
    if (!_wanted(reminder.topic)) return false;
    final PlannedReminder(:sourceId, :day) = reminder;
    if (sourceId == null || day == null) return true;
    return switch (reminder.topic) {
      ReminderTopic.tasks => data.tasks.any(
        (t) => t.id == sourceId && !t.task.isDone && t.task.dueDay == day,
      ),
      ReminderTopic.habits => data.activeHabits.any(
        (h) => h.habit.id == sourceId && !h.isDoneOn(day) && !h.isPausedOn(day),
      ),
      ReminderTopic.events => data.events.any((e) => e.id == sourceId && e.startsOn(day)),
      ReminderTopic.subscriptions => data.subscriptions.any(
        (s) => s.id == sourceId && !s.paused,
      ),
      _ => true,
    };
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
      sourceId: task.id,
      day: task.dueDay,
      doneLabel: formats.l10n.notifyActionDone,
      snoozeLabel: formats.l10n.notifyActionSnooze,
    );
  }

  Iterable<PlannedReminder> _event(CalendarEvent event) sync* {
    if (event.reminderOffset == null) return;
    for (final date in _dates(event)) {
      final when = _moment(date.startDay, event.startMinutes, event.reminderOffset!);
      final time = _dueText(date.startDay, event.startMinutes, when);
      yield PlannedReminder(
        id: _daily(_eventBase, event.id, date.startDay),
        topic: ReminderTopic.events,
        when: when,
        title: event.title,
        body: event.location.isEmpty ? time : '$time · ${event.location}',
        route: '/calendar?day=${date.startDay.iso}',
        sourceId: event.id,
        day: date.startDay,
        snoozeLabel: formats.l10n.notifyActionSnooze,
      );
    }
  }

  /// The dates within the horizon, or the next one if it is further away, such
  /// as a birthday.
  Iterable<EventDate> _dates(CalendarEvent event) {
    final today = Day.of(now);
    if (!event.repeats) return event.within(DayRange.single(event.startDay));
    final soon = event.within(DayRange(today, today.addDays(horizonDays - 1))).toList();
    if (soon.length > 1) return soon;
    return event.within(DayRange(today, today.addDays(4 * 366))).take(2);
  }

  PlannedReminder? _subscription(Subscription sub) {
    if (sub.paused || sub.reminderDays == null) return null;
    final when = _moment(sub.nextDue.addDays(-sub.reminderDays!), null, 0);
    return PlannedReminder(
      id: _subscriptionBase + sub.id,
      topic: ReminderTopic.subscriptions,
      when: when,
      title: sub.isIncome
          ? formats.l10n.notifyIncomeTitle(sub.name)
          : formats.l10n.notifySubscriptionTitle(sub.name),
      body: formats.l10n.notifySubscriptionBody(
        formats.money(sub.amount),
        formats.relative(sub.nextDue, Day.of(when)),
      ),
      route: '/finance/subscriptions',
      sourceId: sub.id,
      day: sub.nextDue,
    );
  }

  Iterable<PlannedReminder> _habit(HabitProgress progress) sync* {
    final habit = progress.habit;
    if (habit.isArchived || habit.reminderMinutes == null) return;
    final today = Day.of(now);
    final streak = habit.schedule.isFlexible ? 0 : progress.currentStreak(today);
    for (var i = 0; i < horizonDays; i++) {
      final day = today.addDays(i);
      if (day.isBefore(habit.startDay) || progress.isDoneOn(day)) continue;
      if (!progress.isRelevantOn(day)) continue;
      yield PlannedReminder(
        id: _daily(_habitBase, habit.id, day),
        topic: ReminderTopic.habits,
        when: day.at(habit.reminderMinutes!),
        title: habit.name,
        body: i == 0 && streak > 1
            ? formats.l10n.notifyHabitStreak(streak)
            : formats.l10n.notifyHabitBody,
        route: '/habits/${habit.id}',
        sourceId: habit.id,
        day: day,
        doneLabel: habit.targetCount > 1 ? '+1' : formats.l10n.notifyActionDone,
        snoozeLabel: formats.l10n.notifyActionSnooze,
      );
    }
  }

  Iterable<PlannedReminder> _journal(DataSnapshot data) sync* {
    final minutes = settings.journalMinutes;
    if (minutes == null) return;
    final today = Day.of(now);
    final written = {for (final item in data.journal) item.entry.day};
    for (var i = 0; i < horizonDays; i++) {
      final day = today.addDays(i);
      if (written.contains(day)) continue;
      yield PlannedReminder(
        id: _daily(_journalBase, 0, day),
        topic: ReminderTopic.journal,
        when: day.at(minutes),
        title: formats.l10n.notifyJournalTitle,
        body: formats.l10n.notifyJournalBody,
        route: '/journal/${day.iso}',
      );
    }
  }

  /// On the last day of each week.
  Iterable<PlannedReminder> _reviews(DataSnapshot data) sync* {
    final minutes = settings.reviewMinutes;
    if (minutes == null) return;
    var week = formats.week(Day.of(now));
    for (var i = 0; i <= horizonDays ~/ 7; i++, week = formats.week(week.end.addDays(1))) {
      final written = data.reviews.any((r) => r.weekStart == week.weekKey && r.isWritten);
      if (written) continue;
      yield PlannedReminder(
        id: _daily(_reviewBase, 0, week.end),
        topic: ReminderTopic.review,
        when: week.end.at(minutes),
        title: formats.l10n.notifyReviewTitle,
        body: formats.l10n.notifyReviewBody,
        route: '/review?week=${week.start.iso}',
      );
    }
  }

  /// A while after the last backup, or after the first thing worth keeping.
  PlannedReminder? _backup(DataSnapshot data) {
    final since =
        settings.lastBackup ??
        [
          for (final event in data.xp) event.day,
        ].fold<Day?>(null, (first, day) => first == null || day.isBefore(first) ? day : first);
    if (since == null) return null;
    var day = since.addDays(_backupEvery);
    while (!day.at(settings.allDayReminderMinutes).isAfter(now)) {
      day = day.addDays(_backupEvery);
    }
    return PlannedReminder(
      id: _backupId,
      topic: ReminderTopic.backup,
      when: day.at(settings.allDayReminderMinutes),
      title: formats.l10n.notifyBackupTitle,
      body: switch (settings.lastBackup) {
        null => formats.l10n.notifyBackupNever,
        final last => formats.l10n.notifyBackupLast(formats.date(last)),
      },
      route: '/settings/data',
    );
  }
}
