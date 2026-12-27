import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';

/// Lets the user choose where a file goes to or comes from. Kept behind an
/// interface so flows around it can be tested.
abstract interface class FileStore {
  /// Returns false if the user backed out.
  Future<bool> save(String name, Uint8List content, {required String mimeType});

  /// Returns null if the user backed out.
  Future<Uint8List?> open();
}

class SystemFileStore implements FileStore {
  const SystemFileStore();

  @override
  Future<bool> save(String name, Uint8List content, {required String mimeType}) async {
    // In slices, as a backup with many photos would be too much at once.
    final target = await FilePicker.saveFileFromStream(
      fileName: name,
      data: Stream.value(content),
      mimeType: mimeType,
    );
    return target != null;
  }

  @override
  Future<Uint8List?> open() async {
    final file = await FilePicker.pickFile();
    if (file == null) return null;
    try {
      return await file.readAsBytes();
    } finally {
      // The picker may keep a readable copy, which must not stay behind.
      await FilePicker.clearTemporaryFiles();
    }
  }
}
