import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/icon_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/notifications/reminder_sync.dart';
import '../../../core/providers/providers.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/error_log.dart';
import '../../../core/widgets/aurora_background.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/controls.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/form.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/guarded.dart';
import '../../../core/widgets/overlays.dart';
import '../../../core/widgets/text_field.dart';
import '../../../core/widgets/vaelo_mark.dart';
import '../../achievements/presentation/unlock_watcher.dart';
import '../../settings/domain/app_settings.dart';
import '../../settings/presentation/backup_flow.dart';
import '../../settings/presentation/settings_page.dart';
import '../data/sample_data.dart';

/// Three short steps: hello, a few preferences, and how to begin.
class WelcomePage extends ConsumerStatefulWidget {
  const WelcomePage({super.key});

  @override
  ConsumerState<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends ConsumerState<WelcomePage> {
  late final TextEditingController _name;
  int _step = 0;
  bool _preparing = false;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: ref.read(settingsProvider).displayName);
    WidgetsBinding.instance.addPostFrameCallback((_) => _suggestRegion());
  }

  /// Starts with the money and the weeks of the phone's region. Both can be
  /// changed later.
  Future<void> _suggestRegion() async {
    if (!mounted) return;
    final usual = AppSettings();
    final device = View.of(context).platformDispatcher.locales;
    final currency = suggestedCurrency(device);
    final firstWeekday = suggestedFirstWeekday(device);
    if (currency == usual.currency && firstWeekday == usual.firstWeekday) return;
    await ref.read(updateSettingsProvider)(
      (s) => s
          .having(Setting.currency, s.currency == usual.currency ? currency : s.currency)
          .having(
            Setting.firstWeekday,
            s.firstWeekday == usual.firstWeekday ? firstWeekday : s.firstWeekday,
          ),
    );
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _show(int step) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() => _step = step);
  }

  Future<void> _finish({required bool withSamples}) async {
    if (_preparing) return;
    setState(() => _preparing = true);
    final l10n = context.l10n;
    final name = _name.text.trim();
    final save = ref.read(updateSettingsProvider);
    try {
      if (withSamples) {
        final unlocks = ref.read(unlockWatcherProvider);
        final reminders = ref.read(reminderSyncProvider);
        await SampleData(
          ref.read(databaseProvider),
          l10n,
          ref.read(clockProvider)(),
          currency: ref.read(settingsProvider).currency,
        ).load();
        unlocks.reset();
        reminders.invalidate();
      }
      await save((s) => s.having(Setting.displayName, name).having(Setting.onboarded, true));
    } on Object catch (error, stack) {
      errorLog.add(error, stack, during: 'setting up');
      if (!mounted) return;
      setState(() => _preparing = false);
      Toasts.show(context, l10n.errorTitle, icon: VIcon.alert);
    }
  }

  /// Goes on where another phone or an earlier installation stopped.
  Future<void> _restore() async {
    if (_preparing) return;
    final l10n = context.l10n;
    final service = ref.read(backupServiceProvider);
    final save = ref.read(updateSettingsProvider);
    final unlocks = ref.read(unlockWatcherProvider);
    final reminders = ref.read(reminderSyncProvider);
    final problem = await attempt(l10n, l10n.dataErrorRead, () async {
      final backup = await openBackup(context, ref);
      if (backup == null || !mounted) return;
      setState(() => _preparing = true);
      await service.replaceWith(backup, keepCopy: false);
      unlocks.reset();
      reminders.invalidate();
      await save(
        (s) => s.having(Setting.onboarded, true).having(Setting.lastBackup, backup.day),
      );
    });
    if (problem == null || !mounted) return;
    setState(() => _preparing = false);
    Toasts.show(context, problem, icon: VIcon.alert);
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: _step == 0,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop && !_preparing) _show(_step - 1);
    },
    child: AuroraBackground(
      shift: _step.toDouble(),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
          child: Column(
            children: [
              Expanded(
                child: AnimatedSwitcher(
                  duration: context.stillMotion ? Duration.zero : Motion.slow,
                  switchInCurve: Motion.ease,
                  switchOutCurve: Curves.easeIn,
                  child: _preparing
                      ? const _Preparing(key: ValueKey('preparing'))
                      : _StepFrame(
                          key: ValueKey(_step),
                          child: switch (_step) {
                            0 => _Hello(onNext: () => _show(1)),
                            1 => _Setup(name: _name, onNext: () => _show(2)),
                            _ => _Begin(
                              onFresh: () => _finish(withSamples: false),
                              onSamples: () => _finish(withSamples: true),
                              onRestore: _restore,
                            ),
                          },
                        ),
                ),
              ),
              _Steps(current: _step),
              const SizedBox(height: 18),
            ],
          ),
        ),
      ),
    ),
  );
}

/// Centers a step, and lets it scroll when the screen is short.
class _StepFrame extends StatelessWidget {
  const _StepFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) => SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: box.maxHeight),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Padding(padding: const EdgeInsets.symmetric(vertical: 24), child: child),
          ),
        ),
      ),
    ),
  );
}

class _Hello extends StatelessWidget {
  const _Hello({required this.onNext});

  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Entrance(child: Center(child: VaeloMark(size: 112))),
        const SizedBox(height: 34),
        Entrance(
          index: 1,
          child: Text(
            l10n.welcomeTitle,
            textAlign: TextAlign.center,
            style: context.text.display,
          ),
        ),
        const SizedBox(height: 10),
        Entrance(
          index: 2,
          child: Text(
            l10n.welcomeMessage,
            textAlign: TextAlign.center,
            style: context.text.bodySoft,
          ),
        ),
        const SizedBox(height: 30),
        for (final (index, (icon, label)) in [
          (VIcon.globe, l10n.welcomePointOffline),
          (VIcon.lock, l10n.welcomePointPrivate),
          (VIcon.branch, l10n.welcomePointTogether),
        ].indexed)
          Entrance(
            index: index + 3,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GlassPanel(
                shadow: false,
                radius: 22,
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
                child: Row(
                  children: [
                    VIconView(icon, size: 22, color: context.colors.accent),
                    const SizedBox(width: 14),
                    Expanded(child: Text(label, style: context.text.label)),
                  ],
                ),
              ),
            ),
          ),
        const SizedBox(height: 22),
        Entrance(
          index: 6,
          child: VButton(label: l10n.welcomeStart, expand: true, onTap: onNext),
        ),
      ],
    );
  }
}

class _Setup extends ConsumerWidget {
  const _Setup({required this.name, required this.onNext});

  final TextEditingController name;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final settings = ref.watch(settingsProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.setupTitle, textAlign: TextAlign.center, style: context.text.display),
        const SizedBox(height: 34),
        VTextField(
          controller: name,
          label: l10n.setupName,
          hint: l10n.setupNameHint,
          icon: VIcon.user,
          maxLength: 24,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.done,
        ),
        const SizedBox(height: 26),
        Text(l10n.setupTheme, style: context.text.label),
        const SizedBox(height: 10),
        SegmentedGlass(
          value: settings.theme,
          onChanged: (theme) =>
              ref.read(updateSettingsProvider)((s) => s.having(Setting.theme, theme)),
          segments: [
            Segment(ThemeChoice.system, l10n.settingsThemeSystem),
            Segment(ThemeChoice.light, l10n.settingsThemeLight),
            Segment(ThemeChoice.dark, l10n.settingsThemeDark),
          ],
        ),
        const SizedBox(height: 26),
        FormGroup(
          children: [
            FormRow(
              icon: VIcon.globe,
              label: l10n.settingsLanguage,
              value: languageName(settings.localeCode) ?? l10n.settingsLanguageSystem,
              onTap: () => pickLanguage(context, ref),
            ),
            FormRow(
              icon: VIcon.coins,
              label: l10n.setupCurrency,
              value: currencyLabel(settings.currency),
              onTap: () => pickCurrency(context, ref),
            ),
          ],
        ),
        const SizedBox(height: 34),
        VButton(label: l10n.setupContinue, expand: true, onTap: onNext),
      ],
    );
  }
}

class _Begin extends StatelessWidget {
  const _Begin({required this.onFresh, required this.onSamples, required this.onRestore});

  final VoidCallback onFresh;
  final VoidCallback onSamples;
  final VoidCallback onRestore;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.readyTitle, textAlign: TextAlign.center, style: context.text.display),
        const SizedBox(height: 10),
        Text(l10n.readyMessage, textAlign: TextAlign.center, style: context.text.bodySoft),
        const SizedBox(height: 36),
        VButton(label: l10n.readyFresh, icon: VIcon.sprout, expand: true, onTap: onFresh),
        const SizedBox(height: 12),
        VButton(
          label: l10n.readySample,
          icon: VIcon.eye,
          kind: ButtonKind.glass,
          expand: true,
          onTap: onSamples,
        ),
        const SizedBox(height: 12),
        Text(
          l10n.readySampleNote,
          textAlign: TextAlign.center,
          style: context.text.captionFaint,
        ),
        const SizedBox(height: 18),
        VButton(
          label: l10n.readyRestore,
          icon: VIcon.download,
          kind: ButtonKind.quiet,
          expand: true,
          onTap: onRestore,
        ),
      ],
    );
  }
}

class _Preparing extends StatelessWidget {
  const _Preparing({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: Semantics(
      liveRegion: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const VaeloMark(size: 84),
          const SizedBox(height: 22),
          Text(context.l10n.readyLoading, style: context.text.bodySoft),
        ],
      ),
    ),
  );
}

class _Steps extends StatelessWidget {
  const _Steps({required this.current});

  final int current;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < 3; i++)
          AnimatedContainer(
            duration: Motion.base,
            curve: Motion.ease,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: i == current ? 22 : 7,
            height: 7,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: i == current ? context.colors.accent : context.colors.hairline,
            ),
          ),
      ],
    ),
  );
}
