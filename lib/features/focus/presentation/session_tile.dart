import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../tasks/domain/task.dart';
import '../domain/focus.dart';

class SessionTile extends ConsumerWidget {
  const SessionTile({super.key, required this.session, this.showDay = false});

  final FocusSession session;
  final bool showDay;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final colors = context.colors;
    final task = (ref.watch(tasksProvider).value ?? const <TaskItem>[])
        .where((t) => t.id == session.taskId)
        .firstOrNull;
    return GlassPanel(
      radius: 20,
      padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 8, 10),
      child: Row(
        children: [
          VIconView(
            session.completed ? VIcon.check : VIcon.stop,
            size: 19,
            color: session.completed ? colors.success : colors.inkFaint,
            semanticLabel: session.completed ? l10n.focusSessionFull : l10n.focusSessionPart,
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FitText(
                  task?.task.title ?? l10n.focusPhaseFocus,
                  maxLines: 2,
                  style: context.text.bodyStrong,
                ),
                Text(
                  [
                    if (showDay) fmt.relative(session.day, ref.watch(todayProvider)),
                    '${fmt.timeOf(session.startedAt)} – ${fmt.timeOf(session.endedAt)}',
                  ].join('  ·  '),
                  style: context.text.caption,
                ),
              ],
            ),
          ),
          Text(fmt.duration(session.elapsedSeconds ~/ 60), style: context.text.label),
          const SizedBox(width: 4),
          IconOrb(
            icon: VIcon.trash,
            label: l10n.commonDelete,
            size: 40,
            quiet: true,
            onTap: () async {
              final ok = await confirmAction(
                context,
                title: l10n.focusDeleteTitle,
                message: l10n.focusDeleteMessage,
                confirmLabel: l10n.commonDelete,
              );
              if (ok) await ref.read(focusRepositoryProvider).deleteSession(session.id);
            },
          ),
        ],
      ),
    );
  }
}
