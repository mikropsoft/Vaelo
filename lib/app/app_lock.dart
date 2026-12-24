import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/icons/icon_view.dart';
import '../core/l10n/l10n.dart';
import '../core/providers/providers.dart';
import '../core/system/system_bridge.dart';
import '../core/widgets/buttons.dart';
import '../core/widgets/overlays.dart';
import 'boot_screens.dart';
import 'router.dart';

/// Covers the app until its owner has shown a finger, a face or the PIN.
///
/// What is underneath stays alive, so half-written things are still there.
class AppLock extends ConsumerStatefulWidget {
  const AppLock({super.key, required this.child});

  final Widget child;

  /// Leaving the app for less than this, for example to copy something, does
  /// not lock it.
  static const grace = Duration(seconds: 30);

  @override
  ConsumerState<AppLock> createState() => _AppLockState();
}

class _AppLockState extends ConsumerState<AppLock> with WidgetsBindingObserver {
  late bool _closed = _wanted;
  bool _asking = false;

  /// Since when the app has not been visible. Asking for the PIN hides it too.
  DateTime? _awaySince;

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
        _awaySince ??= ref.read(clockProvider)();
      case AppLifecycleState.resumed:
        _return();
      case AppLifecycleState.inactive || AppLifecycleState.detached:
        break;
    }
  }

  void _return() {
    final since = _awaySince;
    _awaySince = null;
    if (since == null || _asking || !_wanted) return;
    final away = ref.read(clockProvider)().difference(since);
    // The clock of the phone may have been set back.
    if (!_closed && (away.isNegative || away >= AppLock.grace)) {
      FocusManager.instance.primaryFocus?.unfocus();
      setState(() => _closed = true);
    }
    if (_closed) unawaited(_ask());
  }

  /// The way back is closed as well while the app is locked.
  @override
  Future<bool> didPopRoute() async => _closed;

  Future<void> _ask() async {
    if (_asking || !mounted) return;
    _asking = true;
    var result = UnlockResult.cancelled;
    try {
      result = await ref.read(systemBridgeProvider).unlock(context.l10n.lockReason);
    } finally {
      _asking = false;
      _awaySince = null;
    }
    if (!mounted || result == UnlockResult.cancelled) return;
    setState(() => _closed = false);
    if (result == UnlockResult.opened) return;
    // Without a screen lock there is nothing left to ask for, and staying
    // closed would shut the owner out for good.
    final text = context.l10n.lockGone;
    await ref.read(updateSettingsProvider)((s) => s.copyWith(appLock: false));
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
