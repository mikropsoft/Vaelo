import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../settings/domain/app_settings.dart';

Future<void> showCustomizeSheet(BuildContext context) =>
    showVSheet<void>(context, builder: (context) => const _CustomizeSheet());

({String label, VIcon icon}) tileInfo(AppLocalizations l10n, DashboardTile tile) =>
    switch (tile) {
      DashboardTile.agenda => (label: l10n.dashAgenda, icon: VIcon.tasks),
      DashboardTile.overdue => (label: l10n.dashOverdue, icon: VIcon.alert),
      DashboardTile.habits => (label: l10n.dashHabits, icon: VIcon.habits),
      DashboardTile.goals => (label: l10n.dashGoals, icon: VIcon.goals),
      DashboardTile.focus => (label: l10n.dashFocus, icon: VIcon.focus),
      DashboardTile.money => (label: l10n.dashMoney, icon: VIcon.wallet),
      DashboardTile.mood => (label: l10n.dashMood, icon: VIcon.journal),
      DashboardTile.intentions => (label: l10n.dashIntentions, icon: VIcon.review),
      DashboardTile.memories => (label: l10n.dashMemories, icon: VIcon.timeline),
      DashboardTile.spark => (label: l10n.dashSpark, icon: VIcon.spark),
    };

class _CustomizeSheet extends ConsumerStatefulWidget {
  const _CustomizeSheet();

  @override
  ConsumerState<_CustomizeSheet> createState() => _CustomizeSheetState();
}

class _CustomizeSheetState extends ConsumerState<_CustomizeSheet> {
  late DashboardLayout _layout = ref.read(settingsProvider).dashboard;

  void _change(DashboardLayout next) {
    setState(() => _layout = next);
    ref.read(updateSettingsProvider)((s) => s.having(Setting.dashboard, next));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final order = _layout.order;
    return VSheet(
      title: l10n.dashCustomize,
      scrollable: false,
      footer: VButton(
        label: l10n.commonDone,
        expand: true,
        onTap: () => Navigator.of(context).pop(),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.dashCustomizeMessage, style: context.text.bodySoft),
          const SizedBox(height: 14),
          Flexible(
            child: ReorderableList(
              shrinkWrap: true,
              itemCount: order.length,
              onReorderItem: (from, to) {
                final next = [...order];
                next.insert(to, next.removeAt(from));
                _change(DashboardLayout(order: next, hidden: _layout.hidden));
              },
              itemBuilder: (context, i) {
                final tile = order[i];
                final info = tileInfo(l10n, tile);
                final visible = !_layout.hidden.contains(tile);
                return Padding(
                  key: ValueKey(tile),
                  padding: const EdgeInsets.only(bottom: 8),
                  child: GlassPanel(
                    radius: 20,
                    shadow: false,
                    padding: const EdgeInsetsDirectional.fromSTEB(6, 5, 12, 5),
                    child: Row(
                      children: [
                        ReorderableDragStartListener(
                          index: i,
                          child: Padding(
                            padding: const EdgeInsets.all(11),
                            child: VIconView(
                              VIcon.grip,
                              size: 20,
                              color: context.colors.inkFaint,
                            ),
                          ),
                        ),
                        VIconView(
                          info.icon,
                          size: 20,
                          color: visible ? context.colors.accent : context.colors.inkFaint,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FitText(
                            info.label,
                            maxLines: null,
                            style: context.text.label.copyWith(
                              color: visible ? null : context.colors.inkFaint,
                            ),
                          ),
                        ),
                        VSwitch(
                          value: visible,
                          label: info.label,
                          onChanged: (on) => _change(
                            DashboardLayout(
                              order: order,
                              hidden: on
                                  ? ({..._layout.hidden}..remove(tile))
                                  : {..._layout.hidden, tile},
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
