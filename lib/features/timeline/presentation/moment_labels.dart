import '../../../core/domain/hue.dart';
import '../../../core/icons/v_icons.dart';
import '../../../core/l10n/l10n.dart';
import '../../achievements/domain/achievement.dart';
import '../../achievements/presentation/achievement_labels.dart';
import '../domain/timeline.dart';

({String label, VIcon icon, Hue hue}) kindStyle(AppLocalizations l10n, TimelineKind kind) =>
    switch (kind) {
      TimelineKind.task => (label: l10n.timelineTasks, icon: VIcon.tasks, hue: Hue.dawn),
      TimelineKind.habit => (label: l10n.timelineHabits, icon: VIcon.habits, hue: Hue.tide),
      TimelineKind.goal => (label: l10n.timelineGoals, icon: VIcon.goals, hue: Hue.gold),
      TimelineKind.event => (label: l10n.calendarEvents, icon: VIcon.calendar, hue: Hue.sky),
      TimelineKind.focus => (label: l10n.timelineFocus, icon: VIcon.focus, hue: Hue.iris),
      TimelineKind.journal => (label: l10n.timelineJournal, icon: VIcon.journal, hue: Hue.rose),
      TimelineKind.review => (label: l10n.moduleReview, icon: VIcon.review, hue: Hue.iris),
      TimelineKind.note => (label: l10n.timelineNotes, icon: VIcon.notes, hue: Hue.sky),
      TimelineKind.money => (label: l10n.timelineMoney, icon: VIcon.wallet, hue: Hue.leaf),
      TimelineKind.badge => (label: l10n.timelineBadges, icon: VIcon.trophy, hue: Hue.clay),
    };

/// What happened, and the words that belong to it.
({String what, String title}) momentText(Formats fmt, TimelineMoment moment) {
  final l10n = fmt.l10n;
  final value = moment.value ?? 0;
  final badge = moment.kind == TimelineKind.badge
      ? Achievement.values.where((a) => a.name == moment.title).firstOrNull
      : null;
  return (
    what: switch (moment.kind) {
      TimelineKind.task => l10n.timelineTaskDone,
      TimelineKind.habit => l10n.timelineHabitStreak(value),
      TimelineKind.goal => moment.goalCompleted ? l10n.timelineGoal : l10n.timelineMilestone,
      TimelineKind.event => l10n.timelineEvent,
      TimelineKind.review => l10n.timelineReview,
      TimelineKind.focus => l10n.timelineFocused(fmt.duration(value)),
      TimelineKind.journal => l10n.timelineJournalWritten,
      TimelineKind.note => l10n.timelineNoteWritten,
      TimelineKind.money when value >= 0 => l10n.timelineMoneyIn(fmt.money(value)),
      TimelineKind.money => l10n.timelineMoneyOut(fmt.money(-value)),
      TimelineKind.badge => l10n.timelineBadge,
    },
    title: badge != null
        ? badgeText(l10n, badge).name
        : moment.title.isEmpty && moment.kind == TimelineKind.note
        ? l10n.notesUntitled
        : moment.title,
  );
}

/// Where a tap on it leads.
String momentRoute(TimelineMoment moment) => switch (moment.kind) {
  TimelineKind.task => '/tasks/${moment.refId}',
  TimelineKind.habit => '/habits/${moment.refId}',
  TimelineKind.goal => '/goals/${moment.refId}',
  TimelineKind.note => '/notes/${moment.refId}',
  TimelineKind.journal => '/journal/${moment.day.iso}',
  TimelineKind.event => '/calendar?view=day&day=${moment.day.iso}',
  TimelineKind.review => '/review?week=${moment.week!.iso}',
  TimelineKind.focus => '/focus/history',
  TimelineKind.money => '/finance/history',
  TimelineKind.badge => '/achievements',
};
