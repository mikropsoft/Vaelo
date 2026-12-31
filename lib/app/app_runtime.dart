import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/icons/icon_view.dart';
import '../core/l10n/l10n.dart';
import '../core/notifications/planned_reminder.dart';
import '../core/notifications/reminder_sync.dart';
import '../core/providers/providers.dart';
import '../core/system/system_bridge.dart';
import '../core/utils/trouble.dart';
import '../core/widgets/overlays.dart';
import '../features/achievements/presentation/unlock_watcher.dart';
import '../features/dashboard/presentation/create_sheet.dart';
import '../features/dashboard/presentation/shared_things.dart';
import '../features/focus/presentation/focus_controller.dart';
import '../features/notes/domain/note.dart';
import '../features/notes/domain/rich_document.dart';
import '../features/settings/data/auto_backup.dart';
import 'budget_watch.dart';
import 'home_widget.dart';
import 'reminder_actions.dart';
import 'router.dart';
import 'upkeep.dart';

/// Keeps the background helpers alive and tells them when the app returns to
/// the foreground or a new day begins.
class AppRuntime extends ConsumerStatefulWidget {
  const AppRuntime({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<AppRuntime> createState() => _AppRuntimeState();
}

class _AppRuntimeState extends ConsumerState<AppRuntime> with WidgetsBindingObserver {
  bool _notificationsReady = false;
  late final ReminderActionPort _buttons;
  int? _dataVersion;
  Timer? _backupTimer;

  @override
  void initState() {
    super.initState();
    _buttons = ReminderActionPort(_answer);
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _start());
    ref.listenManual(
      formatsProvider.select((f) => f.l10n.localeName),
      (_, _) => _setShortcuts(),
      fireImmediately: true,
    );
    ref.listenManual(
      settingsProvider.select((s) => s.hideContent),
      (_, hidden) => _hideContent(hidden),
      fireImmediately: true,
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _buttons.close();
    _backupTimer?.cancel();
    super.dispose();
  }

  /// Leaves it if the app has closed or been replaced in the meantime, because
  /// its database is gone then as well.
  Future<void> _guard(String what, Future<void> Function() action) async {
    if (!mounted) return;
    try {
      await action();
    } on Object catch (error, stack) {
      if (mounted) reportTrouble(error, stack, 'app', during: what);
    }
  }

  Future<void> _start() async {
    await _guard('starting notifications', () async {
      await ref
          .read(notificationGatewayProvider)
          .initialize(onOpen: _open, onButton: onReminderAction);
    });
    if (!mounted) return;
    setState(() => _notificationsReady = true);
    await _guard('listening for shortcuts', () async {
      await ref
          .read(systemBridgeProvider)
          .initialize(onOpen: _enter, onRoute: _open, onShare: _receive);
    });
    await _bookRenewals();
    await _guard('bringing back texts', _recoverTexts);
    await _guard('emptying the trash', () => ref.read(upkeepProvider).tidyUp());
    await _guard('reading the data version', () async => _dataVersion = await _version());
    _backUpSoon();
  }

  /// Words that could not be stored before the app ended become notes.
  Future<void> _recoverTexts() async {
    final texts = ref.read(unsavedTextsProvider);
    final left = await texts.left();
    if (left.isEmpty || !mounted) return;
    final notes = ref.read(noteRepositoryProvider);
    await ref.read(databaseProvider).transaction(() async {
      for (final lost in left) {
        await notes.save(
          NoteDraft(
            kind: NoteKind.text,
            title: lost.title.trim(),
            body: RichDocument(text: lost.text).encode(),
            plainText: lost.text,
          ),
        );
      }
    });
    await texts.settle();
    if (!mounted) return;
    final page = ref.read(routerProvider).routerDelegate.navigatorKey.currentContext;
    if (page == null || !page.mounted) return;
    Toasts.show(page, context.l10n.saveRecovered(left.length), icon: VIcon.notes);
  }

  /// Leaves the phone alone while the app is still opening.
  void _backUpSoon() {
    _backupTimer?.cancel();
    if (mounted) {
      _backupTimer = Timer(
        const Duration(seconds: 5),
        () => _guard('saving the automatic backup', _backUp),
      );
    }
  }

  Future<void> _backUp() async {
    if (await ref.read(upkeepProvider).backUp() != AutoBackupResult.failed || !mounted) return;
    if (!await ref.read(autoBackupProvider.notifier).mayTell() || !mounted) return;
    final page = ref.read(routerProvider).routerDelegate.navigatorKey.currentContext;
    if (page == null || !page.mounted) return;
    final lost = ref.read(autoBackupProvider).value?.lost ?? false;
    final l10n = context.l10n;
    Toasts.show(page, lost ? l10n.autoBackupLost : l10n.autoBackupToast, icon: VIcon.alert);
  }

  void _open(String route) {
    if (mounted && ref.read(settingsProvider).onboarded) {
      ref.read(routerProvider).open(route);
    }
  }

  /// The app was opened from the widget or a shortcut.
  void _enter(AppEntry entry) {
    if (!mounted || !ref.read(settingsProvider).onboarded) return;
    final router = ref.read(routerProvider);
    final page = router.routerDelegate.navigatorKey.currentContext;
    if (page == null) return;
    if (!entry.starts) return router.go(entry == AppEntry.habits ? '/habits' : '/');
    quickEntry(entry, context.l10n).run(page);
  }

  /// Another app has handed something over.
  void _receive(Shared shared) {
    if (!mounted || !ref.read(settingsProvider).onboarded) return;
    final page = ref.read(routerProvider).routerDelegate.navigatorKey.currentContext;
    if (page != null) unawaited(receiveShared(page, ref, shared));
  }

  Future<void> _answer(ReminderAction action, PlannedReminder? reminder) => _guard(
    'answering a reminder',
    () => ref.read(reminderActionsProvider).run(action, reminder),
  );

  /// Changes when something other than the running app has written, such as a
  /// button on a reminder.
  Future<int> _version() async =>
      (await ref.read(databaseProvider).customSelect('PRAGMA data_version').getSingle())
          .read<int>('data_version');

  Future<void> _reloadIfChanged() async {
    final before = _dataVersion;
    final now = _dataVersion = await _version();
    if (before == null || before == now || !mounted) return;
    final db = ref.read(databaseProvider);
    db.markTablesUpdated(db.allTables);
  }

  Future<void> _bookRenewals() =>
      _guard('booking renewals', () => ref.read(upkeepProvider).bookRenewals());

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(_resume());
  }

  @override
  void didChangeLocales(List<Locale>? locales) => ref.invalidate(formatsProvider);

  Future<void> _resume() async {
    ref.read(nowProvider.notifier).refresh();
    ref
      ..invalidate(use24HourProvider)
      ..invalidate(formatsProvider);
    ref.read(homeWidgetProvider).request();
    final unsaved = ref.read(unsavedTextsProvider);
    if (!unsaved.isEmpty) unawaited(_guard('saving texts again', unsaved.retry));
    await _guard('looking for changes', _reloadIfChanged);
    if (!mounted) return;
    await _guard('settling the focus timer', ref.read(focusControllerProvider).settle);
    _backUpSoon();
    if (!mounted || !_notificationsReady) return;
    await _guard('checking the time zone', () async {
      final moved = await ref.read(notificationGatewayProvider).refreshTimeZone();
      if (moved && mounted) ref.read(reminderSyncProvider).invalidate();
    });
  }

  void _setShortcuts() => unawaited(
    _guard('setting the shortcuts', () async {
      final l10n = ref.read(formatsProvider).l10n;
      await ref.read(systemBridgeProvider).setShortcuts({
        for (final entry in AppEntry.values)
          if (entry.starts) entry: quickEntry(entry, l10n).label,
      });
    }),
  );

  void _hideContent(bool hidden) => unawaited(
    _guard('hiding the content', () async {
      await ref.read(systemBridgeProvider).hideContent(hidden: hidden);
    }),
  );

  @override
  Widget build(BuildContext context) {
    ref.watch(homeWidgetProvider);
    ref.watch(unlockWatcherProvider);
    ref.watch(focusControllerProvider);
    if (_notificationsReady) {
      ref.watch(reminderSyncProvider);
      ref.watch(budgetWatchProvider);
    }
    ref.listen(todayProvider, (_, _) {
      _bookRenewals();
      _backUpSoon();
    });
    return widget.child;
  }
}
