import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/notifications/budget_watch.dart';
import '../core/notifications/reminder_sync.dart';
import '../core/providers/providers.dart';
import '../features/achievements/presentation/unlock_watcher.dart';
import '../features/focus/presentation/focus_controller.dart';
import 'router.dart';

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

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _start());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _guard(String what, Future<void> Function() action) async {
    try {
      await action();
    } on Object catch (error, stack) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stack,
          library: 'vaelo',
          context: ErrorDescription('while $what'),
        ),
      );
    }
  }

  Future<void> _start() async {
    await _guard('starting notifications', () async {
      await ref.read(notificationGatewayProvider).initialize(onOpen: _open);
    });
    if (!mounted) return;
    setState(() => _notificationsReady = true);
    await _bookRenewals();
  }

  void _open(String route) {
    if (mounted && ref.read(settingsProvider).onboarded) {
      ref.read(routerProvider).push(route);
    }
  }

  Future<void> _bookRenewals() => _guard('booking renewals', () async {
    await ref.read(financeRepositoryProvider).bookDueRenewals();
  });

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(_resume());
  }

  @override
  void didChangeLocales(List<Locale>? locales) => ref.invalidate(formatsProvider);

  Future<void> _resume() async {
    ref.read(nowProvider.notifier).refresh();
    ref.invalidate(formatsProvider);
    await _guard('settling the focus timer', ref.read(focusControllerProvider).settle);
    if (!mounted || !_notificationsReady) return;
    await _guard('checking the time zone', () async {
      final moved = await ref.read(notificationGatewayProvider).refreshTimeZone();
      if (moved && mounted) ref.read(reminderSyncProvider).invalidate();
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(unlockWatcherProvider);
    ref.watch(focusControllerProvider);
    if (_notificationsReady) {
      ref.watch(reminderSyncProvider);
      ref.watch(budgetWatchProvider);
    }
    ref.listen(todayProvider, (_, _) => _bookRenewals());
    return widget.child;
  }
}
