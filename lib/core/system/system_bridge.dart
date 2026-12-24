import 'package:flutter/services.dart';

/// Ways into the app from outside: the widget and the shortcuts of the icon.
enum AppEntry { today, task, note, expense, focus }

enum UnlockResult {
  opened,
  cancelled,

  /// The phone has no screen lock to ask for.
  missing,
}

/// What only Android itself can do, so everything else can be tested without
/// a device. MainActivity.kt answers.
abstract interface class SystemBridge {
  /// [onOpen] receives how the app was opened, now and later.
  Future<void> initialize({required void Function(AppEntry entry) onOpen});

  Future<bool> hasScreenLock();

  /// Asks for fingerprint, face or the screen lock of the phone.
  Future<UnlockResult> unlock(String title);

  /// Shows an empty card in the list of recent apps.
  Future<void> hideContent({required bool hidden});

  /// What a long press on the app icon offers.
  Future<void> setShortcuts(Map<AppEntry, String> labels);
}

class AndroidSystemBridge implements SystemBridge {
  static const _channel = MethodChannel('vaelo/system');

  @override
  Future<void> initialize({required void Function(AppEntry entry) onOpen}) async {
    void open(Object? name) {
      if (AppEntry.values.asNameMap()[name] case final entry?) onOpen(entry);
    }

    _channel.setMethodCallHandler((call) async {
      if (call.method == 'open') open(call.arguments);
    });
    open(await _channel.invokeMethod<String>('takeEntry'));
  }

  @override
  Future<bool> hasScreenLock() async =>
      await _channel.invokeMethod<bool>('hasScreenLock') ?? false;

  @override
  Future<UnlockResult> unlock(String title) async =>
      UnlockResult.values.asNameMap()[await _channel.invokeMethod<String>('unlock', title)] ??
      UnlockResult.cancelled;

  @override
  Future<void> hideContent({required bool hidden}) =>
      _channel.invokeMethod('hideContent', hidden);

  @override
  Future<void> setShortcuts(Map<AppEntry, String> labels) => _channel.invokeMethod(
    'setShortcuts',
    {for (final MapEntry(:key, :value) in labels.entries) key.name: value},
  );
}
