import 'package:flutter/widgets.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/charts.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../domain/period_report.dart';
import '../domain/year_summary.dart';

extension PeriodLength on PeriodReport {
  /// Longer than any month, so that its charts go by month.
  bool get isYear => range.length > 31;
}

/// Values per day of the report's range, or per month of a year. Labels are
/// thinned for months.
List<ChartPoint> statsPoints(
  Formats fmt,
  PeriodReport report,
  double Function(PeriodReport part) value,
) {
  if (report.isYear) {
    return [
      for (final month in YearSummary(report).months)
        ChartPoint(
          fmt.narrowMonth(month.range.start),
          value(month),
          detail: fmt.monthYear(month.range.start),
        ),
    ];
  }
  final long = report.range.length > 7;
  return [
    for (final day in report.range.days)
      ChartPoint(
        long ? (day.day % 7 == 1 ? '${day.day}' : '') : fmt.shortWeekday(day),
        value(report.on(day)),
        detail: fmt.weekdayDate(day),
      ),
  ];
}

class StatsCard extends StatelessWidget {
  const StatsCard({super.key, required this.title, this.figure, required this.children});

  final String title;
  final String? figure;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => GlassPanel(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SplitRow(
          start: FitText(title, maxLines: null, style: context.text.heading),
          end: figure == null
              ? null
              : Text(figure!, style: context.text.figure.copyWith(fontSize: 20)),
        ),
        ...children,
      ],
    ),
  );
}
