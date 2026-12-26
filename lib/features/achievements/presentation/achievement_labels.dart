import '../../../core/domain/hue.dart';
import '../../../core/icons/v_icons.dart';
import '../../../core/l10n/l10n.dart';
import '../domain/achievement.dart';
import '../domain/experience.dart';

/// Name and requirement of a badge.
({String name, String info}) badgeText(
  AppLocalizations l10n,
  Achievement badge,
) => switch (badge) {
  Achievement.firstStep => (name: l10n.badgeFirstStep, info: l10n.badgeFirstStepInfo),
  Achievement.steadyHands => (name: l10n.badgeSteadyHands, info: l10n.badgeSteadyHandsInfo),
  Achievement.century => (name: l10n.badgeCentury, info: l10n.badgeCenturyInfo),
  Achievement.unstoppable => (name: l10n.badgeUnstoppable, info: l10n.badgeUnstoppableInfo),
  Achievement.eyeOnTheBall => (name: l10n.badgeEyeOnTheBall, info: l10n.badgeEyeOnTheBallInfo),
  Achievement.threeInARow => (name: l10n.badgeThreeInARow, info: l10n.badgeThreeInARowInfo),
  Achievement.weekOfWins => (name: l10n.badgeWeekOfWins, info: l10n.badgeWeekOfWinsInfo),
  Achievement.monthOfWins => (name: l10n.badgeMonthOfWins, info: l10n.badgeMonthOfWinsInfo),
  Achievement.seedPlanted => (name: l10n.badgeSeedPlanted, info: l10n.badgeSeedPlantedInfo),
  Achievement.weekStreak => (name: l10n.badgeWeekStreak, info: l10n.badgeWeekStreakInfo),
  Achievement.takingRoot => (name: l10n.badgeTakingRoot, info: l10n.badgeTakingRootInfo),
  Achievement.secondNature => (name: l10n.badgeSecondNature, info: l10n.badgeSecondNatureInfo),
  Achievement.hundredCheckIns => (
    name: l10n.badgeHundredCheckIns,
    info: l10n.badgeHundredCheckInsInfo,
  ),
  Achievement.deepBreath => (name: l10n.badgeDeepBreath, info: l10n.badgeDeepBreathInfo),
  Achievement.inTheZone => (name: l10n.badgeInTheZone, info: l10n.badgeInTheZoneInfo),
  Achievement.tenHours => (name: l10n.badgeTenHours, info: l10n.badgeTenHoursInfo),
  Achievement.fiftyHours => (name: l10n.badgeFiftyHours, info: l10n.badgeFiftyHoursInfo),
  Achievement.firstMilestone => (
    name: l10n.badgeFirstMilestone,
    info: l10n.badgeFirstMilestoneInfo,
  ),
  Achievement.summit => (name: l10n.badgeSummit, info: l10n.badgeSummitInfo),
  Achievement.mountainRange => (
    name: l10n.badgeMountainRange,
    info: l10n.badgeMountainRangeInfo,
  ),
  Achievement.dearDiary => (name: l10n.badgeDearDiary, info: l10n.badgeDearDiaryInfo),
  Achievement.honestWeek => (name: l10n.badgeHonestWeek, info: l10n.badgeHonestWeekInfo),
  Achievement.penInHand => (name: l10n.badgePenInHand, info: l10n.badgePenInHandInfo),
  Achievement.lookingBack => (name: l10n.badgeLookingBack, info: l10n.badgeLookingBackInfo),
  Achievement.fourSundays => (name: l10n.badgeFourSundays, info: l10n.badgeFourSundaysInfo),
  Achievement.levelFive => (name: l10n.badgeLevelFive, info: l10n.badgeLevelFiveInfo),
  Achievement.levelTen => (name: l10n.badgeLevelTen, info: l10n.badgeLevelTenInfo),
  Achievement.saveTheDate => (name: l10n.badgeSaveTheDate, info: l10n.badgeSaveTheDateInfo),
  Achievement.wellPlanned => (name: l10n.badgeWellPlanned, info: l10n.badgeWellPlannedInfo),
  Achievement.everyCoin => (name: l10n.badgeEveryCoin, info: l10n.badgeEveryCoinInfo),
  Achievement.clearView => (name: l10n.badgeClearView, info: l10n.badgeClearViewInfo),
  Achievement.inThePlus => (name: l10n.badgeInThePlus, info: l10n.badgeInThePlusInfo),
};

VIcon badgeIcon(Achievement badge) => switch (badge) {
  Achievement.firstStep => VIcon.check,
  Achievement.steadyHands => VIcon.tasks,
  Achievement.century => VIcon.trophy,
  Achievement.unstoppable => VIcon.pulse,
  Achievement.eyeOnTheBall => VIcon.flag,
  Achievement.threeInARow => VIcon.spark,
  Achievement.weekOfWins => VIcon.calendar,
  Achievement.monthOfWins => VIcon.sun,
  Achievement.seedPlanted => VIcon.sprout,
  Achievement.weekStreak => VIcon.repeat,
  Achievement.takingRoot => VIcon.leaf,
  Achievement.secondNature => VIcon.habits,
  Achievement.hundredCheckIns => VIcon.heart,
  Achievement.deepBreath => VIcon.focus,
  Achievement.inTheZone => VIcon.bulb,
  Achievement.tenHours => VIcon.clock,
  Achievement.fiftyHours => VIcon.moon,
  Achievement.firstMilestone => VIcon.flag,
  Achievement.summit => VIcon.goals,
  Achievement.mountainRange => VIcon.trophy,
  Achievement.dearDiary => VIcon.journal,
  Achievement.honestWeek => VIcon.quote,
  Achievement.penInHand => VIcon.pen,
  Achievement.lookingBack => VIcon.review,
  Achievement.fourSundays => VIcon.bookmark,
  Achievement.levelFive => VIcon.chart,
  Achievement.levelTen => VIcon.star,
  Achievement.saveTheDate => VIcon.pin,
  Achievement.wellPlanned => VIcon.calendar,
  Achievement.everyCoin => VIcon.coins,
  Achievement.clearView => VIcon.eye,
  Achievement.inThePlus => VIcon.wallet,
};

String groupLabel(AppLocalizations l10n, AchievementGroup group) => switch (group) {
  AchievementGroup.tasks => l10n.achGroupTasks,
  AchievementGroup.habits => l10n.achGroupHabits,
  AchievementGroup.focus => l10n.achGroupFocus,
  AchievementGroup.goals => l10n.achGroupGoals,
  AchievementGroup.reflection => l10n.achGroupReflection,
  AchievementGroup.consistency => l10n.achGroupConsistency,
  AchievementGroup.calendar => l10n.moduleCalendar,
  AchievementGroup.money => l10n.moduleFinance,
};

Hue groupHue(AchievementGroup group) => switch (group) {
  AchievementGroup.tasks => Hue.dawn,
  AchievementGroup.habits => Hue.tide,
  AchievementGroup.focus => Hue.iris,
  AchievementGroup.goals => Hue.gold,
  AchievementGroup.reflection => Hue.rose,
  AchievementGroup.consistency => Hue.sky,
  AchievementGroup.calendar => Hue.clay,
  AchievementGroup.money => Hue.leaf,
};

String auraLabel(AppLocalizations l10n, Aura aura) => switch (aura) {
  Aura.dawn => l10n.auraDawn,
  Aura.tide => l10n.auraTide,
  Aura.polar => l10n.auraPolar,
  Aura.rosewood => l10n.auraRosewood,
  Aura.meadow => l10n.auraMeadow,
  Aura.twilight => l10n.auraTwilight,
  Aura.solar => l10n.auraSolar,
};

({String label, VIcon icon, Hue hue}) xpSource(AppLocalizations l10n, XpSource source) =>
    switch (source) {
      XpSource.task => (label: l10n.achSourceTask, icon: VIcon.tasks, hue: Hue.dawn),
      XpSource.habit => (label: l10n.achSourceHabit, icon: VIcon.habits, hue: Hue.tide),
      XpSource.focus => (label: l10n.achSourceFocus, icon: VIcon.focus, hue: Hue.iris),
      XpSource.goal => (label: l10n.achSourceGoal, icon: VIcon.goals, hue: Hue.gold),
      XpSource.milestone => (label: l10n.achSourceMilestone, icon: VIcon.flag, hue: Hue.gold),
      XpSource.journal => (label: l10n.achSourceJournal, icon: VIcon.journal, hue: Hue.rose),
      XpSource.review => (label: l10n.achSourceReview, icon: VIcon.review, hue: Hue.sky),
      XpSource.achievement => (
        label: l10n.achSourceAchievement,
        icon: VIcon.trophy,
        hue: Hue.gold,
      ),
    };
