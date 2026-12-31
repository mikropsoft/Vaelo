import 'dart:io';

import 'package:flutter/services.dart';

import '../files/photo_store.dart';

/// Ways into the app from outside: the widgets and the shortcuts of the icon.
enum AppEntry {
  today,
  habits,
  task,
  note,
  expense,
  focus;

  /// Whether it starts something, instead of just showing a page.
  bool get starts => this != today && this != habits;
}

enum UnlockResult {
  opened,
  cancelled,

  /// The phone has no screen lock to ask for.
  missing,
}

/// What another app hands over.
sealed class Shared {
  const Shared();
}

class SharedText extends Shared {
  const SharedText(this.text);
  final String text;
}

class SharedPhotos extends Shared {
  const SharedPhotos(this.photos);
  final List<PickedPhoto> photos;
}

class SharedFile extends Shared {
  const SharedFile(this.content);
  final Uint8List content;
}

/// Something that could not be read.
class SharedNothing extends Shared {
  const SharedNothing();
}

/// What only Android itself can do, so everything else can be tested without
/// a device. MainActivity.kt answers.
abstract interface class SystemBridge {
  /// [onOpen] receives how the app was opened, now and later, [onRoute] the
  /// page that a line of a widget is about, and [onShare] what another app
  /// hands over.
  Future<void> initialize({
    required void Function(AppEntry entry) onOpen,
    required void Function(String route) onRoute,
    required void Function(Shared shared) onShare,
  });

  Future<bool> hasScreenLock();

  /// Asks for fingerprint, face or the screen lock of the phone.
  Future<UnlockResult> unlock(String title);

  /// Shows an empty card in the list of recent apps.
  Future<void> hideContent({required bool hidden});

  /// Whether the screen stays on while the app is in front.
  Future<void> keepAwake({required bool on});

  /// What a long press on the app icon offers.
  Future<void> setShortcuts(Map<AppEntry, String> labels);
}

class AndroidSystemBridge implements SystemBridge {
  static const _channel = MethodChannel('vaelo/system');

  @override
  Future<void> initialize({
    required void Function(AppEntry entry) onOpen,
    required void Function(String route) onRoute,
    required void Function(Shared shared) onShare,
  }) async {
    void open(Object? name) {
      if (AppEntry.values.asNameMap()[name] case final entry?) onOpen(entry);
      if (name case final String route when route.startsWith('/')) onRoute(route);
    }

    _channel.setMethodCallHandler((call) async {
      if (call.method == 'open') open(call.arguments);
      if (call.method == 'share') onShare(await _read(call.arguments));
    });
    open(await _channel.invokeMethod<String>('takeEntry'));
    await _channel.invokeMethod<void>('takeShared');
  }

  static Future<Shared> _read(Object? shared) async {
    try {
      switch (shared) {
        case {'text': final String text}:
          return SharedText(text);
        case {'photos': final List<Object?> photos}:
          return SharedPhotos([
            for (final photo in photos) pickedPhoto(photo! as Map<Object?, Object?>),
          ]);
        case {'file': final String path}:
          final file = File(path);
          final content = await file.readAsBytes();
          await file.delete();
          return SharedFile(content);
      }
    } on FileSystemException {
      // Android may have cleared it away.
    }
    return const SharedNothing();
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
  Future<void> keepAwake({required bool on}) => _channel.invokeMethod('keepAwake', on);

  @override
  Future<void> setShortcuts(Map<AppEntry, String> labels) => _channel.invokeMethod(
    'setShortcuts',
    {for (final MapEntry(:key, :value) in labels.entries) key.name: value},
  );
}
