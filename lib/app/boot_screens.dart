import 'package:flutter/widgets.dart';

import '../core/icons/icon_view.dart';
import '../core/l10n/l10n.dart';
import '../core/theme/theme.dart';
import '../core/widgets/aurora_background.dart';
import '../core/widgets/buttons.dart';
import '../core/widgets/entrance.dart';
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

/// The key of the encrypted database could not be read.
class VaultErrorScreen extends StatelessWidget {
  const VaultErrorScreen({super.key, required this.onRetry});

  final VoidCallback onRetry;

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
                    VIconView(VIcon.lock, size: 44, color: context.colors.accent),
                    const SizedBox(height: 18),
                    Text(
                      context.l10n.vaultTitle,
                      textAlign: TextAlign.center,
                      style: context.text.title,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      context.l10n.vaultMessage,
                      textAlign: TextAlign.center,
                      style: context.text.bodySoft,
                    ),
                    const SizedBox(height: 24),
                    VButton(
                      label: context.l10n.vaultRetry,
                      icon: VIcon.repeat,
                      expand: true,
                      onTap: onRetry,
                    ),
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
