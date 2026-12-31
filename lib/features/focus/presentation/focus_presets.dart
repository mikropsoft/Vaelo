import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/text_field.dart';
import '../../settings/domain/app_settings.dart';
import '../domain/focus.dart';

/// Rhythms to choose with one tap.
class FocusPresetRail extends ConsumerWidget {
  const FocusPresetRail({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fmt = context.fmt;
    final plan = ref.watch(settingsProvider.select((s) => s.focusPlan));
    final own = ref.watch(settingsProvider.select((s) => s.focusPresets));
    final named = own.any((preset) => preset.over(plan) == plan);
    void choose(FocusPlan next) =>
        ref.read(updateSettingsProvider)((s) => s.having(Setting.focusPlan, next));

    return ChipRail(
      children: [
        for (final preset in own)
          VChip(
            label: preset.name,
            icon: VIcon.bookmark,
            selected: preset.over(plan) == plan,
            onTap: () => choose(preset.over(plan)),
          ),
        for (final preset in FocusPreset.usual)
          VChip(
            label:
                '${fmt.number(preset.focusMinutes)} · ${fmt.number(preset.shortBreakMinutes)}',
            selected: !named && preset.over(plan) == plan,
            onTap: () => choose(preset.over(plan)),
          ),
        VChip(
          label: context.l10n.focusOpenEnded,
          icon: VIcon.clock,
          selected: !named && plan.openEnded,
          onTap: () => choose(plan.copyWith(openEnded: true)),
        ),
      ],
    );
  }
}

/// Keeps the rhythm of the moment under a name, and lets go of others.
class OwnPresets extends ConsumerStatefulWidget {
  const OwnPresets({super.key});

  @override
  ConsumerState<OwnPresets> createState() => _OwnPresetsState();
}

class _OwnPresetsState extends ConsumerState<OwnPresets> {
  final _name = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _store(List<FocusPreset> Function(List<FocusPreset> before, FocusPlan plan) change) =>
      ref.read(updateSettingsProvider)(
        (s) => s.having(Setting.focusPresets, change(s.focusPresets, s.focusPlan)),
      );

  void _save() {
    final name = _name.text.trim();
    if (name.isEmpty) return;
    _name.clear();
    FocusScope.of(context).unfocus();
    _store(
      (before, plan) => [
        for (final preset in before)
          if (preset.name != name) preset,
        FocusPreset.of(plan, name: name),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final plan = ref.watch(settingsProvider.select((s) => s.focusPlan));
    final own = ref.watch(settingsProvider.select((s) => s.focusPresets));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (own.isNotEmpty)
          Wrap(
            spacing: 8,
            children: [
              for (final preset in own)
                VChip(
                  label: preset.name,
                  selected: preset.over(plan) == plan,
                  onTap: () => ref.read(updateSettingsProvider)(
                    (s) => s.having(Setting.focusPlan, preset.over(s.focusPlan)),
                  ),
                  removeLabel: l10n.filterRemove(preset.name),
                  onRemove: () => _store(
                    (before, _) => [
                      for (final other in before)
                        if (other.name != preset.name) other,
                    ],
                  ),
                ),
            ],
          ),
        if (!own.any((preset) => preset.over(plan) == plan)) ...[
          if (own.isNotEmpty) const SizedBox(height: 8),
          VTextField(
            controller: _name,
            hint: l10n.focusPresetName,
            icon: VIcon.bookmark,
            maxLength: 24,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _save(),
            suffix: IconOrb(icon: VIcon.plus, label: l10n.commonSave, size: 38, onTap: _save),
          ),
        ],
      ],
    );
  }
}
