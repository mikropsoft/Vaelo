import 'package:flutter/services.dart';
import 'package:vaelo/core/files/file_store.dart';
import 'package:vaelo/core/files/folder_store.dart';
import 'package:vaelo/core/files/photo_store.dart';
import 'package:vaelo/core/system/system_bridge.dart';

/// Stands in for the phone around the app.
class FakeSystemBridge implements SystemBridge {
  bool screenLock = true;
  UnlockResult answer = UnlockResult.opened;
  int asked = 0;
  bool? contentHidden;
  Map<AppEntry, String> shortcuts = const {};
  bool awake = false;
  void Function(AppEntry entry)? onOpen;
  void Function(String route)? onRoute;
  void Function(Shared shared)? onShare;

  @override
  Future<void> initialize({
    required void Function(AppEntry entry) onOpen,
    required void Function(String route) onRoute,
    required void Function(Shared shared) onShare,
  }) async {
    this.onOpen = onOpen;
    this.onRoute = onRoute;
    this.onShare = onShare;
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
  Future<void> keepAwake({required bool on}) async => awake = on;

  @override
  Future<void> setShortcuts(Map<AppEntry, String> labels) async => shortcuts = labels;
}

/// Reads the time that has passed from the test.
class FakeStopwatch extends Stopwatch {
  FakeStopwatch(this._time);

  final Duration Function() _time;
  late Duration _from = _time();

  @override
  void reset() => _from = _time();

  @override
  Duration get elapsed => _time() - _from;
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

/// The photos the user would choose next.
class FakePhotoStore implements PhotoStore {
  List<PickedPhoto> next = const [];

  /// How many could be chosen the last time.
  int? most;

  @override
  Future<List<PickedPhoto>> pick({required int most}) async {
    this.most = most;
    return next.take(most).toList();
  }
}

/// A folder outside the app, as long as [broken] is false.
class FakeFolderStore implements FolderStore {
  final Map<String, Map<String, Uint8List>> folders = {};
  final List<String> released = [];
  PickedFolder? next;
  bool broken = false;

  Map<String, Uint8List> _open(String folder) {
    if (broken) throw PlatformException(code: 'folder');
    return folders.putIfAbsent(folder, () => {});
  }

  @override
  Future<PickedFolder?> pick() async => next;

  @override
  Future<void> write(
    String folder,
    String name,
    Uint8List content, {
    required String mimeType,
  }) async => _open(folder)[name] = content;

  @override
  Future<List<String>> names(String folder) async => _open(folder).keys.toList();

  @override
  Future<void> delete(String folder, String name) async => _open(folder).remove(name);

  @override
  Future<void> release(String folder) async => released.add(folder);
}
