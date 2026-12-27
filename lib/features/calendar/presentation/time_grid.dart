import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/day.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/pressable.dart';
import '../domain/agenda.dart';
import '../domain/day_lanes.dart';
import 'agenda_tile.dart';
import 'event_editor.dart';

/// The hours of a day with everything that has a time. What overlaps stands
/// side by side. A tap on a free place plans something there.
class TimeGrid extends ConsumerWidget {
  const TimeGrid({super.key, required this.day, required this.agenda});

  final Day day;
  final List<AgendaItem> agenda;

  static const _hour = 64.0;

  /// The least a block gets, so that a finger finds it.
  static const _shortest = (touchSize + 1) * 60 ~/ _hour + 1;
  static const _top = 12.0;

  /// The part of a day that is always there.
  static const _morning = 8;
  static const _evening = 20;

  static DaySpan _drawn(DaySpan span) {
    final start = math.min(span.start, Day.minutes - _shortest);
    return (start: start, end: math.max(span.end, start + _shortest));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final now = ref.watch(nowProvider);
    final minute = Day.of(now) == day ? now.hour * 60 + now.minute : null;
    final timed = [
      for (final item in agenda)
        if (spanOn(item, day) case final span?) (item: item, span: _drawn(span)),
    ]..sort((a, b) => a.span.start.compareTo(b.span.start));
    final places = lanesFor([for (final entry in timed) entry.span]);

    var from = _morning;
    var to = _evening;
    for (final span in [
      for (final entry in timed) entry.span,
      if (minute != null) (start: minute, end: minute),
    ]) {
      from = math.min(from, span.start ~/ 60);
      to = math.max(to, (span.end / 60).ceil());
    }
    double heightOf(int minutes) => (minutes - from * 60) * _hour / 60;

    final scaler = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.4);
    final labels = scaler.scale(46).clamp(46.0, 66.0);
    return GlassPanel(
      padding: const EdgeInsetsDirectional.fromSTEB(8, 6, 12, 6),
      child: SizedBox(
        height: _top * 2 + heightOf(to * 60),
        child: LayoutBuilder(
          builder: (context, room) {
            final width = room.maxWidth - labels - 8;
            return Stack(
              children: [
                Positioned.fill(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    // The button at the top does the same for everyone.
                    excludeFromSemantics: true,
                    onTapUp: (tap) {
                      final minutes = (tap.localPosition.dy - _top) / _hour * 60 + from * 60;
                      showEventEditor(
                        context,
                        day: day,
                        minutes: (minutes ~/ 30 * 30).clamp(0, Day.minutes - 30),
                      );
                    },
                  ),
                ),
                for (var hour = from; hour <= to; hour++) ...[
                  PositionedDirectional(
                    top: _top + heightOf(hour * 60),
                    start: labels + 8,
                    end: 0,
                    child: IgnorePointer(child: Container(height: 1, color: colors.hairline)),
                  ),
                  PositionedDirectional(
                    top: _top + heightOf(hour * 60) - 10,
                    height: 20,
                    start: 0,
                    width: labels,
                    child: IgnorePointer(
                      child: Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: FitText(
                          context.fmt.time(hour * 60 % Day.minutes),
                          textScaler: scaler,
                          style: context.text.micro.copyWith(fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                  ),
                ],
                for (final (i, entry) in timed.indexed)
                  PositionedDirectional(
                    top: _top + heightOf(entry.span.start) + 1,
                    height: heightOf(entry.span.end) - heightOf(entry.span.start) - 1,
                    start: labels + 8 + width / places[i].lanes * places[i].lane,
                    width: width / places[i].lanes,
                    child: _Block(
                      item: entry.item,
                      day: day,
                      lanes: places[i].lanes,
                      height: heightOf(entry.span.end) - heightOf(entry.span.start) - 1,
                    ),
                  ),
                if (minute != null)
                  PositionedDirectional(
                    top: _top + heightOf(minute) - 4,
                    start: labels + 4,
                    end: 0,
                    child: IgnorePointer(
                      child: Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: colors.danger,
                              shape: BoxShape.circle,
                            ),
                          ),
                          Expanded(child: Container(height: 1.5, color: colors.danger)),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Block extends StatelessWidget {
  const _Block({
    required this.item,
    required this.day,
    required this.lanes,
    required this.height,
  });

  final AgendaItem item;
  final Day day;

  /// How many blocks share the width.
  final int lanes;
  final double height;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fmt = context.fmt;
    final color = agendaColor(colors, item);
    final (time, done) = switch (item) {
      EventAgenda(:final event) => (eventTime(fmt, event), false),
      TaskAgenda(:final item) => (fmt.time(item.task.dueMinutes!), item.task.isDone),
      _ => ('', false),
    };
    final title = context.text.label.copyWith(
      color: done ? colors.inkFaint : null,
      decoration: done ? TextDecoration.lineThrough : null,
    );
    final detail = context.text.micro.copyWith(color: colors.inkSoft);
    final room = height - 10;
    // Letters of some languages need higher lines than others.
    double lineOf(String text, TextStyle style, TextScaler scaler) {
      final painter = TextPainter(
        text: TextSpan(text: text, style: style),
        textDirection: Directionality.of(context),
        locale: Localizations.localeOf(context),
        textScaler: scaler,
        maxLines: 1,
      )..layout();
      final height = painter.height;
      painter.dispose();
      return height;
    }

    // Large words would leave nothing of a narrow or a short block.
    final scaler = MediaQuery.textScalerOf(context).clamp(
      maxScaleFactor: math.max(
        1,
        math.min(switch (lanes) {
          1 => 2,
          2 => 1.3,
          _ => 1,
        }, room / lineOf(item.title, title, TextScaler.noScaling) - 0.05),
      ),
    );
    final titleLine = lineOf(item.title, title, scaler);
    final timeLine = lineOf(time, detail, scaler);
    final showsTime = room >= titleLine + timeLine;
    final lines = (room - (showsTime ? timeLine : 0)) ~/ titleLine;
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 3),
      child: Pressable(
        scale: 0.98,
        radius: 12,
        semanticLabel: '${item.title}, $time',
        excludeChildSemantics: true,
        onTap: () => switch (item) {
          EventAgenda(:final date) => showEventEditor(context, date: date),
          TaskAgenda(:final item) => context.push('/tasks/${item.id}'),
          _ => null,
        },
        child: Container(
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            color: Color.alphaBlend(color.withValues(alpha: 0.24), colors.base),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ColoredBox(color: color, child: const SizedBox(width: 4)),
              Expanded(
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(8, 5, 6, 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        item.title,
                        maxLines: math.max(1, lines),
                        overflow: TextOverflow.ellipsis,
                        textScaler: scaler,
                        style: title,
                      ),
                      if (showsTime) FitText(time, textScaler: scaler, style: detail),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
