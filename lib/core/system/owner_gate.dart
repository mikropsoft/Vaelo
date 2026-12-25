import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/providers.dart';
import '../utils/clock.dart';
import 'system_bridge.dart';

/// Asks whether the owner of the phone is there, by finger, face or PIN.
///
/// The question hides the app for a moment. [justAsked] tells the app lock not
/// to take that for leaving.
class OwnerGate {
  OwnerGate(this._system, this._clock);

  static const _afterwards = Duration(seconds: 2);

  final SystemBridge _system;
  final Clock _clock;
  bool _asking = false;
  DateTime? _answered;

  bool get asking => _asking;
  bool get justAsked =>
      _asking || _answered != null && _clock().difference(_answered!).abs() < _afterwards;

  Future<UnlockResult> ask(String reason) async {
    _asking = true;
    try {
      return await _system.unlock(reason);
    } finally {
      _asking = false;
      _answered = _clock();
    }
  }
}

final ownerGateProvider = Provider(
  (ref) => OwnerGate(ref.watch(systemBridgeProvider), ref.watch(clockProvider)),
);

/// Whether something that gives data away or takes protection off may go on.
/// Only asks while the app lock is on.
Future<bool> ownerAgrees(WidgetRef ref) async {
  if (!ref.read(settingsProvider).appLock) return true;
  final reason = ref.read(formatsProvider).l10n.lockReason;
  return await ref.read(ownerGateProvider).ask(reason) != UnlockResult.cancelled;
}
