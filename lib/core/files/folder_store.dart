import 'dart:math' as math;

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

  /// A backup with many photos is larger than what Android gives an app for a
  /// single message.
  static const _slice = 2 << 20;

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
  }) async {
    await _channel.invokeMethod<void>('begin', {
      'folder': folder,
      'name': name,
      'mimeType': mimeType,
    });
    try {
      for (var from = 0; from < content.length; from += _slice) {
        final to = math.min(from + _slice, content.length);
        await _channel.invokeMethod<void>('append', Uint8List.sublistView(content, from, to));
      }
    } catch (_) {
      await _channel.invokeMethod<void>('cancel');
      rethrow;
    }
    await _channel.invokeMethod<void>('finish');
  }

  @override
  Future<List<String>> names(String folder) async =>
      await _channel.invokeListMethod<String>('names', {'folder': folder}) ?? const [];

  @override
  Future<void> delete(String folder, String name) =>
      _channel.invokeMethod('delete', {'folder': folder, 'name': name});

  @override
  Future<void> release(String folder) => _channel.invokeMethod('release', {'folder': folder});
}
