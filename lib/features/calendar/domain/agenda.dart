import '../../../core/domain/data_snapshot.dart';
import '../../../core/domain/day.dart';
import '../../finance/domain/finance.dart';
import '../../goals/domain/goal.dart';
import '../../habits/domain/habit_math.dart';
import '../../tasks/domain/task.dart';
import 'calendar_event.dart';

enum AgendaKind { event, task, goal, habit, renewal }

/// How much of the calendar is shown at once.
enum CalendarView { month, week, day }

/// One line of a day's agenda. [minutes] is null for things without a time.
sealed class AgendaItem {
  const AgendaItem(this.minutes);
  final int? minutes;
  AgendaKind get kind;
  String get title;
}

class EventAgenda extends AgendaItem {
  const EventAgenda(this.date, super.minutes);
  final EventDate date;
  CalendarEvent get event => date.event;
  @override
  AgendaKind get kind => AgendaKind.event;
  @override
  String get title => event.title;
}

class TaskAgenda extends AgendaItem {
  const TaskAgenda(this.item, super.minutes);
  final TaskItem item;
  @override
  AgendaKind get kind => AgendaKind.task;
  @override
  String get title => item.task.title;
}

/// The target date of a goal, or of one of its milestones.
class GoalAgenda extends AgendaItem {
  const GoalAgenda(this.item, {this.milestone}) : super(null);
  final GoalItem item;
  final Milestone? milestone;
  @override
  AgendaKind get kind => AgendaKind.goal;
  @override
  String get title => milestone?.title ?? item.goal.title;
}

class HabitAgenda extends AgendaItem {
  const HabitAgenda(this.progress) : super(null);
  final HabitProgress progress;
  @override
  AgendaKind get kind => AgendaKind.habit;
  @override
  String get title => progress.habit.name;
}

class RenewalAgenda extends AgendaItem {
  const RenewalAgenda(this.subscription) : super(null);
  final Subscription subscription;
  @override
  AgendaKind get kind => AgendaKind.renewal;
  @override
  String get title => subscription.name;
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
        if (sub.isRunning &&
            !sub.nextDue.isAfter(day) &&
            !sub.calendar.isOverOn(day) &&
            sub.calendar.firstOnOrAfter(day) == day)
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

/// What is left to do on [day]: tasks from the days before that are still open,
/// the oldest first, then events, tasks and habits of the day itself.
List<AgendaItem> stillToDo(DataSnapshot data, Day day, DateTime now) {
  final today = day == Day.of(now);
  final late = [
    for (final item in data.tasks)
      if (!item.task.isDone && (item.task.dueDay?.isBefore(day) ?? false))
        TaskAgenda(item, item.task.dueMinutes),
  ]..sort((a, b) => a.item.task.dueDay!.compareTo(b.item.task.dueDay!));
  return [
    ...late,
    for (final item in agendaFor(
      data,
      day,
      kinds: const {AgendaKind.event, AgendaKind.task, AgendaKind.habit},
    ))
      if (switch (item) {
        EventAgenda(:final date) => !today || !date.isOver(now),
        TaskAgenda(:final item) => !item.task.isDone,
        HabitAgenda(:final progress) => !progress.isDoneOn(day),
        _ => false,
      })
        item,
  ];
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
