import 'package:flutter/widgets.dart';

import '../core/icons/icon_view.dart';
import '../core/l10n/l10n.dart';
import '../core/theme/theme.dart';
import '../core/widgets/aurora_background.dart';
import '../core/widgets/entrance.dart';
import '../core/widgets/fit_text.dart';
import '../core/widgets/glass.dart';
import '../core/widgets/vaelo_mark.dart';

/// Shown for the instant the database needs to open.
class BootScreen extends StatelessWidget {
  const BootScreen({super.key});

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.l10n.commonLoading,
    child: const AuroraBackground(child: Center(child: VaeloMark(size: 84))),
  );
}

/// A message on its own, with what can be done about it.
class NoticeScreen extends StatelessWidget {
  const NoticeScreen({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    required this.actions,
  });

  final VIcon icon;
  final String title;
  final String? message;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) => AuroraBackground(
    child: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(Space.gutter),
          child: Entrance(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: GlassPanel(
                radius: Corner.sheet,
                padding: const EdgeInsetsDirectional.fromSTEB(24, 32, 24, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    VIconView(icon, size: 44, color: context.colors.accent),
                    const SizedBox(height: 18),
                    FitText(
                      title,
                      maxLines: null,
                      textAlign: TextAlign.center,
                      style: context.text.title,
                    ),
                    if (message case final text?) ...[
                      const SizedBox(height: 8),
                      Text(text, textAlign: TextAlign.center, style: context.text.bodySoft),
                    ],
                    const SizedBox(height: 24),
                    for (final (i, action) in actions.indexed) ...[
                      if (i > 0) const SizedBox(height: 10),
                      action,
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
