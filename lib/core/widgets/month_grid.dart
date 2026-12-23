import 'package:flutter/widgets.dart';

import '../domain/day.dart';
import '../l10n/l10n.dart';
import '../theme/theme.dart';
import 'pressable.dart';

/// One month as seven columns, Monday first.
class MonthGrid extends StatelessWidget {
  const MonthGrid({
    super.key,
    required this.month,
    required this.cellBuilder,
    this.onTap,
    this.rowHeight = 46,
    this.semanticLabel,
  });

  final Day month;
  final Widget Function(BuildContext context, Day day) cellBuilder;
  final ValueChanged<Day>? onTap;
  final double rowHeight;

  /// Extra words for screen readers after the date.
  final String Function(Day day)? semanticLabel;

  static int rowsOf(Day month) {
    final first = month.startOfMonth;
    return ((first.weekday - 1 + Day.daysInMonth(first.year, first.month)) / 7).ceil();
  }

  @override
  Widget build(BuildContext context) {
    final first = month.startOfMonth;
    final start = first.startOfWeek();
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const WeekdayHeader(),
        const SizedBox(height: 4),
        for (var row = 0; row < rowsOf(month); row++)
          SizedBox(
            height: rowHeight,
            child: Row(
              children: [
                for (var column = 0; column < 7; column++)
                  Expanded(child: _cell(context, start.addDays(row * 7 + column), first)),
              ],
            ),
          ),
      ],
    );
  }

  Widget _cell(BuildContext context, Day day, Day first) {
    if (day.month != first.month) return const SizedBox.shrink();
    final cell = Center(child: cellBuilder(context, day));
    if (onTap == null) return cell;
    return Pressable(
      onTap: () => onTap!(day),
      semanticLabel: [
        context.fmt.fullDate(day),
        if (semanticLabel != null) semanticLabel!(day),
      ].join(context.fmt.comma),
      excludeChildSemantics: true,
      scale: 0.9,
      child: cell,
    );
  }
}

class WeekdayHeader extends StatelessWidget {
  const WeekdayHeader({super.key});

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Row(
      children: [
        for (var weekday = 1; weekday <= 7; weekday++)
          Expanded(
            child: Text(
              context.fmt.narrowWeekday(weekday),
              textAlign: TextAlign.center,
              style: context.text.micro,
            ),
          ),
      ],
    ),
  );
}

/// A day number that can be selected, marked as today, and carry dots.
class DayCell extends StatelessWidget {
  const DayCell({
    super.key,
    required this.day,
    this.selected = false,
    this.today = false,
    this.enabled = true,
    this.dots = const [],
  });

  final Day day;
  final bool selected;
  final bool today;
  final bool enabled;
  final List<Color> dots;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: Motion.quick,
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: selected ? colors.accentGradient : null,
            border: today && !selected ? Border.all(color: colors.accent, width: 1.4) : null,
          ),
          child: Center(
            child: Text(
              '${day.day}',
              textScaler: MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.2),
              style: context.text.label.copyWith(
                color: selected
                    ? colors.onAccent
                    : today
                    ? colors.accent
                    : enabled
                    ? colors.ink
                    : colors.inkFaint.withValues(alpha: 0.5),
                fontWeight: selected || today ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
        ),
        SizedBox(
          height: 8,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final color in dots.take(3))
                Container(
                  width: 5,
                  height: 5,
                  margin: const EdgeInsets.symmetric(horizontal: 1),
                  decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
