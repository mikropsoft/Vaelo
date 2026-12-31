import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/stat_tile.dart';
import '../../../core/widgets/states.dart';
import '../domain/focus.dart';
import 'session_editor.dart';
import 'session_tile.dart';

class FocusHistoryPage extends ConsumerWidget {
  const FocusHistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final today = ref.watch(todayProvider);
    final sessions = ref.watch(sessionsProvider);
    final days = groupBy(sessions.value ?? const <FocusSession>[], (s) => s.day);
    final totals = {
      for (final MapEntry(key: day, value: list) in days.entries)
        day: list.fold(0, (sum, s) => sum + s.elapsedSeconds) ~/ 60,
    };
    final entries = days.entries.toList();

    return VPage(
      title: l10n.focusHistory,
      actions: [
        IconOrb(
          icon: VIcon.plus,
          label: l10n.focusSessionAdd,
          onTap: () => showSessionEditor(context),
        ),
      ],
      slivers: [
        if (entries.isEmpty)
          PageBox(
            top: 6,
            child: AsyncBody(
              value: sessions,
              onRetry: () => ref.invalidate(sessionsProvider),
              builder: (context, _) => EmptyState(
                icon: VIcon.focus,
                title: l10n.focusEmptyTitle,
                message: l10n.focusEmptyMessage,
              ),
            ),
          )
        else ...[
          PageBox(
            top: 6,
            bottom: 18,
            child: StatRow(
              children: [
                StatTile(
                  icon: VIcon.pulse,
                  value: fmt.duration(totals.values.sum ~/ totals.length),
                  label: l10n.focusAverage,
                ),
                StatTile(
                  icon: VIcon.trophy,
                  color: context.colors.warning,
                  value: fmt.duration(totals.values.max),
                  label: l10n.focusBestDay,
                ),
              ],
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: pageGutter(context)),
            sliver: SliverList.builder(
              itemCount: entries.length,
              itemBuilder: (context, i) {
                final MapEntry(key: day, value: list) = entries[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(4, 6, 4, 8),
                        child: SplitRow(
                          start: Text(fmt.relative(day, today), style: context.text.labelSoft),
                          end: Text(
                            '${l10n.focusSessions(list.length)}  ·  ${fmt.duration(totals[day]!)}',
                            style: context.text.caption,
                          ),
                        ),
                      ),
                      for (final session in list)
                        Padding(
                          key: ValueKey(session.id),
                          padding: const EdgeInsets.only(bottom: 8),
                          child: SessionTile(session: session),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}
