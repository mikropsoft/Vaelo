import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/icons/icon_view.dart';
import '../core/l10n/l10n.dart';
import '../core/providers/providers.dart';
import '../core/system/owner_gate.dart';
import '../core/system/system_bridge.dart';
import '../core/widgets/buttons.dart';
import '../core/widgets/overlays.dart';
import '../features/settings/domain/app_settings.dart';
import 'boot_screens.dart';
import 'router.dart';

/// Covers the app until its owner has shown a finger, a face or the PIN.
///
/// What is underneath stays alive, so half-written things are still there.
class AppLock extends ConsumerStatefulWidget {
  const AppLock({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<AppLock> createState() => _AppLockState();
}

class _AppLockState extends ConsumerState<AppLock> with WidgetsBindingObserver {
  late bool _closed = _wanted;

  /// Since when the app has not been visible. Asking for the PIN hides it too.
  DateTime? _awaySince;
  late final Stopwatch _away = ref.read(stopwatchProvider)();

  bool get _wanted => ref.read(settingsProvider).appLock;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (_closed) WidgetsBinding.instance.addPostFrameCallback((_) => _ask());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.hidden || AppLifecycleState.paused:
        if (_awaySince != null) break;
        _awaySince = ref.read(clockProvider)();
        _away
          ..reset()
          ..start();
      case AppLifecycleState.resumed:
        _return();
      case AppLifecycleState.inactive || AppLifecycleState.detached:
        break;
    }
  }

  void _return() {
    final since = _awaySince;
    _awaySince = null;
    if (since == null || ref.read(ownerGateProvider).justAsked || !_wanted) return;
    final away = ref.read(clockProvider)().difference(since);
    // The clock of the phone may have been set back, and the stopwatch stands
    // still while the phone sleeps. Whoever knows of more time is right.
    final grace = Duration(seconds: ref.read(settingsProvider).lockAfterSeconds);
    if (!_closed && (away.isNegative || away >= grace || _away.elapsed >= grace)) {
      FocusManager.instance.primaryFocus?.unfocus();
      setState(() => _closed = true);
    }
    if (_closed) unawaited(_ask());
  }

  /// The way back is closed as well while the app is locked.
  @override
  Future<bool> didPopRoute() async => _closed;

  Future<void> _ask() async {
    if (!mounted) return;
    final gate = ref.read(ownerGateProvider);
    if (gate.asking) return;
    var result = UnlockResult.cancelled;
    try {
      result = await gate.ask(context.l10n.lockReason);
    } finally {
      _awaySince = null;
    }
    if (!mounted || result == UnlockResult.cancelled) return;
    setState(() => _closed = false);
    if (result == UnlockResult.opened) return;
    // Without a screen lock there is nothing left to ask for, and staying
    // closed would shut the owner out for good.
    final text = context.l10n.lockGone;
    await ref.read(updateSettingsProvider)((s) => s.having(Setting.appLock, false));
    final app = ref.read(routerProvider).routerDelegate.navigatorKey.currentContext;
    if (app != null && app.mounted) Toasts.show(app, text, icon: VIcon.lock);
  }

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      Offstage(
        offstage: _closed,
        child: ExcludeFocus(
          excluding: _closed,
          child: TickerMode(enabled: !_closed, child: widget.child),
        ),
      ),
      if (_closed)
        NoticeScreen(
          icon: VIcon.lock,
          title: context.l10n.lockTitle,
          actions: [
            VButton(label: context.l10n.lockOpen, icon: VIcon.eye, expand: true, onTap: _ask),
          ],
        ),
    ],
  );
}
