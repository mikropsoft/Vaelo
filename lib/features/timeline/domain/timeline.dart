import '../../../core/domain/data_snapshot.dart';
import '../../../core/domain/day.dart';
import '../../../core/domain/recurrence.dart';
import '../../calendar/domain/calendar_event.dart';
import '../../finance/domain/finance.dart';
import '../../habits/domain/habit_math.dart';

enum TimelineKind { task, habit, goal, event, focus, journal, review, note, money, badge }

/// One moment on the Life Timeline.
class TimelineMoment {
  const TimelineMoment({
    required this.kind,
    required this.day,
    required this.at,
    required this.title,
    this.value,
    this.goalCompleted = false,
    this.refId,
    this.week,
  });

  final TimelineKind kind;
  final Day day;

  /// For ordering within the day, and shown when it is a real time.
  final DateTime at;

  /// The user's own words, or an achievement key for badges.
  final String title;

  /// Streak length, focused minutes or money, depending on [kind].
  final int? value;

  /// For goals: the whole goal rather than one milestone.
  final bool goalCompleted;
  final int? refId;

  /// The first day of the week a review is about.
  final Day? week;
}

/// Money movements the user did not star appear when they are at least this
/// many times the average of their kind.
const _notableFactor = 3;

List<TimelineMoment> buildTimeline(DataSnapshot data, DateTime now) {
  final titles = {for (final item in data.tasks) item.id: item.task.title};
  final habits = {for (final habit in data.habits) habit.id: habit.name};
  final moments = <TimelineMoment>[
    for (final item in data.tasks)
      if (item.task.completedAt case final at?)
        TimelineMoment(
          kind: TimelineKind.task,
          day: item.task.completedDay!,
          at: at,
          title: item.task.title,
          refId: item.id,
        ),
    for (final habit in data.habitProgress) ..._habitMoments(habit, data.today),
    for (final item in data.goals) ...[
      for (final milestone in item.milestones)
        if (milestone.completedAt case final at?)
          TimelineMoment(
            kind: TimelineKind.goal,
            day: milestone.completedDay!,
            at: at,
            title: milestone.title,
            refId: item.id,
          ),
      if (item.goal.completedAt case final at?)
        TimelineMoment(
          kind: TimelineKind.goal,
          day: item.goal.completedDay!,
          at: at,
          title: item.goal.title,
          goalCompleted: true,
          refId: item.id,
        ),
    ],
    for (final date in _events(data.events, data.today))
      if (date.startDay.at(date.event.startMinutes ?? 0) case final at when !at.isAfter(now))
        TimelineMoment(
          kind: TimelineKind.event,
          day: date.startDay,
          at: at,
          title: date.event.title,
          refId: date.event.id,
        ),
    for (final review in data.reviews)
      if (review.isWritten)
        TimelineMoment(
          kind: TimelineKind.review,
          day: Day.of(review.updatedAt),
          at: review.updatedAt,
          title: review.wins.isEmpty ? review.lessons : review.wins,
          week: review.weekStart,
        ),
    for (final session in data.sessions)
      TimelineMoment(
        kind: TimelineKind.focus,
        day: session.day,
        at: session.endedAt,
        title: titles[session.taskId] ?? habits[session.habitId] ?? '',
        value: session.elapsedSeconds ~/ 60,
        refId: session.id,
      ),
    for (final item in data.journal)
      TimelineMoment(
        kind: TimelineKind.journal,
        day: item.entry.day,
        at: item.entry.createdAt,
        title: [
          item.entry.highlight,
          item.entry.reflection,
        ].firstWhere((t) => t.isNotEmpty, orElse: () => ''),
      ),
    for (final item in data.notes)
      if (!item.isBlank && !item.note.isArchived)
        TimelineMoment(
          kind: TimelineKind.note,
          day: Day.of(item.note.createdAt),
          at: item.note.createdAt,
          title: item.label,
          refId: item.id,
        ),
    for (final entry in _notableEntries(data.entries))
      TimelineMoment(
        kind: TimelineKind.money,
        day: entry.day,
        at: entry.createdAt,
        title: entry.description,
        value: entry.signedAmount,
        refId: entry.id,
      ),
    for (final unlock in data.unlocks)
      TimelineMoment(
        kind: TimelineKind.badge,
        day: unlock.day,
        at: unlock.unlockedAt,
        title: unlock.key,
      ),
  ];
  moments.sort((a, b) {
    final byDay = b.day.compareTo(a.day);
    return byDay != 0 ? byDay : b.at.compareTo(a.at);
  });
  return moments;
}

/// What has happened on a date. Of the events that repeat only those of a year
/// are worth telling, the others are routine.
Iterable<EventDate> _events(List<CalendarEvent> events, Day today) => [
  for (final event in events)
    if ((event.recurrence?.unit ?? RecurrenceUnit.yearly) == RecurrenceUnit.yearly)
      if (!event.startDay.isAfter(today)) ...event.within(DayRange(event.startDay, today)),
];

Iterable<TimelineMoment> _habitMoments(HabitProgress habit, Day today) => [
  for (final milestone in habit.streakMilestones(today))
    TimelineMoment(
      kind: TimelineKind.habit,
      day: milestone.day,
      at: milestone.day.at(23 * 60 + 59),
      title: habit.habit.name,
      value: milestone.length,
      refId: habit.habit.id,
    ),
];

Iterable<LedgerEntry> _notableEntries(List<LedgerEntry> entries) {
  int average(EntryKind kind) {
    final amounts = entries.where((e) => e.kind == kind).map((e) => e.amount).toList();
    return amounts.length < 5 ? 0 : amounts.reduce((a, b) => a + b) ~/ amounts.length;
  }

  final averages = {for (final kind in EntryKind.values) kind: average(kind)};
  return entries.where((e) {
    if (e.starred) return true;
    final mean = averages[e.kind]!;
    return mean > 0 && e.amount >= mean * _notableFactor;
  });
}
