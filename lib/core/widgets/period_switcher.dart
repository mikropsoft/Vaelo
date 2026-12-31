import 'package:flutter/widgets.dart';

import '../icons/icon_view.dart';
import '../theme/theme.dart';
import 'buttons.dart';

/// The name of a stretch of time between two arrows.
class PeriodSwitcher extends StatelessWidget {
  const PeriodSwitcher({
    super.key,
    required this.title,
    this.detail,
    required this.previousLabel,
    required this.nextLabel,
    required this.onStep,
    this.canAdvance = true,
  });

  final String title;
  final String? detail;
  final String previousLabel;
  final String nextLabel;

  /// Gets -1 for the one before and 1 for the one after.
  final ValueChanged<int> onStep;
  final bool canAdvance;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      IconOrb(icon: VIcon.back, label: previousLabel, size: 42, onTap: () => onStep(-1)),
      Expanded(
        child: Column(
          children: [
            Text(title, textAlign: TextAlign.center, style: context.text.heading),
            if (detail != null)
              Text(detail!, textAlign: TextAlign.center, style: context.text.caption),
          ],
        ),
      ),
      Opacity(
        opacity: canAdvance ? 1 : 0.35,
        child: IconOrb(
          icon: VIcon.forward,
          label: nextLabel,
          size: 42,
          onTap: canAdvance ? () => onStep(1) : null,
        ),
      ),
    ],
  );
}
