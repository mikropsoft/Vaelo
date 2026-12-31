import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/day.dart';
import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/providers.dart';
import '../../../core/system/owner_gate.dart';
import '../../../core/system/system_bridge.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/page.dart';
import '../../../core/widgets/pickers.dart';
import '../../../core/widgets/text_field.dart';
import '../../achievements/presentation/aura_picker.dart';
import '../../dashboard/presentation/customize_sheet.dart';
import '../../tasks/domain/task_filters.dart';
import '../../tasks/presentation/task_actions.dart';
import '../domain/app_settings.dart';

/// Offers every language under its own name, so it can be found in any.
Future<void> pickLanguage(BuildContext context, WidgetRef ref) async {
  final l10n = context.l10n;
  final current = ref.read(settingsProvider).localeCode;
  final picked = await pickOption<String?>(
    context,
    title: l10n.settingsLanguage,
    selected: languageName(current) == null ? null : current,
    options: [
      PickOption(null, l10n.settingsLanguageSystem, icon: VIcon.globe),
      for (final language in languages) PickOption(language.code, language.name),
    ],
  );
  if (picked == null) return;
  await ref.read(updateSettingsProvider)((s) => s.having(Setting.localeCode, picked.value));
}

Future<void> pickCurrency(BuildContext context, WidgetRef ref) async {
  final current = ref.read(settingsProvider).currency;
  final likely = suggestedCurrency(View.of(context).platformDispatcher.locales);
  final picked = await pickOption<String>(
    context,
    title: context.l10n.settingsCurrency,
    selected: current,
    options: [
      for (final code in {current, likely, ...Formats.currencies})
        PickOption(code, currencyLabel(code)),
    ],
  );
  if (picked?.value case final code?) {
    await ref.read(updateSettingsProvider)((s) => s.having(Setting.currency, code));
  }
}

/// The days a week may begin on around the world.
const _firstWeekdays = [DateTime.monday, DateTime.saturday, DateTime.sunday];

Future<void> _pickFirstWeekday(BuildContext context, WidgetRef ref) async {
  final fmt = context.fmt;
  final picked = await pickOption<int>(
    context,
    title: context.l10n.settingsFirstWeekday,
    selected: fmt.firstWeekday,
    options: [
      for (final weekday in _firstWeekdays)
        PickOption(weekday, fmt.weekday(Day(2024, 1, weekday))),
    ],
  );
  if (picked?.value case final weekday?) {
    await ref.read(updateSettingsProvider)((s) => s.having(Setting.firstWeekday, weekday));
  }
}

Future<void> _pickDayHours(BuildContext context, WidgetRef ref) async {
  final l10n = context.l10n;
  final update = ref.read(updateSettingsProvider);
  final hours = ref.read(settingsProvider).dayHours;
  final start = await pickTime(context, initial: hours.start, title: l10n.settingsDayStart);
  if (start?.value == null || !context.mounted) return;
  final end = await pickTime(context, initial: hours.end, title: l10n.settingsDayEnd);
  if (end?.value == null) return;
  await update(
    (s) => s.having(Setting.dayHours, DayHours(start: start!.value!, end: end!.value!)),
  );
}

Future<void> _setAppLock(BuildContext context, WidgetRef ref, bool on) async {
  final l10n = context.l10n;
  final gate = ref.read(ownerGateProvider);
  final update = ref.read(updateSettingsProvider);
  if (on) {
    // Proves that the lock opens before it closes for the first time.
    final result = await gate.ask(l10n.lockReason);
    if (result == UnlockResult.missing && context.mounted) {
      Toasts.show(context, l10n.settingsLockMissing, icon: VIcon.lock);
    }
    if (result != UnlockResult.opened) return;
  } else if (!await ownerAgrees(ref)) {
    return;
  }
  // What is locked away should not be told by the reminders either.
  await update(
    (s) => s
        .having(Setting.appLock, on)
        .having(Setting.hideContent, on || s.hideContent)
        .having(Setting.hideTitles, on || s.hideTitles),
  );
}

Future<void> _setHideTitles(WidgetRef ref, bool on) async {
  final update = ref.read(updateSettingsProvider);
  if (!on && !await ownerAgrees(ref)) return;
  await update((s) => s.having(Setting.hideTitles, on));
}

Future<void> _setHideButtons(WidgetRef ref, bool on) async {
  final update = ref.read(updateSettingsProvider);
  if (!on && !await ownerAgrees(ref)) return;
  await update((s) => s.having(Setting.hideButtons, on));
}

Future<void> _setHideContent(WidgetRef ref, bool on) async {
  final update = ref.read(updateSettingsProvider);
  if (!on && !await ownerAgrees(ref)) return;
  await update((s) => s.having(Setting.hideContent, on));
}

String _lockDelay(Formats fmt, int seconds) => switch (seconds) {
  0 => fmt.l10n.settingsLockAtOnce,
  < 60 => fmt.l10n.durationSeconds(seconds),
  _ => fmt.duration(seconds ~/ 60),
};

Future<void> _pickLockDelay(BuildContext context, WidgetRef ref) async {
  final fmt = context.fmt;
  final picked = await pickOption<int>(
    context,
    title: context.l10n.settingsLockAfter,
    selected: ref.read(settingsProvider).lockAfterSeconds,
    options: [
      for (final seconds in AppSettings.lockDelays)
        PickOption(seconds, _lockDelay(fmt, seconds)),
    ],
  );
  if (picked?.value case final seconds?) {
    await ref.read(updateSettingsProvider)((s) => s.having(Setting.lockAfterSeconds, seconds));
  }
}

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  Future<void> _pickSwipe(
    BuildContext context,
    WidgetRef ref,
    String title,
    Setting<TaskSwipe> setting,
  ) async {
    final picked = await pickOption(
      context,
      title: title,
      selected: ref.read(settingsProvider).of(setting),
      options: [
        for (final swipe in TaskSwipe.values)
          if (swipeLook(context, swipe) case (:final icon, :final label, :final color))
            PickOption(swipe, label, icon: icon, color: color),
      ],
    );
    if (picked != null) {
      await ref.read(updateSettingsProvider)((s) => s.having(setting, picked.value!));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final settings = ref.watch(settingsProvider);
    final (swipeRight, swipeLeft) = switch (Directionality.of(context)) {
      TextDirection.ltr => (Setting.swipeForward, Setting.swipeBack),
      TextDirection.rtl => (Setting.swipeBack, Setting.swipeForward),
    };
    final update = ref.read(updateSettingsProvider);

    return VPage(
      title: l10n.settingsTitle,
      slivers: [
        PageBox(
          top: 4,
          child: FormGroup(
            children: [
              FormRow(
                icon: VIcon.user,
                label: l10n.settingsName,
                value: settings.displayName.isEmpty
                    ? l10n.settingsNameNone
                    : settings.displayName,
                onTap: () =>
                    showVSheet<void>(context, builder: (context) => const _NameSheet()),
              ),
            ],
          ),
        ),
        PageBox(child: SectionHeader(title: l10n.settingsAppearance)),
        PageBox(
          child: SegmentedGlass(
            value: settings.theme,
            onChanged: (theme) => update((s) => s.having(Setting.theme, theme)),
            segments: [
              Segment(ThemeChoice.system, l10n.settingsThemeSystem),
              Segment(ThemeChoice.light, l10n.settingsThemeLight),
              Segment(ThemeChoice.dark, l10n.settingsThemeDark),
            ],
          ),
        ),
        const PageBox(top: 14, child: AuraPicker()),
        PageBox(
          top: 14,
          child: FormGroup(
            children: [
              if (settings.theme != ThemeChoice.light)
                FormRow(
                  icon: VIcon.moon,
                  label: l10n.settingsPureBlack,
                  detail: l10n.settingsPureBlackDetail,
                  trailing: VSwitch(
                    value: settings.pureBlack,
                    label: l10n.settingsPureBlack,
                    onChanged: (v) => update((s) => s.having(Setting.pureBlack, v)),
                  ),
                ),
              FormRow(
                icon: VIcon.spark,
                label: l10n.settingsReducedEffects,
                detail: l10n.settingsReducedEffectsDetail,
                trailing: VSwitch(
                  value: settings.reducedEffects,
                  label: l10n.settingsReducedEffects,
                  onChanged: (v) => update((s) => s.having(Setting.reducedEffects, v)),
                ),
              ),
              FormRow(
                icon: VIcon.trophy,
                label: l10n.settingsCelebrations,
                detail: l10n.settingsCelebrationsDetail,
                trailing: VSwitch(
                  value: settings.celebrations,
                  label: l10n.settingsCelebrations,
                  onChanged: (v) => update((s) => s.having(Setting.celebrations, v)),
                ),
              ),
            ],
          ),
        ),
        PageBox(child: SectionHeader(title: l10n.settingsRegion)),
        PageBox(
          child: FormGroup(
            children: [
              FormRow(
                icon: VIcon.globe,
                label: l10n.settingsLanguage,
                value: languageName(settings.localeCode) ?? l10n.settingsLanguageSystem,
                onTap: () => pickLanguage(context, ref),
              ),
              FormRow(
                icon: VIcon.coins,
                label: l10n.settingsCurrency,
                detail: l10n.settingsCurrencyDetail,
                value: currencyLabel(settings.currency),
                onTap: () => pickCurrency(context, ref),
              ),
              FormRow(
                icon: VIcon.calendar,
                label: l10n.settingsFirstWeekday,
                value: context.fmt.weekday(Day(2024, 1, settings.firstWeekday)),
                onTap: () => _pickFirstWeekday(context, ref),
              ),
              FormRow(
                icon: VIcon.sun,
                label: l10n.settingsDayHours,
                detail: l10n.settingsDayHoursDetail,
                value:
                    '${context.fmt.time(settings.dayHours.start)} – '
                    '${context.fmt.time(settings.dayHours.end)}',
                onTap: () => _pickDayHours(context, ref),
              ),
            ],
          ),
        ),
        PageBox(child: SectionHeader(title: l10n.settingsOrganize)),
        PageBox(
          child: FormGroup(
            children: [
              FormRow(
                icon: VIcon.today,
                label: l10n.dashCustomize,
                onTap: () => showCustomizeSheet(context),
              ),
              FormRow(
                icon: VIcon.tag,
                label: l10n.categoriesTitle,
                onTap: () => context.push('/categories'),
              ),
              for (final (title, icon, setting) in [
                (
                  l10n.settingsSwipeRight,
                  swipeRight == Setting.swipeForward ? VIcon.forward : VIcon.back,
                  swipeRight,
                ),
                (
                  l10n.settingsSwipeLeft,
                  swipeLeft == Setting.swipeBack ? VIcon.back : VIcon.forward,
                  swipeLeft,
                ),
              ])
                FormRow(
                  icon: icon,
                  label: title,
                  value: swipeLook(context, settings.of(setting)).label,
                  onTap: () => _pickSwipe(context, ref, title, setting),
                ),
              FormRow(
                icon: VIcon.bell,
                label: l10n.settingsNotifications,
                onTap: () => context.push('/settings/notifications'),
              ),
            ],
          ),
        ),
        PageBox(child: SectionHeader(title: l10n.aboutPrivacy)),
        PageBox(
          child: FormGroup(
            children: [
              FormRow(
                icon: VIcon.lock,
                label: l10n.settingsLock,
                detail: l10n.settingsLockDetail,
                trailing: VSwitch(
                  value: settings.appLock,
                  label: l10n.settingsLock,
                  onChanged: (v) => _setAppLock(context, ref, v),
                ),
              ),
              if (settings.appLock)
                FormRow(
                  icon: VIcon.clock,
                  label: l10n.settingsLockAfter,
                  value: _lockDelay(context.fmt, settings.lockAfterSeconds),
                  onTap: () => _pickLockDelay(context, ref),
                ),
              if (settings.appLock)
                FormRow(
                  icon: VIcon.check,
                  label: l10n.settingsHideButtons,
                  detail: l10n.settingsHideButtonsDetail,
                  trailing: VSwitch(
                    value: settings.hideButtons,
                    label: l10n.settingsHideButtons,
                    onChanged: (v) => _setHideButtons(ref, v),
                  ),
                ),
              FormRow(
                icon: VIcon.eyeOff,
                label: l10n.settingsHide,
                detail: l10n.settingsHideDetail,
                trailing: VSwitch(
                  value: settings.hideContent,
                  label: l10n.settingsHide,
                  onChanged: (v) => _setHideContent(ref, v),
                ),
              ),
              FormRow(
                icon: VIcon.bell,
                label: l10n.settingsHideTitles,
                detail: l10n.settingsHideTitlesDetail,
                trailing: VSwitch(
                  value: settings.hideTitles,
                  label: l10n.settingsHideTitles,
                  onChanged: (v) => _setHideTitles(ref, v),
                ),
              ),
              FormRow(
                icon: VIcon.shield,
                label: l10n.settingsPromise,
                onTap: () => context.push('/settings/privacy'),
              ),
            ],
          ),
        ),
        PageBox(child: SectionHeader(title: l10n.settingsMore)),
        PageBox(
          child: FormGroup(
            children: [
              FormRow(
                icon: VIcon.download,
                label: l10n.settingsData,
                onTap: () => context.push('/settings/data'),
              ),
              FormRow(
                icon: VIcon.info,
                label: l10n.settingsAbout,
                onTap: () => context.push('/settings/about'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _NameSheet extends ConsumerStatefulWidget {
  const _NameSheet();

  @override
  ConsumerState<_NameSheet> createState() => _NameSheetState();
}

class _NameSheetState extends ConsumerState<_NameSheet> {
  late final _name = TextEditingController(text: ref.read(settingsProvider).displayName);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final name = _name.text.trim();
    await ref.read(updateSettingsProvider)((s) => s.having(Setting.displayName, name));
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) => VSheet(
    title: context.l10n.settingsName,
    footer: VButton(label: context.l10n.commonSave, expand: true, onTap: _save),
    child: VTextField(
      controller: _name,
      hint: context.l10n.settingsNameHint,
      icon: VIcon.user,
      autofocus: true,
      maxLength: 24,
      textCapitalization: TextCapitalization.words,
      textInputAction: TextInputAction.done,
      onSubmitted: (_) => _save(),
    ),
  );
}
