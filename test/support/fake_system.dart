import 'dart:typed_data';

import 'package:vaelo/core/files/file_store.dart';
import 'package:vaelo/core/system/system_bridge.dart';

/// Stands in for the phone around the app.
class FakeSystemBridge implements SystemBridge {
  bool screenLock = true;
  UnlockResult answer = UnlockResult.opened;
  int asked = 0;
  bool? contentHidden;
  Map<AppEntry, String> shortcuts = const {};
  void Function(AppEntry entry)? onOpen;

  @override
  Future<void> initialize({required void Function(AppEntry entry) onOpen}) async {
    this.onOpen = onOpen;
  }

  @override
  Future<bool> hasScreenLock() async => screenLock;

  @override
  Future<UnlockResult> unlock(String title) async {
    asked++;
    return screenLock ? answer : UnlockResult.missing;
  }

  @override
  Future<void> hideContent({required bool hidden}) async => contentHidden = hidden;

  @override
  Future<void> setShortcuts(Map<AppEntry, String> labels) async => shortcuts = labels;
}

/// Files the user has saved, and the one they would choose next.
class FakeFileStore implements FileStore {
  final Map<String, Uint8List> saved = {};
  Uint8List? next;

  @override
  Future<bool> save(String name, Uint8List content, {required String mimeType}) async {
    saved[name] = content;
    return true;
  }

  @override
  Future<Uint8List?> open() async => next;
}
