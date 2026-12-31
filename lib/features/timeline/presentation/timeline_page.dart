import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/typed_text.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/pressable.dart';
import '../../../core/widgets/states.dart';
import '../../../core/widgets/text_field.dart';
import '../domain/timeline.dart';
import 'moment_labels.dart';

final timelineProvider = Provider.autoDispose<AsyncValue<List<TimelineMoment>>>((ref) {
  final now = ref.watch(clockProvider)();
  return ref.watch(snapshotProvider).whenData((data) => buildTimeline(data, now));
});

class TimelinePage extends ConsumerStatefulWidget {
  const TimelinePage({super.key});

  @override
  ConsumerState<TimelinePage> createState() => _TimelinePageState();
}

class _TimelinePageState extends ConsumerState<TimelinePage> {
  final _kinds = <TimelineKind>{};
  final _query = TextEditingController();
  Day? _month;

  @override
  void initState() {
    super.initState();
    _query.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final today = ref.watch(todayProvider);
    final timeline = ref.watch(timelineProvider);
    final month = _month;
    final search = TextSearch(_query.text);
    final visible = [
      for (final moment in timeline.value ?? const <TimelineMoment>[])
        if ((_kinds.isEmpty || _kinds.contains(moment.kind)) &&
            (month == null || DayRange.month(month).contains(moment.day)) &&
            search.finds(moment, () => [momentText(fmt, moment).title]))
          moment,
    ];
    final days = groupBy(visible, (m) => m.day).entries.toList();

    return VPage(
      title: l10n.timelineTitle,
      slivers: [
        PageBox(
          top: 4,
          bottom: 5,
          child: VTextField(
            controller: _query,
            hint: l10n.commonSearch,
            icon: VIcon.search,
            textCapitalization: TextCapitalization.none,
          ),
        ),
        PageBox(
          top: 2,
          child: month == null
              ? Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: VChip(
                    icon: VIcon.calendar,
                    label: l10n.timelineAllTime,
                    onTap: () => setState(() => _month = today.startOfMonth),
                  ),
                )
              : Column(
                  children: [
                    MonthSwitcher(
                      month: month,
                      last: today,
                      onChanged: (m) => setState(() => _month = m),
                    ),
                    const SizedBox(height: 8),
                    VChip(
                      label: l10n.timelineAllTime,
                      onTap: () => setState(() => _month = null),
                    ),
                  ],
                ),
        ),
        SliverPadding(
          padding: const EdgeInsets.only(top: 7, bottom: 3),
          sliver: SliverToBoxAdapter(
            child: ChipRail(
              padding: pageGutter(context),
              children: [
                for (final kind in TimelineKind.values)
                  () {
                    final style = kindStyle(l10n, kind);
                    return VChip(
                      label: style.label,
                      icon: style.icon,
                      color: context.colors.hue(style.hue),
                      selected: _kinds.contains(kind),
                      onTap: () => setState(
                        () => _kinds.contains(kind) ? _kinds.remove(kind) : _kinds.add(kind),
                      ),
                    );
                  }(),
              ],
            ),
          ),
        ),
        if (days.isEmpty)
          PageBox(
            top: 14,
            child: AsyncBody(
              value: timeline,
              builder: (context, all) => all.isEmpty
                  ? EmptyState(
                      icon: VIcon.timeline,
                      title: l10n.timelineEmptyTitle,
                      message: l10n.timelineEmptyMessage,
                    )
                  : EmptyState(
                      icon: VIcon.search,
                      title: l10n.commonNoResults,
                      message: l10n.commonNoResultsMessage,
                    ),
            ),
          )
        else
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: pageGutter(context)),
            sliver: SliverList.builder(
              itemCount: days.length,
              itemBuilder: (context, i) {
                final MapEntry(key: day, value: moments) = days[i];
                return Entrance(
                  key: ValueKey(day),
                  index: i,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 14, bottom: 4),
                        child: Text(fmt.relative(day, today), style: context.text.heading),
                      ),
                      for (final (j, moment) in moments.indexed)
                        _MomentLine(
                          moment: moment,
                          first: j == 0,
                          last: j == moments.length - 1 && i == days.length - 1,
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}

class _MomentLine extends StatelessWidget {
  const _MomentLine({required this.moment, required this.first, required this.last});

  final TimelineMoment moment;
  final bool first;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final colors = context.colors;
    final style = kindStyle(l10n, moment.kind);
    final (:what, :title) = momentText(fmt, moment);
    final timed =
        !const {TimelineKind.habit, TimelineKind.money}.contains(moment.kind) &&
        (moment.kind != TimelineKind.event || moment.at != moment.day.at(0));

    return Pressable(
      onTap: () => context.push(momentRoute(moment)),
      scale: 0.985,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: 40,
              child: Column(
                children: [
                  Container(width: 2, height: 8, color: first ? null : colors.hairline),
                  IconBadge(icon: style.icon, color: colors.hue(style.hue), size: 36),
                  Expanded(child: Container(width: 2, color: last ? null : colors.hairline)),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 14),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 36),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        [what, if (timed) fmt.timeOf(moment.at)].join('  ·  '),
                        style: context.text.caption,
                      ),
                      if (title.isNotEmpty)
                        FitText.words(title, maxLines: 2, style: context.text.bodyStrong),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
