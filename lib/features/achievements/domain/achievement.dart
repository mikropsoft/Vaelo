enum AchievementGroup { tasks, habits, focus, goals, reflection, consistency, calendar, money }

/// The lifetime figures badges are judged by.
class ActivityMetrics {
  const ActivityMetrics({
    this.tasksCompleted = 0,
    this.taskDayStreak = 0,
    this.highPriorityCompleted = 0,
    this.bestHabitStreak = 0,
    this.habitCheckIns = 0,
    this.focusMinutes = 0,
    this.focusSessions = 0,
    this.bestFocusDayMinutes = 0,
    this.goalsCompleted = 0,
    this.milestonesCompleted = 0,
    this.journalEntries = 0,
    this.journalDayStreak = 0,
    this.notesWritten = 0,
    this.reviewsCompleted = 0,
    this.level = 1,
    this.eventsPlanned = 0,
    this.moneyDays = 0,
    this.monthsInPlus = 0,
  });

  final int tasksCompleted;

  /// Longest run of days with at least one completed task.
  final int taskDayStreak;
  final int highPriorityCompleted;
  final int bestHabitStreak;
  final int habitCheckIns;
  final int focusMinutes;
  final int focusSessions;
  final int bestFocusDayMinutes;
  final int goalsCompleted;
  final int milestonesCompleted;
  final int journalEntries;
  final int journalDayStreak;
  final int notesWritten;
  final int reviewsCompleted;
  final int level;
  final int eventsPlanned;

  /// Days on which money was written down by hand.
  final int moneyDays;

  /// Past months in which more came in than went out.
  final int monthsInPlus;
}

enum Achievement {
  firstStep(AchievementGroup.tasks, 1, 20),
  steadyHands(AchievementGroup.tasks, 25, 50),
  century(AchievementGroup.tasks, 100, 120),
  unstoppable(AchievementGroup.tasks, 500, 300),
  eyeOnTheBall(AchievementGroup.tasks, 20, 80),
  threeInARow(AchievementGroup.consistency, 3, 30),
  weekOfWins(AchievementGroup.consistency, 7, 70),
  monthOfWins(AchievementGroup.consistency, 30, 250),
  seedPlanted(AchievementGroup.habits, 1, 20),
  weekStreak(AchievementGroup.habits, 7, 60),
  takingRoot(AchievementGroup.habits, 21, 140),
  secondNature(AchievementGroup.habits, 66, 300),
  hundredCheckIns(AchievementGroup.habits, 100, 120),
  deepBreath(AchievementGroup.focus, 1, 20),
  inTheZone(AchievementGroup.focus, 120, 60),
  tenHours(AchievementGroup.focus, 600, 100),
  fiftyHours(AchievementGroup.focus, 3000, 300),
  firstMilestone(AchievementGroup.goals, 1, 30),
  summit(AchievementGroup.goals, 1, 100),
  mountainRange(AchievementGroup.goals, 5, 300),
  dearDiary(AchievementGroup.reflection, 1, 20),
  honestWeek(AchievementGroup.reflection, 7, 80),
  penInHand(AchievementGroup.reflection, 25, 70),
  lookingBack(AchievementGroup.reflection, 1, 40),
  fourSundays(AchievementGroup.reflection, 4, 120),
  levelFive(AchievementGroup.consistency, 5, 0),
  levelTen(AchievementGroup.consistency, 10, 0),
  saveTheDate(AchievementGroup.calendar, 1, 20),
  wellPlanned(AchievementGroup.calendar, 25, 80),
  everyCoin(AchievementGroup.money, 1, 20),
  clearView(AchievementGroup.money, 30, 100),
  inThePlus(AchievementGroup.money, 1, 80);

  const Achievement(this.group, this.target, this.xp);

  final AchievementGroup group;
  final int target;
  final int xp;

  int valueIn(ActivityMetrics m) => switch (this) {
    firstStep || steadyHands || century || unstoppable => m.tasksCompleted,
    eyeOnTheBall => m.highPriorityCompleted,
    threeInARow || weekOfWins || monthOfWins => m.taskDayStreak,
    seedPlanted || hundredCheckIns => m.habitCheckIns,
    weekStreak || takingRoot || secondNature => m.bestHabitStreak,
    deepBreath => m.focusSessions,
    inTheZone => m.bestFocusDayMinutes,
    tenHours || fiftyHours => m.focusMinutes,
    firstMilestone => m.milestonesCompleted,
    summit || mountainRange => m.goalsCompleted,
    dearDiary => m.journalEntries,
    honestWeek => m.journalDayStreak,
    penInHand => m.notesWritten,
    lookingBack || fourSundays => m.reviewsCompleted,
    levelFive || levelTen => m.level,
    saveTheDate || wellPlanned => m.eventsPlanned,
    everyCoin || clearView => m.moneyDays,
    inThePlus => m.monthsInPlus,
  };

  bool isReached(ActivityMetrics m) => valueIn(m) >= target;
  double progressIn(ActivityMetrics m) => (valueIn(m) / target).clamp(0, 1).toDouble();
}

/// Accent themes. Reaching a level unlocks the matching one.
enum Aura {
  dawn(1),
  tide(1),
  polar(3),
  rosewood(5),
  meadow(8),
  twilight(12),
  solar(16);

  const Aura(this.requiredLevel);
  final int requiredLevel;
}
