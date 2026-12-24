import '../../../core/domain/day.dart';
import '../../finance/domain/finance.dart';
import '../../goals/domain/goal.dart';
import '../../habits/domain/habit_math.dart';
import '../../statistics/domain/data_snapshot.dart';
import '../../tasks/domain/task.dart';
import 'calendar_event.dart';

enum AgendaKind { event, task, goal, habit, renewal }

/// One line of a day's agenda. [minutes] is null for things without a time.
sealed class AgendaItem {
  const AgendaItem(this.minutes);
  final int? minutes;
  AgendaKind get kind;
}

class EventAgenda extends AgendaItem {
  const EventAgenda(this.date, super.minutes);
  final EventDate date;
  CalendarEvent get event => date.event;
  @override
  AgendaKind get kind => AgendaKind.event;
}

class TaskAgenda extends AgendaItem {
  const TaskAgenda(this.item, super.minutes);
  final TaskItem item;
  @override
  AgendaKind get kind => AgendaKind.task;
}

/// The target date of a goal, or of one of its milestones.
class GoalAgenda extends AgendaItem {
  const GoalAgenda(this.item, {this.milestone}) : super(null);
  final GoalItem item;
  final Milestone? milestone;
  @override
  AgendaKind get kind => AgendaKind.goal;
}

class HabitAgenda extends AgendaItem {
  const HabitAgenda(this.progress) : super(null);
  final HabitProgress progress;
  @override
  AgendaKind get kind => AgendaKind.habit;
}

class RenewalAgenda extends AgendaItem {
  const RenewalAgenda(this.subscription) : super(null);
  final Subscription subscription;
  @override
  AgendaKind get kind => AgendaKind.renewal;
}

/// What a day holds across every module, all-day items first, then by time.
List<AgendaItem> agendaFor(
  DataSnapshot data,
  Day day, {
  Set<AgendaKind> kinds = const {...AgendaKind.values},
}) {
  final items = <AgendaItem>[
    if (kinds.contains(AgendaKind.event))
      for (final event in data.events)
        if (event.on(day) case final date?)
          EventAgenda(date, day == date.startDay ? event.startMinutes : null),
    if (kinds.contains(AgendaKind.goal))
      for (final goal in data.goals) ...[
        if (goal.goal.endDay == day) GoalAgenda(goal),
        for (final milestone in goal.milestones)
          if (milestone.dueDay == day) GoalAgenda(goal, milestone: milestone),
      ],
    if (kinds.contains(AgendaKind.task))
      for (final task in data.tasks)
        if (task.task.dueDay == day ||
            task.task.dueDay == null && task.task.completedDay == day)
          TaskAgenda(task, task.task.dueMinutes),
    if (kinds.contains(AgendaKind.renewal))
      for (final sub in data.subscriptions)
        if (!sub.paused &&
            !sub.nextDue.isAfter(day) &&
            RenewalCalendar(startDay: sub.startDay, cycle: sub.cycle).firstOnOrAfter(day) ==
                day)
          RenewalAgenda(sub),
    if (kinds.contains(AgendaKind.habit))
      for (final habit in data.activeHabits)
        if (day.isAfter(data.today) ? habit.isScheduledOn(day) : habit.isRelevantOn(day))
          HabitAgenda(habit),
  ];
  final order = {for (final (i, item) in items.indexed) item: i};
  items.sort((a, b) {
    final byTime = (a.minutes ?? -1).compareTo(b.minutes ?? -1);
    return byTime != 0 ? byTime : order[a]!.compareTo(order[b]!);
  });
  return items;
}

/// Events that are not over yet, soonest first. A repeating event appears once,
/// with its next occurrence.
List<EventDate> upcomingEvents(
  List<CalendarEvent> events,
  DateTime now, {
  int withinDays = 60,
}) {
  final today = Day.of(now);
  final limit = today.addDays(withinDays);
  return [
    for (final event in events)
      // From the earliest start of an occurrence that could still be going on.
      ?event
          .within(DayRange(today.addDays(event.startDay.difference(event.endDay)), limit))
          .where((date) => !date.isOver(now))
          .firstOrNull,
  ]..sort((a, b) {
    final byDay = a.startDay.compareTo(b.startDay);
    return byDay != 0
        ? byDay
        : (a.event.startMinutes ?? -1).compareTo(b.event.startMinutes ?? -1);
  });
}
