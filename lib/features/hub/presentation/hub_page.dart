import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/day.dart';
import '../../../core/domain/hue.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/stat_tile.dart';
import '../../achievements/domain/experience.dart';
import '../../calendar/domain/calendar_event.dart';
import '../../finance/presentation/finance_providers.dart';
import '../../focus/domain/focus.dart';
import '../../focus/presentation/focus_page.dart';
import '../../goals/domain/goal.dart';
import '../../journal/domain/journal.dart';
import '../../notes/domain/note.dart';
import '../../tasks/domain/task.dart';

final _levelProvider = Provider<int>(
  (ref) => LevelProgress(
    (ref.watch(xpProvider).value ?? const <XpEvent>[]).fold(0, (sum, e) => sum + e.amount),
  ).level,
);

/// The first day there is something of, without going through the timeline.
final _beginningProvider = Provider<Day?>((ref) {
  Iterable<Day> days() sync* {
    for (final item in ref.watch(tasksProvider).value ?? const <TaskItem>[]) {
      if (item.task.completedDay case final day?) yield day;
    }
    for (final item in ref.watch(notesProvider).value ?? const <NoteItem>[]) {
      yield Day.of(item.note.createdAt);
    }
    // The newest of these is the first one.
    if (ref.watch(sessionsProvider).value case [..., final session]) yield session.day;
    if (ref.watch(journalProvider).value case [..., final item]) yield item.entry.day;
  }

  Day? first;
  for (final day in days()) {
    if (first == null || day.isBefore(first)) first = day;
  }
  return first;
});

/// The way to every area that is not a tab, each with a live figure.
class HubPage extends ConsumerWidget {
  const HubPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final today = ref.watch(todayProvider);
    final events = ref.watch(eventsProvider).value ?? const <CalendarEvent>[];
    final goals = ref.watch(goalsProvider).value ?? const <GoalItem>[];
    final notes = ref.watch(notesProvider).value ?? const <NoteItem>[];
    final sessions = ref.watch(sessionsProvider).value ?? const <FocusSession>[];
    final journal = ref.watch(journalProvider).value ?? const <JournalItem>[];
    final spent = ref.watch(monthSummaryProvider(ref.watch(moneyMonthProvider))).expense;
    final running = ref.watch(activeFocusProvider).value != null;
    final level = ref.watch(_levelProvider);
    final beginning = ref.watch(_beginningProvider);

    final sections = [
      (
        l10n.hubPlan,
        [
          (
            VIcon.calendar,
            Hue.sky,
            l10n.moduleCalendar,
            l10n.hubEvents(events.where((e) => e.on(today) != null).length),
            '/calendar',
          ),
          (
            VIcon.goals,
            Hue.gold,
            l10n.moduleGoals,
            l10n.hubGoals(goals.where((g) => !g.goal.isCompleted).length),
            '/goals',
          ),
          (
            VIcon.notes,
            Hue.leaf,
            l10n.moduleNotes,
            l10n.hubNotes(notes.where((n) => !n.note.isArchived).length),
            '/notes',
          ),
          (
            VIcon.wallet,
            Hue.tide,
            l10n.moduleFinance,
            l10n.hubMoney(fmt.wholeMoney(spent)),
            '/finance',
          ),
        ],
      ),
      (
        l10n.hubReflect,
        [
          (
            VIcon.focus,
            Hue.iris,
            l10n.moduleFocus,
            running
                ? l10n.hubFocusRunning
                : l10n.hubFocus(fmt.duration(focusMinutesOn(sessions, today))),
            '/focus',
          ),
          (
            VIcon.journal,
            Hue.rose,
            l10n.moduleJournal,
            journal.any((j) => j.entry.day == today)
                ? l10n.hubJournalToday
                : l10n.hubJournalOpen,
            '/journal',
          ),
          (
            VIcon.review,
            Hue.sky,
            l10n.moduleReview,
            l10n.hubReview(fmt.shortDate(fmt.week(today).start)),
            '/review',
          ),
        ],
      ),
      (
        l10n.hubGrow,
        [
          (
            VIcon.trophy,
            Hue.gold,
            l10n.moduleAchievements,
            l10n.hubAchievements('$level'),
            '/achievements',
          ),
          (
            VIcon.timeline,
            Hue.dawn,
            l10n.moduleTimeline,
            beginning == null
                ? l10n.timelineEmptyTitle
                : l10n.hubTimelineSince(fmt.date(beginning)),
            '/timeline',
          ),
          (VIcon.chart, Hue.tide, l10n.moduleStatistics, l10n.hubStatistics, '/statistics'),
          (VIcon.settings, Hue.clay, l10n.moduleSettings, l10n.hubSettings, '/settings'),
        ],
      ),
    ];

    var index = 0;
    return VPage(
      title: l10n.hubTitle,
      isTab: true,
      wide: true,
      slivers: [
        PageCards(
          top: 4,
          gap: 22,
          children: [
            for (final (title, items) in sections)
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SectionHeader(title: title, top: 0),
                  for (final (row, pair) in items.slices(2).indexed)
                    Padding(
                      padding: EdgeInsets.only(top: row == 0 ? 0 : 10),
                      child: StatRow(
                        children: [
                          for (final (icon, hue, label, detail, route) in pair)
                            Entrance(
                              index: index++,
                              child: _SpaceTile(
                                icon: icon,
                                hue: hue,
                                label: label,
                                detail: detail,
                                wide: pair.length == 1,
                                onTap: () => context.push(route),
                              ),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
          ],
        ),
      ],
    );
  }
}

class _SpaceTile extends StatelessWidget {
  const _SpaceTile({
    required this.icon,
    required this.hue,
    required this.label,
    required this.detail,
    required this.wide,
    required this.onTap,
  });

  final VIcon icon;
  final Hue hue;
  final String label;
  final String detail;

  /// A lone tile fills its row and lies down.
  final bool wide;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final badge = IconBadge(icon: icon, color: context.colors.hue(hue));
    final words = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FitText(label, style: context.text.heading.copyWith(fontSize: 17)),
        const SizedBox(height: 2),
        FitText(detail, maxLines: 3, style: context.text.caption),
      ],
    );
    return GlassPanel(
      padding: const EdgeInsets.all(16),
      onTap: onTap,
      child: wide
          ? Row(
              children: [
                badge,
                const SizedBox(width: 14),
                Expanded(child: words),
                VIconView(VIcon.forward, size: 16, color: context.colors.inkFaint),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [badge, const SizedBox(height: 14), words],
            ),
    );
  }
}
