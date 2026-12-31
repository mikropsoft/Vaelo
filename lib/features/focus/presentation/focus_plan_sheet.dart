import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/fit_text.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/overlays.dart';
import '../../settings/domain/app_settings.dart';
import '../domain/focus.dart';
import 'focus_presets.dart';

Future<void> showFocusPlan(BuildContext context) =>
    showVSheet<void>(context, builder: (context) => const _FocusPlanSheet());

class _FocusPlanSheet extends ConsumerWidget {
  const _FocusPlanSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final plan = ref.watch(settingsProvider.select((s) => s.focusPlan));

    void change(FocusPlan next) =>
        ref.read(updateSettingsProvider)((s) => s.having(Setting.focusPlan, next));

    Widget row({
      required String label,
      required int value,
      required ValueChanged<int> onChanged,
      required int min,
      required int max,
      required int step,
      bool minutes = true,
    }) => Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(18, 9, 10, 9),
      child: SplitRow(
        start: Text(label, style: context.text.label),
        end: VStepper(
          value: value,
          min: min,
          max: max,
          step: step,
          decreaseLabel: l10n.commonDecrease,
          increaseLabel: l10n.commonIncrease,
          format: minutes ? fmt.duration : null,
          onChanged: onChanged,
        ),
      ),
    );

    return VSheet(
      title: l10n.focusPlanEdit,
      footer: VButton(
        label: l10n.commonDone,
        expand: true,
        onTap: () => Navigator.of(context).pop(),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FormGroup(
            children: [
              if (!plan.openEnded)
                row(
                  label: l10n.focusFieldLength,
                  value: plan.focusMinutes,
                  min: 5,
                  max: 180,
                  step: 5,
                  onChanged: (v) => change(plan.copyWith(focusMinutes: v)),
                ),
              row(
                label: l10n.focusFieldShortBreak,
                value: plan.shortBreakMinutes,
                min: 1,
                max: 30,
                step: 1,
                onChanged: (v) => change(plan.copyWith(shortBreakMinutes: v)),
              ),
              row(
                label: l10n.focusFieldLongBreak,
                value: plan.longBreakMinutes,
                min: 5,
                max: 60,
                step: 5,
                onChanged: (v) => change(plan.copyWith(longBreakMinutes: v)),
              ),
              row(
                label: l10n.focusFieldRounds,
                value: plan.rounds,
                min: 1,
                max: 8,
                step: 1,
                minutes: false,
                onChanged: (v) => change(plan.copyWith(rounds: v)),
              ),
              row(
                label: l10n.focusFieldGoal,
                value: plan.dailyGoalMinutes,
                min: 10,
                max: 600,
                step: 10,
                onChanged: (v) => change(plan.copyWith(dailyGoalMinutes: v)),
              ),
            ],
          ),
          const SizedBox(height: 14),
          FormGroup(
            children: [
              FormRow(
                label: l10n.focusOpenEnded,
                detail: l10n.focusOpenEndedDetail,
                trailing: VSwitch(
                  value: plan.openEnded,
                  label: l10n.focusOpenEnded,
                  onChanged: (v) => change(plan.copyWith(openEnded: v)),
                ),
              ),
              FormRow(
                label: l10n.focusAutoStart,
                detail: l10n.focusAutoStartDetail,
                trailing: VSwitch(
                  value: plan.autoStart,
                  label: l10n.focusAutoStart,
                  onChanged: (v) => change(plan.copyWith(autoStart: v)),
                ),
              ),
              FormRow(
                label: l10n.focusKeepAwake,
                detail: l10n.focusKeepAwakeDetail,
                trailing: VSwitch(
                  value: plan.keepAwake,
                  label: l10n.focusKeepAwake,
                  onChanged: (v) => change(plan.copyWith(keepAwake: v)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          FormBlock(label: l10n.focusPresets, child: const OwnPresets()),
        ],
      ),
    );
  }
}
