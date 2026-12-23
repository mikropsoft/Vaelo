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
  HabitProgress(this.habit, Iterable<HabitLog> logs)
    : counts = {
        for (final log in logs)
          if (log.habitId == habit.id) log.day: log.count,
      };

  final Habit habit;
  final Map<Day, int> counts;

  static const milestones = [7, 21, 30, 66, 100, 200, 365];

  int countOn(Day day) => counts[day] ?? 0;
  bool isDoneOn(Day day) => countOn(day) >= habit.targetCount;

  Set<Day> get doneDays => {
    for (final entry in counts.entries)
      if (entry.value >= habit.targetCount) entry.key,
  };

  /// Whether the schedule asks for this exact day. Flexible habits never do.
  bool isScheduledOn(Day day) {
    if (day.isBefore(habit.startDay)) return false;
    return switch (habit.schedule.cadence) {
      HabitCadence.daily => true,
      HabitCadence.weekdays => habit.schedule.weekdays.contains(day.weekday),
      HabitCadence.interval => day.difference(habit.startDay) % habit.schedule.amount == 0,
      HabitCadence.perWeek => false,
    };
  }

  int doneInWeek(Day day) => DayRange.week(day).days.where(isDoneOn).length;

  /// Whether the habit should be offered on [day]: it is scheduled, already
  /// done, or a flexible habit whose weekly quota is still open.
  bool isRelevantOn(Day day) {
    if (day.isBefore(habit.startDay)) return isDoneOn(day);
    if (isDoneOn(day) || isScheduledOn(day)) return true;
    return habit.schedule.isFlexible && doneInWeek(day) < habit.schedule.amount;
  }

  /// Done and expected occurrences inside [range], never counting days after
  /// [today]. For flexible habits a miss only counts once the quota can no
  /// longer be met outside the range.
  HabitTally tally(DayRange range, Day today) {
    final start = Day.max(range.start, habit.startDay);
    final end = Day.min(range.end, today);
    if (end.isBefore(start)) return const HabitTally(0, 0);

    if (!habit.schedule.isFlexible) {
      var done = 0;
      var expected = 0;
      for (final day in DayRange(start, end).days) {
        final scheduled = isScheduledOn(day);
        if (isDoneOn(day)) {
          done++;
          expected++;
        } else if (scheduled && day != today) {
          expected++;
        } else if (scheduled && range.length == 1) {
          expected++;
        }
      }
      return HabitTally(done, expected);
    }

    var total = const HabitTally(0, 0);
    var week = start.startOfWeek();
    while (!week.isAfter(end)) {
      final weekDays = DayRange.week(week).days.toList();
      final inside = weekDays.where((d) => !d.isBefore(start) && !d.isAfter(end)).toList();
      final outside = 7 - inside.length;
      final doneInside = inside.where(isDoneOn).length;
      final required = habit.schedule.amount - outside;
      final expected = [required, doneInside, 0].reduce((a, b) => a > b ? a : b);
      total += HabitTally(doneInside, expected);
      week = week.addDays(7);
    }
    return total;
  }

  /// Consecutive scheduled days (or weeks, for flexible habits) up to [today].
  /// An open occurrence today does not break the streak.
  int currentStreak(Day today) {
    final floor = _firstDay;
    if (floor == null) return 0;
    if (habit.schedule.isFlexible) {
      var week = today.startOfWeek();
      var streak = 0;
      if (doneInWeek(week) >= habit.schedule.amount) streak++;
      week = week.addDays(-7);
      final first = floor.startOfWeek();
      while (!week.isBefore(first) && doneInWeek(week) >= habit.schedule.amount) {
        streak++;
        week = week.addDays(-7);
      }
      return streak;
    }

    var streak = isDoneOn(today) ? 1 : 0;
    var day = today.addDays(-1);
    while (!day.isBefore(floor)) {
      if (isDoneOn(day)) {
        streak++;
      } else if (isScheduledOn(day)) {
        break;
      }
      day = day.addDays(-1);
    }
    return streak;
  }

  int longestStreak(Day today) => _walkStreaks(today).longest;

  /// The days on which a notable streak length was reached for the first time
  /// within each run.
  List<StreakMilestone> streakMilestones(Day today) => _walkStreaks(today).milestones;

  Day? get _firstDay {
    Day? first;
    for (final day in counts.keys) {
      if (first == null || day.isBefore(first)) first = day;
    }
    return first;
  }

  ({int longest, List<StreakMilestone> milestones}) _walkStreaks(Day today) {
    final first = _firstDay;
    if (first == null) return (longest: 0, milestones: const []);
    var run = 0;
    var longest = 0;
    final reached = <StreakMilestone>[];

    void extend(Day day) {
      run++;
      if (run > longest) longest = run;
      if (milestones.contains(run)) reached.add(StreakMilestone(day, run));
    }

    if (habit.schedule.isFlexible) {
      var week = first.startOfWeek();
      final lastWeek = today.startOfWeek();
      while (!week.isAfter(lastWeek)) {
        final done = DayRange.week(week).days.where(isDoneOn).toList();
        if (done.length >= habit.schedule.amount) {
          extend(done[habit.schedule.amount - 1]);
        } else if (week != lastWeek) {
          run = 0;
        }
        week = week.addDays(7);
      }
    } else {
      for (var day = first; !day.isAfter(today); day = day.addDays(1)) {
        if (isDoneOn(day)) {
          extend(day);
        } else if (isScheduledOn(day) && day != today) {
          run = 0;
        }
      }
    }
    return (longest: longest, milestones: reached);
  }
}
