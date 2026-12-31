import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/pressable.dart';
import '../../settings/domain/app_settings.dart';
import '../domain/achievement.dart';
import '../domain/experience.dart';
import 'achievement_labels.dart';

final levelProvider = Provider<int>((ref) {
  final events = ref.watch(xpProvider).value ?? const <XpEvent>[];
  return LevelProgress(events.fold(0, (sum, e) => sum + e.amount)).level;
});

/// The color worlds, with locks on those the level has not reached.
class AuraPicker extends ConsumerWidget {
  const AuraPicker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final level = ref.watch(levelProvider);
    final selected = ref.watch(settingsProvider.select((s) => s.aura));
    final gutter = pageGutter(context);
    return SizedBox(
      height: 138 + math.max(0, MediaQuery.textScalerOf(context).scale(34) - 44),
      child: OverflowBox(
        maxWidth: MediaQuery.sizeOf(context).width,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          padding: EdgeInsets.symmetric(horizontal: gutter),
          itemCount: Aura.values.length,
          separatorBuilder: (_, _) => const SizedBox(width: 10),
          itemBuilder: (context, i) {
            final aura = Aura.values[i];
            return _AuraTile(
              aura: aura,
              locked: level < aura.requiredLevel,
              selected: aura == selected,
              onTap: () {
                if (level < aura.requiredLevel) {
                  Toasts.show(
                    context,
                    l10n.achRewardLocked('${aura.requiredLevel}'),
                    icon: VIcon.lock,
                  );
                  return;
                }
                ref.read(updateSettingsProvider)((s) => s.having(Setting.aura, aura));
              },
            );
          },
        ),
      ),
    );
  }
}

class _AuraTile extends StatelessWidget {
  const _AuraTile({
    required this.aura,
    required this.locked,
    required this.selected,
    required this.onTap,
  });

  final Aura aura;
  final bool locked;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final swatch = AuraColors.of(aura, colors.isDark ? Brightness.dark : Brightness.light);
    final name = auraLabel(l10n, aura);
    return Pressable(
      onTap: onTap,
      selected: selected,
      semanticLabel: locked ? '$name, ${l10n.achRewardLocked('${aura.requiredLevel}')}' : name,
      excludeChildSemantics: true,
      child: SizedBox(
        width: 104,
        child: GlassPanel(
          radius: 24,
          strong: selected,
          shadow: false,
          padding: const EdgeInsetsDirectional.fromSTEB(10, 12, 10, 10),
          child: Column(
            children: [
              Opacity(
                opacity: locked ? 0.45 : 1,
                child: Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [swatch.start, swatch.end, swatch.glowB],
                      stops: const [0, 0.6, 1],
                    ),
                  ),
                  child: locked || selected
                      ? Center(
                          child: VIconView(
                            locked ? VIcon.lock : VIcon.check,
                            size: 22,
                            color: const Color(0xFF14181F),
                          ),
                        )
                      : null,
                ),
              ),
              const Spacer(),
              FitText(name, style: context.text.label),
              FitText(
                locked
                    ? l10n.achLevel('${aura.requiredLevel}')
                    : selected
                    ? l10n.achRewardApplied
                    : '',
                style: context.text.micro,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
