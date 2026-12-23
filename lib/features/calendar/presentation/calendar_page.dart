import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
import '../../../core/widgets/states.dart';
import '../../statistics/domain/data_snapshot.dart';
import '../domain/agenda.dart';
import 'agenda_tile.dart';
import 'event_editor.dart';

class CalendarPage extends ConsumerStatefulWidget {
  const CalendarPage({super.key, this.day});

  /// The day to open, for example from a reminder.
  final Day? day;

  @override
  ConsumerState<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends ConsumerState<CalendarPage> {
  late Day _selected = widget.day ?? ref.read(todayProvider);
  late Day _month = _selected.startOfMonth;
  bool _week = false;
  final _kinds = {...AgendaKind.values};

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
          child: SegmentedGlass(
            value: _week,
            onChanged: (v) => setState(() => _week = v),
            segments: [Segment(false, l10n.calendarMonth), Segment(true, l10n.calendarWeek)],
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          sliver: SliverToBoxAdapter(
            child: ChipRail(
              padding: pageGutter(context),
              children: [
                for (final kind in AgendaKind.values)
                  VChip(
                    label: _kindLabel(l10n, kind),
                    selected: _kinds.contains(kind),
                    onTap: () => setState(
                      () => _kinds.contains(kind) ? _kinds.remove(kind) : _kinds.add(kind),
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (snapshot.value case final data?)
          ...(_week ? _weekSlivers(context, data, today) : _monthSlivers(context, data, today))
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

  List<Widget> _monthSlivers(BuildContext context, DataSnapshot data, Day today) {
    final l10n = context.l10n;
    final agendas = <Day, List<AgendaItem>>{};
    List<AgendaItem> agendaOf(Day day) => agendas[day] ??= agendaFor(data, day, kinds: _kinds);
    final agenda = agendaOf(_selected);
    final upcoming = upcomingEvents(data.events, ref.watch(nowProvider));
    return [
      PageBox(
        child: GlassPanel(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 14, 12, 12),
          child: Column(
            children: [
              MonthSwitcher(month: _month, onChanged: (m) => setState(() => _month = m)),
              const SizedBox(height: 14),
              AnimatedSwitcher(
                duration: Motion.base,
                child: MonthGrid(
                  key: ValueKey(_month),
                  month: _month,
                  rowHeight: 48,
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
            ],
          ),
        ),
      ),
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
        _agendaSliver(context, _selected, agenda),
      if (_kinds.contains(AgendaKind.event)) ...[
        PageBox(child: SectionHeader(title: l10n.calendarUpcoming)),
        PageBox(
          child: upcoming.isEmpty
              ? Text(l10n.calendarNoUpcoming, style: context.text.bodySoft)
              : Column(
                  children: [
                    for (final event in upcoming.take(5))
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: EventTile(event: event, today: today),
                      ),
                  ],
                ),
        ),
      ],
    ];
  }

  Widget _agendaSliver(BuildContext context, Day day, List<AgendaItem> agenda) => SliverPadding(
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

  List<Widget> _weekSlivers(BuildContext context, DataSnapshot data, Day today) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final week = DayRange.week(_selected);
    final agendas = {for (final day in week.days) day: agendaFor(data, day, kinds: _kinds)};
    return [
      PageBox(
        child: GlassPanel(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 14, 12, 12),
          child: Column(
            children: [
              Row(
                children: [
                  IconOrb(
                    icon: VIcon.back,
                    label: l10n.calendarPreviousWeek,
                    size: 42,
                    onTap: () => _select(_selected.addDays(-7)),
                  ),
                  Expanded(
                    child: Text(
                      fmt.range(week),
                      textAlign: TextAlign.center,
                      style: context.text.heading,
                    ),
                  ),
                  IconOrb(
                    icon: VIcon.forward,
                    label: l10n.calendarNextWeek,
                    size: 42,
                    onTap: () => _select(_selected.addDays(7)),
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
                        semanticLabel: fmt.fullDate(day),
                        child: DayCell(
                          day: day,
                          selected: day == _selected,
                          today: day == today,
                          dots: _dots(context, agendas[day]!, day),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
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
              _agendaSliver(context, day, agenda),
          ];
        }(),
    ];
  }
}
