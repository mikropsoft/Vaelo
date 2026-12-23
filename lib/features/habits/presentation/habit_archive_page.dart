import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/states.dart';
import 'habit_labels.dart';

class HabitArchivePage extends ConsumerWidget {
  const HabitArchivePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final habits = ref.watch(habitsProvider);
    return VPage(
      title: l10n.habitsArchived,
      slivers: [
        PageBox(
          top: 6,
          child: AsyncBody(
            value: habits,
            builder: (context, all) {
              final archived = all.where((h) => h.isArchived).toList();
              if (archived.isEmpty) {
                return EmptyState(
                  icon: VIcon.archive,
                  title: l10n.habitsArchivedEmpty,
                  message: l10n.habitsArchivedEmptyMessage,
                );
              }
              return FormGroup(
                children: [
                  for (final habit in archived)
                    FormRow(
                      icon: VIcon.parse(habit.icon),
                      iconColor: context.colors.hueInk(habit.hue),
                      label: habit.name,
                      detail: scheduleLabel(context.fmt, habit.schedule),
                      onTap: () => context.push('/habits/${habit.id}'),
                      trailing: VButton(
                        label: l10n.habitsRestore,
                        kind: ButtonKind.glass,
                        compact: true,
                        onTap: () => ref
                            .read(habitRepositoryProvider)
                            .setArchived(habit.id, archived: false),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
