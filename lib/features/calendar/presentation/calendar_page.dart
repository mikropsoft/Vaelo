import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/data_snapshot.dart';
import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/month_grid.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/pressable.dart';
import '../../../core/widgets/side_swipe.dart';
import '../../../core/widgets/states.dart';
import '../../settings/domain/app_settings.dart';
import '../domain/agenda.dart';
import '../domain/day_lanes.dart';
import 'agenda_tile.dart';
import 'event_editor.dart';
import 'time_grid.dart';

class CalendarPage extends ConsumerStatefulWidget {
  const CalendarPage({super.key, this.day, this.view});

  /// The day to open, for example from a reminder.
  final Day? day;

  /// Null for the one that was open last.
  final CalendarView? view;

  @override
  ConsumerState<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends ConsumerState<CalendarPage> {
  late Day _selected = widget.day ?? ref.read(todayProvider);
  late Day _month = _selected.startOfMonth;
  late CalendarView _view = widget.view ?? ref.read(settingsProvider).calendarView;

  Set<AgendaKind> get _kinds => ref.watch(settingsProvider.select((s) => s.calendarKinds));

  void _show(CalendarView view) {
    setState(() => _view = view);
    ref.read(updateSettingsProvider)((s) => s.having(Setting.calendarView, view));
  }

  void _toggle(AgendaKind kind) => ref.read(updateSettingsProvider)(
    (s) => s.having(Setting.calendarKinds, {
      for (final one in AgendaKind.values)
        if (s.calendarKinds.contains(one) != (one == kind)) one,
    }),
  );

  void _select(Day day) => setState(() {
    _selected = day;
    _month = day.startOfMonth;
  });

  String _kindLabel(AppLocalizations l10n, AgendaKind kind) => switch (kind) {
    AgendaKind.event => l10n.calendarEvents,
    AgendaKind.task => l10n.calendarFilterTasks,
    AgendaKind.goal => l10n.calendarFilterGoals,
    AgendaKind.habit => l10n.calendarFilterHabits,
    AgendaKind.renewal => l10n.calendarFilterMoney,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final today = ref.watch(todayProvider);
    final snapshot = ref.watch(snapshotProvider);

    return VPage(
      title: l10n.calendarTitle,
      wide: true,
      actions: [
        if (_selected != today || _month != today.startOfMonth)
          IconOrb(icon: VIcon.today, label: l10n.calendarToday, onTap: () => _select(today)),
        IconOrb(
          icon: VIcon.plus,
          label: l10n.calendarNewEvent,
          onTap: () => showEventEditor(context, day: _selected),
        ),
      ],
      slivers: [
        PageBox(
          top: 4,
          slim: true,
          child: SegmentedGlass(
            value: _view,
            onChanged: _show,
            segments: [
              Segment(CalendarView.month, l10n.calendarMonth),
              Segment(CalendarView.week, l10n.calendarWeek),
              Segment(CalendarView.day, l10n.calendarDay),
            ],
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(vertical: 7),
          sliver: SliverToBoxAdapter(
            child: Builder(
              builder: (context) => ChipRail(
                padding: pageGutter(context),
                children: [
                  for (final kind in AgendaKind.values)
                    VChip(
                      label: _kindLabel(l10n, kind),
                      selected: _kinds.contains(kind),
                      onTap: () => _toggle(kind),
                    ),
                ],
              ),
            ),
          ),
        ),
        if (snapshot.value case final data?)
          switch (_view) {
            CalendarView.month => _monthView(context, data, today),
            CalendarView.week => _weekView(context, data, today),
            CalendarView.day => _dayView(context, data, today),
          }
        else
          PageBox(
            child: AsyncBody(value: snapshot, builder: (_, _) => const SizedBox.shrink()),
          ),
      ],
    );
  }

  List<Color> _dots(BuildContext context, List<AgendaItem> agenda, Day day) {
    final colors = <Color>{
      for (final item in agenda)
        if (item is! HabitAgenda || item.progress.isDoneOn(day))
          agendaColor(context.colors, item),
    };
    return colors.take(3).toList();
  }

  Widget _monthView(BuildContext context, DataSnapshot data, Day today) {
    final l10n = context.l10n;
    final agendas = <Day, List<AgendaItem>>{};
    List<AgendaItem> agendaOf(Day day) => agendas[day] ??= agendaFor(data, day, kinds: _kinds);
    final agenda = agendaOf(_selected);
    final upcoming = upcomingEvents(data.events, ref.watch(nowProvider));
    return PageSplit(
      start: PageBox(
        child: GlassPanel(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 14, 12, 12),
          child: MonthPager(
            month: _month,
            onChanged: (m) => setState(() => _month = m),
            child: AnimatedSwitcher(
              duration: Motion.base,
              child: MonthGrid(
                key: ValueKey(_month),
                month: _month,
                semanticLabel: (day) => l10n.calendarItems(agendaOf(day).length),
                onTap: _select,
                cellBuilder: (context, day) => DayCell(
                  day: day,
                  selected: day == _selected,
                  today: day == today,
                  dots: _dots(context, agendaOf(day), day),
                ),
              ),
            ),
          ),
        ),
      ),
      end: [
        PageBox(child: SectionHeader(title: context.fmt.longDay(_selected))),
        if (agenda.isEmpty)
          PageBox(
            child: EmptyState(
              compact: true,
              icon: VIcon.calendar,
              title: l10n.calendarNothing,
              message: l10n.calendarNothingMessage,
              actionLabel: l10n.calendarNewEvent,
              onAction: () => showEventEditor(context, day: _selected),
            ),
          )
        else
          _AgendaSliver(day: _selected, agenda: agenda),
        if (_kinds.contains(AgendaKind.event)) ...[
          PageBox(child: SectionHeader(title: l10n.calendarUpcoming)),
          PageBox(
            child: upcoming.isEmpty
                ? Text(l10n.calendarNoUpcoming, style: context.text.bodySoft)
                : Column(
                    children: [
                      for (final date in upcoming.take(5))
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: EventTile(date: date, today: today),
                        ),
                    ],
                  ),
          ),
        ],
      ],
    );
  }

  /// The days of a week, with a way to those before and after.
  Widget _strip(
    BuildContext context, {
    required String title,
    required (String, String) labels,
    required int step,
    required DayRange week,
    required Map<Day, List<AgendaItem>> agendas,
    required Day today,
  }) => PageBox(
    child: GlassPanel(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 14, 12, 12),
      child: SideSwipe(
        onStep: (way) => _select(_selected.addDays(way * step)),
        child: Column(
          children: [
            Row(
              children: [
                IconOrb(
                  icon: VIcon.back,
                  label: labels.$1,
                  size: 42,
                  onTap: () => _select(_selected.addDays(-step)),
                ),
                Expanded(
                  child: Text(title, textAlign: TextAlign.center, style: context.text.heading),
                ),
                IconOrb(
                  icon: VIcon.forward,
                  label: labels.$2,
                  size: 42,
                  onTap: () => _select(_selected.addDays(step)),
                ),
              ],
            ),
            const SizedBox(height: 14),
            const WeekdayHeader(),
            const SizedBox(height: 4),
            Row(
              children: [
                for (final day in week.days)
                  Expanded(
                    child: Pressable(
                      onTap: () => _select(day),
                      scale: 0.9,
                      excludeChildSemantics: true,
                      semanticLabel: context.fmt.fullDate(day),
                      child: SizedBox(
                        height: touchSize,
                        child: Center(
                          child: DayCell(
                            day: day,
                            selected: day == _selected,
                            today: day == today,
                            dots: _dots(context, agendas[day]!, day),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    ),
  );

  Widget _dayView(BuildContext context, DataSnapshot data, Day today) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final week = fmt.week(_selected);
    final agendas = {for (final day in week.days) day: agendaFor(data, day, kinds: _kinds)};
    final agenda = agendas[_selected]!;
    final whole = <AgendaItem>[];
    final open = <AgendaItem>[];
    for (final item in agenda) {
      if (spanOn(item, _selected) != null) continue;
      // Tasks and habits can be done whenever there is time for them.
      (item is TaskAgenda || item is HabitAgenda ? open : whole).add(item);
    }
    return PageSplit(
      start: _strip(
        context,
        title: fmt.weekdayDate(_selected),
        labels: (l10n.calendarPreviousDay, l10n.calendarNextDay),
        step: 1,
        week: week,
        agendas: agendas,
        today: today,
      ),
      end: [
        if (whole.isNotEmpty) ...[
          PageBox(child: SectionHeader(title: l10n.timeAllDay)),
          _AgendaSliver(day: _selected, agenda: whole),
        ],
        PageBox(
          top: whole.isEmpty ? 14 : 6,
          child: TimeGrid(day: _selected, agenda: agenda),
        ),
      ],
      last: [
        if (open.isNotEmpty) ...[
          PageBox(child: SectionHeader(title: l10n.tasksNoTime)),
          _AgendaSliver(day: _selected, agenda: open),
        ],
      ],
    );
  }

  Widget _weekView(BuildContext context, DataSnapshot data, Day today) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final week = fmt.week(_selected);
    final agendas = {for (final day in week.days) day: agendaFor(data, day, kinds: _kinds)};
    return PageSplit(
      start: _strip(
        context,
        title: fmt.range(week),
        labels: (l10n.calendarPreviousWeek, l10n.calendarNextWeek),
        step: 7,
        week: week,
        agendas: agendas,
        today: today,
      ),
      end: [
        for (final day in week.days)
          ...() {
            final agenda = agendas[day]!;
            return [
              PageBox(
                child: SectionHeader(
                  title: fmt.relative(day, today),
                  trailing: LinkAction(
                    label: l10n.commonAdd,
                    onTap: () => showEventEditor(context, day: day),
                  ),
                ),
              ),
              if (agenda.isEmpty)
                PageBox(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(start: 2),
                    child: Text(l10n.calendarNothing, style: context.text.captionFaint),
                  ),
                )
              else
                _AgendaSliver(day: day, agenda: agenda),
            ];
          }(),
      ],
    );
  }
}

class _AgendaSliver extends StatelessWidget {
  const _AgendaSliver({required this.day, required this.agenda});

  final Day day;
  final List<AgendaItem> agenda;

  @override
  Widget build(BuildContext context) => SliverPadding(
    padding: EdgeInsets.symmetric(horizontal: pageGutter(context)),
    sliver: SliverList.builder(
      itemCount: agenda.length,
      itemBuilder: (context, i) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Entrance(
          key: ValueKey((day, i)),
          index: i,
          child: AgendaTile(item: agenda[i], day: day),
        ),
      ),
    ),
  );
}
