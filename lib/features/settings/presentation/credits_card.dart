import 'package:flutter/widgets.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/pressable.dart';

/// Who made Vaelo.
class CreditsCard extends StatelessWidget {
  const CreditsCard({super.key});

  static const developer = 'Holi';
  static final profile = Uri.https('github.com', '/mikropsoft');

  Future<void> _open(BuildContext context) async {
    final opened = await launchUrl(
      profile,
      mode: LaunchMode.externalApplication,
    ).catchError((Object _) => false);
    if (!opened && context.mounted) {
      Toasts.show(context, context.l10n.creditsFailed, icon: VIcon.alert);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    return GlassPanel(
      strong: true,
      tint: colors.aura.end,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.creditsTitle, style: context.text.labelSoft),
          const SizedBox(height: 14),
          Row(
            children: [
              Container(
                width: 58,
                height: 58,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: colors.accentGradient,
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    developer[0],
                    style: context.text.title.copyWith(color: colors.onAccent),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(developer, style: context.text.title),
                    Text(l10n.creditsRole, style: context.text.caption),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(l10n.creditsText(developer), style: context.text.body),
          const SizedBox(height: 16),
          Pressable(
            onTap: () => _open(context),
            semanticLabel: l10n.creditsOpen,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Corner.field),
                color: colors.ink.withValues(alpha: colors.isDark ? 0.08 : 0.05),
                border: Border.all(color: colors.hairline),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
                child: Row(
                  children: [
                    VIconView(VIcon.github, size: 22, color: colors.ink),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FitText(
                        '${profile.host}${profile.path}',
                        style: context.text.bodyStrong,
                      ),
                    ),
                    VIconView(VIcon.arrowUpRight, size: 18, color: colors.inkSoft),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
