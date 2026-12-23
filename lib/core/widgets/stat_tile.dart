import 'package:flutter/widgets.dart';

import '../icons/icon_view.dart';
import '../theme/theme.dart';
import 'fit_text.dart';
import 'glass.dart';

/// One figure with its caption.
class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.value,
    required this.label,
    this.icon,
    this.color,
    this.onTap,
  });

  final String value;
  final String label;
  final VIcon? icon;
  final Color? color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GlassPanel(
    radius: 22,
    padding: const EdgeInsetsDirectional.fromSTEB(15, 14, 12, 14),
    onTap: onTap,
    child: MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            VIconView(icon!, size: 19, color: color ?? context.colors.accent),
            const SizedBox(height: 9),
          ],
          FitText(value, style: context.text.figure.copyWith(fontSize: 21)),
          const SizedBox(height: 2),
          FitText(label, maxLines: 3, style: context.text.caption),
        ],
      ),
    ),
  );
}

/// Tiles of equal height side by side, in more than one row where a single
/// one would leave them too little room for their words.
class StatRow extends StatelessWidget {
  const StatRow({super.key, required this.children});

  final List<Widget> children;

  static const _gap = 10.0;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final least = MediaQuery.textScalerOf(context).scale(76);
      final perRow = children.length > 2 && box.maxWidth / children.length - _gap < least
          ? 2
          : children.length;
      return Column(
        spacing: _gap,
        children: [
          for (var at = 0; at < children.length; at += perRow)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: _gap,
                children: [
                  for (final child in children.skip(at).take(perRow)) Expanded(child: child),
                ],
              ),
            ),
        ],
      );
    },
  );
}
