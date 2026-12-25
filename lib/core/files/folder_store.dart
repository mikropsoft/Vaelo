import 'package:flutter/services.dart';

typedef PickedFolder = ({String folder, String name});

/// A folder outside the app that the user has chosen once. Kept behind an
/// interface so everything around it can be tested. BackupFolder.kt answers.
abstract interface class FolderStore {
  /// Returns null if the user backed out.
  Future<PickedFolder?> pick();

  /// Replaces a file of the same [name].
  Future<void> write(String folder, String name, Uint8List content, {required String mimeType});
  Future<List<String>> names(String folder);
  Future<void> delete(String folder, String name);

  /// Gives the access to [folder] back.
  Future<void> release(String folder);
}

class AndroidFolderStore implements FolderStore {
  const AndroidFolderStore();

  static const _channel = MethodChannel('vaelo/folder');

  @override
  Future<PickedFolder?> pick() async {
    final picked = await _channel.invokeMapMethod<String, String>('pick');
    return picked == null ? null : (folder: picked['folder']!, name: picked['name']!);
  }

  @override
  Future<void> write(
    String folder,
    String name,
    Uint8List content, {
    required String mimeType,
  }) => _channel.invokeMethod('write', {
    'folder': folder,
    'name': name,
    'mimeType': mimeType,
    'content': content,
  });

  @override
  Future<List<String>> names(String folder) async =>
      await _channel.invokeListMethod<String>('names', {'folder': folder}) ?? const [];

  @override
  Future<void> delete(String folder, String name) =>
      _channel.invokeMethod('delete', {'folder': folder, 'name': name});

  @override
  Future<void> release(String folder) => _channel.invokeMethod('release', {'folder': folder});
}
