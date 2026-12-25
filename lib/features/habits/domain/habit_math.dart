import '../../../core/domain/day.dart';
import 'habit.dart';

class HabitTally {
  const HabitTally(this.done, this.expected);
  final int done;
  final int expected;

  double? get rate => expected == 0 ? null : done / expected;

  HabitTally operator +(HabitTally other) =>
      HabitTally(done + other.done, expected + other.expected);
}

class StreakMilestone {
  const StreakMilestone(this.day, this.length);
  final Day day;
  final int length;
}

/// Every habit figure in the app comes from here.
class HabitProgress {
  HabitProgress(
    this.habit,
    Iterable<HabitLog> logs, {
    Iterable<HabitChange> changes = const [],
    Iterable<HabitPause> pauses = const [],
    this.firstWeekday = DateTime.monday,
  }) : counts = {
         for (final log in logs)
           if (log.habitId == habit.id) log.day: log.count,
       },
       changes = [
         for (final change in changes)
           if (change.habitId == habit.id) change,
       ]..sort((a, b) => a.untilDay.compareTo(b.untilDay)),
       pauses = [
         for (final pause in pauses)
           if (pause.habitId == habit.id) pause,
       ];

  /// One calculator per habit, in the habits' order.
  static List<HabitProgress> all(
    List<Habit> habits,
    List<HabitLog> logs, {
    List<HabitChange> changes = const [],
    List<HabitPause> pauses = const [],
    int firstWeekday = DateTime.monday,
  }) {
    final byHabit = <int, List<HabitLog>>{};
    for (final log in logs) {
      byHabit.putIfAbsent(log.habitId, () => []).add(log);
    }
    return [
      for (final habit in habits)
        HabitProgress(
          habit,
          byHabit[habit.id] ?? const [],
          changes: changes,
          pauses: pauses,
          firstWeekday: firstWeekday,
        ),
    ];
  }

  final Habit habit;
  final Map<Day, int> counts;

  /// Earlier rules, the oldest first.
  final List<HabitChange> changes;
  final List<HabitPause> pauses;
  final int firstWeekday;

  static const milestones = [7, 21, 30, 66, 100, 200, 365];

  /// Nobody wants to tap more often than this to reach a target.
  static const _mostTaps = 20;

  /// Whether the target of [day] is reached tap by tap. Larger numbers, such as
  /// pages or minutes, are entered instead.
  bool isTapped(Day day) => targetOn(day) <= _mostTaps;

  HabitSchedule scheduleOn(Day day) {
    for (final change in changes) {
      if (day.isBefore(change.untilDay)) return change.schedule;
    }
    return habit.schedule;
  }

  int targetOn(Day day) {
    for (final change in changes) {
      if (day.isBefore(change.untilDay)) return change.targetCount;
    }
    return habit.targetCount;
  }

  HabitPause? pauseOn(Day day) {
    for (final pause in pauses) {
      if (pause.contains(day)) return pause;
    }
    return null;
  }

  late final Day? _archivedOn = habit.archivedAt == null ? null : Day.of(habit.archivedAt!);

  /// Nothing is expected of a habit while it is paused or in the archive.
  bool isPausedOn(Day day) {
    final archivedOn = _archivedOn;
    return archivedOn != null && !day.isBefore(archivedOn) ||
        pauses.isNotEmpty && pauseOn(day) != null;
  }

  int countOn(Day day) => counts[day] ?? 0;
  bool isDoneOn(Day day) {
    final count = counts[day];
    return count != null && count >= targetOn(day);
  }

  late final Set<Day> doneDays = {
    for (final day in counts.keys)
      if (isDoneOn(day)) day,
  };

  /// Whether the schedule asks for this exact day. Flexible habits never do.
  bool isScheduledOn(Day day) {
    if (day.isBefore(habit.startDay) || isPausedOn(day)) return false;
    final schedule = scheduleOn(day);
    return switch (schedule.cadence) {
      HabitCadence.daily => true,
      HabitCadence.weekdays => schedule.weekdays.contains(day.weekday),
      HabitCadence.interval => day.difference(habit.startDay) % schedule.amount == 0,
      HabitCadence.perWeek => false,
    };
  }

  int doneInWeek(Day day) => _week(day).days.where(isDoneOn).length;

  /// Whether the habit should be offered on [day]: it is scheduled, already
  /// done, or a flexible habit whose weekly quota is still open.
  bool isRelevantOn(Day day) {
    if (isDoneOn(day)) return true;
    if (day.isBefore(habit.startDay) || isPausedOn(day)) return false;
    if (isScheduledOn(day)) return true;
    final schedule = scheduleOn(day);
    return schedule.isFlexible && doneInWeek(day) < schedule.amount;
  }

  /// Done and expected occurrences inside [range], never counting days after
  /// [today]. For flexible habits a miss only counts once the quota can no
  /// longer be met outside the range.
  HabitTally tally(DayRange range, Day today) {
    final start = Day.max(range.start, habit.startDay);
    final end = Day.min(range.end, today);
    if (end.isBefore(start)) return const HabitTally(0, 0);

    var done = 0;
    var expected = 0;
    var day = start;
    while (!day.isAfter(end)) {
      if (!scheduleOn(day).isFlexible) {
        if (isDoneOn(day)) {
          done++;
          expected++;
        } else if (isScheduledOn(day) && (day != today || range.length == 1)) {
          expected++;
        }
        day = day.addDays(1);
        continue;
      }
      // The part of this week that is in the range and still flexible.
      final week = _week(day);
      final quota = scheduleOn(day).amount;
      var inside = 0;
      var doneInside = 0;
      while (!day.isAfter(end) && week.contains(day) && scheduleOn(day).isFlexible) {
        if (isDoneOn(day)) doneInside++;
        if (!isPausedOn(day)) inside++;
        day = day.addDays(1);
      }
      final required = quota - (7 - inside);
      done += doneInside;
      expected += required > doneInside ? required : doneInside;
    }
    return HabitTally(done, expected);
  }

  /// Consecutive scheduled days (or weeks, for flexible habits) up to [today].
  /// An open occurrence today does not break the streak.
  int currentStreak(Day today) => _walk(today).current;

  int longestStreak(Day today) => _walk(today).longest;

  /// The days on which a notable streak length was reached for the first time
  /// within each run.
  List<StreakMilestone> streakMilestones(Day today) => _walk(today).milestones;

  DayRange _week(Day day) => DayRange.week(day, firstWeekday);

  Day? get _firstDay {
    Day? first;
    for (final day in counts.keys) {
      if (first == null || day.isBefore(first)) first = day;
    }
    return first;
  }

  final _walked = <Day, ({int current, int longest, List<StreakMilestone> milestones})>{};

  ({int current, int longest, List<StreakMilestone> milestones}) _walk(Day today) =>
      _walked[today] ??= habit.schedule.isFlexible ? _walkWeeks(today) : _walkDays(today);

  ({int current, int longest, List<StreakMilestone> milestones}) _walkDays(Day today) {
    final run = _Run();
    final first = _firstDay;
    if (first == null) return run.result;
    for (var day = first; !day.isAfter(today); day = day.addDays(1)) {
      if (isDoneOn(day)) {
        run.extend(day);
      } else if (isScheduledOn(day) && day != today) {
        run.end();
      }
      // From the time the habit was still counted in weeks.
      if (scheduleOn(day).isFlexible && day == _week(day).end && !_quotaKept(day)) run.end();
    }
    return run.result;
  }

  ({int current, int longest, List<StreakMilestone> milestones}) _walkWeeks(Day today) {
    final run = _Run();
    final first = _firstDay;
    if (first == null) return run.result;
    final thisWeek = today.startOfWeek(firstWeekday);
    for (
      var week = _week(first);
      !week.start.isAfter(thisWeek);
      week = _week(week.start.addDays(7))
    ) {
      final kept = _keptOn(week, today);
      if (kept != null) {
        run.extend(kept);
      } else if (week.start != thisWeek && !week.days.any(isPausedOn)) {
        run.end();
      }
    }
    return run.result;
  }

  bool _quotaKept(Day day) {
    final week = _week(day);
    return doneInWeek(day) >= scheduleOn(day).amount || week.days.any(isPausedOn);
  }

  /// The day on which [week] was fulfilled, or null.
  Day? _keptOn(DayRange week, Day today) {
    final done = week.days.where(isDoneOn).toList();
    final schedule = scheduleOn(week.end);
    if (schedule.isFlexible) {
      return done.length >= schedule.amount ? done[schedule.amount - 1] : null;
    }
    // From the time the habit was still counted in days.
    final missed = week.days.any((d) => d.isBefore(today) && isScheduledOn(d) && !isDoneOn(d));
    return done.isEmpty || missed ? null : done.last;
  }
}

class _Run {
  int _length = 0;
  int _longest = 0;
  final _reached = <StreakMilestone>[];

  void extend(Day day) {
    _length++;
    if (_length > _longest) _longest = _length;
    if (HabitProgress.milestones.contains(_length)) _reached.add(StreakMilestone(day, _length));
  }

  void end() => _length = 0;

  ({int current, int longest, List<StreakMilestone> milestones}) get result =>
      (current: _length, longest: _longest, milestones: _reached);
}
