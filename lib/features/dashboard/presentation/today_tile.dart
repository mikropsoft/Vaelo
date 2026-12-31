import 'package:flutter/widgets.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';

/// The common frame of a dashboard tile.
class TodayTile extends StatelessWidget {
  const TodayTile({
    super.key,
    required this.title,
    this.trailing,
    required this.child,
    this.onTap,
  });

  final String title;
  final Widget? trailing;
  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GlassPanel(
    padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 18, 18),
    onTap: onTap,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SplitRow(
          minHeight: 26,
          start: Semantics(
            header: true,
            child: FitText(
              title,
              maxLines: null,
              style: context.text.heading.copyWith(fontSize: 17.5),
            ),
          ),
          end: trailing,
        ),
        const SizedBox(height: 10),
        child,
      ],
    ),
  );
}

/// A friendly invitation inside an empty tile.
class TileInvite extends StatelessWidget {
  const TileInvite({super.key, required this.text, required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(child: Text(text, style: context.text.bodySoft)),
      const SizedBox(width: 12),
      IconOrb(icon: VIcon.plus, label: context.l10n.commonAdd, size: 42, onTap: onTap),
    ],
  );
}

/// Lines a check box up with the text above it by letting its touch area
/// reach into the margin.
class TileOutdent extends StatelessWidget {
  const TileOutdent({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Transform.translate(
    offset: Offset(Directionality.of(context) == TextDirection.rtl ? 9 : -9, 0),
    child: child,
  );
}
