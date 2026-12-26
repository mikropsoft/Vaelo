import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/typed_text.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/month_grid.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/states.dart';
import '../../../core/widgets/text_field.dart';
import '../domain/journal.dart';
import 'mood_face.dart';

class JournalPage extends ConsumerStatefulWidget {
  const JournalPage({super.key});

  @override
  ConsumerState<JournalPage> createState() => _JournalPageState();
}

class _JournalPageState extends ConsumerState<JournalPage> {
  final _search = TextEditingController();
  Day? _month;

  @override
  void initState() {
    super.initState();
    _search.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _open(Day day, Day today) {
    if (day.isAfter(today)) {
      Toasts.show(context, context.l10n.journalFuture, icon: VIcon.moon);
      return;
    }
    context.push('/journal/${day.iso}');
  }

  /// Days in a row with an entry, counting back from today or yesterday.
  static int _streak(Set<Day> days, Day today) {
    var day = days.contains(today) ? today : today.addDays(-1);
    var streak = 0;
    while (days.contains(day)) {
      streak++;
      day = day.addDays(-1);
    }
    return streak;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final today = ref.watch(todayProvider);
    final month = (_month ?? today).startOfMonth;
    final journal = ref.watch(journalProvider);
    final all = journal.value ?? const <JournalItem>[];
    final byDay = {for (final item in all) item.entry.day: item};
    final search = TextSearch(_search.text);
    final searching = !search.isEmpty;
    final visible = [
      for (final item in all)
        if (searching
            ? search.finds(item, () => item.texts)
            : DayRange.month(month).contains(item.entry.day))
          item,
    ];
    final streak = _streak(byDay.keys.toSet(), today);
    final todayItem = byDay[today];

    return VPage(
      title: l10n.journalTitle,
      actions: [
        IconOrb(icon: VIcon.pen, label: l10n.journalWrite, onTap: () => _open(today, today)),
      ],
      slivers: [
        PageBox(
          top: 4,
          child: Entrance(
            child: GlassPanel(
              strong: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.journalToday, style: context.text.title.copyWith(fontSize: 22)),
                  if (streak > 1)
                    Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Text(l10n.journalStreak(streak), style: context.text.caption),
                    ),
                  const SizedBox(height: 18),
                  MoodPicker(
                    value: todayItem?.entry.mood,
                    onChanged: (mood) =>
                        ref.read(journalRepositoryProvider).setMood(today, mood),
                  ),
                  const SizedBox(height: 18),
                  VButton(
                    label: todayItem == null ? l10n.journalWrite : l10n.journalContinue,
                    icon: VIcon.pen,
                    kind: ButtonKind.glass,
                    expand: true,
                    onTap: () => _open(today, today),
                  ),
                ],
              ),
            ),
          ),
        ),
        PageBox(
          top: 12,
          child: Row(
            children: [
              VIconView(VIcon.lock, size: 14, color: context.colors.inkFaint),
              const SizedBox(width: 7),
              Expanded(child: Text(l10n.journalPrivate, style: context.text.captionFaint)),
            ],
          ),
        ),
        PageBox(
          top: 14,
          child: Entrance(
            index: 1,
            child: GlassPanel(
              padding: const EdgeInsetsDirectional.fromSTEB(12, 14, 12, 14),
              child: Column(
                children: [
                  MonthSwitcher(
                    month: month,
                    last: today,
                    onChanged: (m) => setState(() => _month = m),
                  ),
                  const SizedBox(height: 14),
                  MonthGrid(
                    month: month,
                    semanticLabel: (day) => switch (byDay[day]?.entry.mood) {
                      final mood? => moodLabel(l10n, mood),
                      null => '',
                    },
                    onTap: (day) => _open(day, today),
                    cellBuilder: (context, day) => _DayMood(
                      day: day,
                      item: byDay[day],
                      isToday: day == today,
                      future: day.isAfter(today),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        PageBox(child: SectionHeader(title: l10n.journalEntries)),
        PageBox(
          child: VTextField(
            controller: _search,
            hint: l10n.journalSearch,
            icon: VIcon.search,
            textCapitalization: TextCapitalization.none,
          ),
        ),
        if (visible.isEmpty)
          PageBox(
            top: 14,
            child: AsyncBody(
              value: journal,
              onRetry: () => ref.invalidate(journalProvider),
              builder: (context, all) => all.isEmpty
                  ? EmptyState(
                      icon: VIcon.journal,
                      title: l10n.journalEmptyTitle,
                      message: l10n.journalEmptyMessage,
                    )
                  : searching
                  ? EmptyState(
                      compact: true,
                      icon: VIcon.search,
                      title: l10n.commonNoResults,
                      message: l10n.commonNoResultsMessage,
                    )
                  : Text(l10n.journalMonthEmpty, style: context.text.bodySoft),
            ),
          )
        else
          SliverPadding(
            padding: EdgeInsetsDirectional.fromSTEB(
              pageGutter(context),
              14,
              pageGutter(context),
              0,
            ),
            sliver: SliverList.builder(
              itemCount: visible.length,
              itemBuilder: (context, i) {
                final item = visible[i];
                final entry = item.entry;
                final words = [
                  entry.highlight,
                  entry.reflection,
                  for (final answer in item.answers) answer.answer,
                ].where((t) => t.isNotEmpty).firstOrNull;
                return Padding(
                  key: ValueKey(entry.id),
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Entrance(
                    index: i,
                    child: GlassPanel(
                      radius: 22,
                      padding: const EdgeInsets.all(15),
                      onTap: () => _open(entry.day, today),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (entry.mood case final mood?)
                            MoodFace(mood: mood, size: 38)
                          else
                            IconBadge(
                              icon: VIcon.journal,
                              color: context.colors.accent,
                              size: 38,
                            ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  fmt.relative(entry.day, today),
                                  style: context.text.labelSoft,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  words ?? l10n.journalNoWords,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: words == null
                                      ? context.text.captionFaint
                                      : context.text.body,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}

class _DayMood extends StatelessWidget {
  const _DayMood({
    required this.day,
    required this.item,
    required this.isToday,
    required this.future,
  });

  final Day day;
  final JournalItem? item;
  final bool isToday;
  final bool future;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    if (item?.entry.mood case final mood?) return MoodFace(mood: mood, size: 34);
    return Container(
      width: 34,
      height: 34,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: item == null ? null : colors.accent.withValues(alpha: 0.2),
        border: isToday ? Border.all(color: colors.accent, width: 1.4) : null,
      ),
      child: Text(
        '${day.day}',
        textScaler: MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.2),
        style: context.text.label.copyWith(
          color: future ? colors.inkFaint.withValues(alpha: 0.5) : colors.inkSoft,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
