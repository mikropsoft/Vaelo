import 'dart:convert';

import 'package:file_picker/file_picker.dart';

/// Lets the user choose where a file goes to or comes from. Kept behind an
/// interface so flows around it can be tested.
abstract interface class FileStore {
  /// Returns false if the user backed out.
  Future<bool> save(String name, String content, {required String mimeType});

  /// Returns null if the user backed out.
  Future<String?> open();
}

class SystemFileStore implements FileStore {
  const SystemFileStore();

  @override
  Future<bool> save(String name, String content, {required String mimeType}) async {
    final target = await FilePicker.saveFile(
      fileName: name,
      bytes: utf8.encode(content),
      mimeType: mimeType,
    );
    return target != null;
  }

  @override
  Future<String?> open() async {
    final file = await FilePicker.pickFile();
    if (file == null) return null;
    try {
      return utf8.decode(await file.readAsBytes());
    } finally {
      // The picker may keep a readable copy, which must not stay behind.
      await FilePicker.clearTemporaryFiles();
    }
  }
}
