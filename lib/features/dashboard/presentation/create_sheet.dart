import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/hue.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/system/system_bridge.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/overlays.dart';
import '../../calendar/presentation/event_editor.dart';
import '../../finance/domain/finance.dart';
import '../../finance/presentation/entry_editor.dart';
import '../../goals/presentation/goal_editor.dart';
import '../../habits/presentation/habit_editor.dart';
import '../../tasks/domain/task.dart';
import '../../tasks/presentation/task_editor.dart';

typedef QuickAction = ({
  String label,
  VIcon icon,
  Hue hue,
  void Function(BuildContext context) run,
});

QuickAction _task(AppLocalizations l10n) => (
  label: l10n.dashQuickTask,
  icon: VIcon.tasks,
  hue: Hue.dawn,
  run: (context) => showTaskEditor(
    context,
    draft: TaskDraft(title: '', dueDay: ProviderScope.containerOf(context).read(todayProvider)),
  ),
);

QuickAction _note(AppLocalizations l10n) => (
  label: l10n.dashQuickNote,
  icon: VIcon.notes,
  hue: Hue.sky,
  run: (context) => context.push('/notes/new'),
);

QuickAction _expense(AppLocalizations l10n) => (
  label: l10n.dashQuickExpense,
  icon: VIcon.arrowUpRight,
  hue: Hue.leaf,
  run: showEntryEditor,
);

QuickAction _focus(AppLocalizations l10n) => (
  label: l10n.dashQuickFocus,
  icon: VIcon.focus,
  hue: Hue.iris,
  run: (context) => context.push('/focus'),
);

QuickAction _event(AppLocalizations l10n) =>
    (label: l10n.dashQuickEvent, icon: VIcon.calendar, hue: Hue.sky, run: showEventEditor);

QuickAction _journal(AppLocalizations l10n) => (
  label: l10n.dashQuickJournal,
  icon: VIcon.journal,
  hue: Hue.rose,
  run: (context) =>
      context.push('/journal/${ProviderScope.containerOf(context).read(todayProvider).iso}'),
);

/// What the shortcuts of the app icon and the widgets start.
QuickAction quickEntry(AppEntry entry, AppLocalizations l10n) => switch (entry) {
  AppEntry.today || AppEntry.habits || AppEntry.task => _task(l10n),
  AppEntry.note => _note(l10n),
  AppEntry.expense => _expense(l10n),
  AppEntry.focus => _focus(l10n),
};

/// The shortcuts on the Today screen.
List<QuickAction> quickActions(AppLocalizations l10n) => [
  _task(l10n),
  _note(l10n),
  _expense(l10n),
  _focus(l10n),
  _event(l10n),
  _journal(l10n),
];

/// Everything that can be created, for the button in the navigation.
Future<void> showCreateSheet(BuildContext context) async {
  final l10n = context.l10n;
  final actions = <QuickAction>[
    _task(l10n),
    (label: l10n.dashQuickHabit, icon: VIcon.habits, hue: Hue.tide, run: showHabitEditor),
    (label: l10n.dashQuickGoal, icon: VIcon.goals, hue: Hue.gold, run: showGoalEditor),
    _note(l10n),
    _expense(l10n),
    (
      label: l10n.dashQuickIncome,
      icon: VIcon.arrowDownLeft,
      hue: Hue.leaf,
      run: (context) => showEntryEditor(context, kind: EntryKind.income),
    ),
    _event(l10n),
    _focus(l10n),
    _journal(l10n),
  ];
  final chosen = await showVSheet<QuickAction>(
    context,
    builder: (context) => VSheet(
      title: l10n.dashCreateTitle,
      child: LayoutBuilder(
        builder: (context, constraints) => Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final (i, action) in actions.indexed)
              SizedBox(
                width: (constraints.maxWidth - 20) / 3,
                child: Entrance(
                  index: i ~/ 3,
                  child: GlassPanel(
                    radius: 24,
                    shadow: false,
                    padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 6),
                    onTap: () => Navigator.of(context).pop(action),
                    child: Column(
                      children: [
                        IconBadge(icon: action.icon, color: context.colors.hue(action.hue)),
                        const SizedBox(height: 11),
                        FitText(action.label, style: context.text.label),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    ),
  );
  if (chosen != null && context.mounted) chosen.run(context);
}
