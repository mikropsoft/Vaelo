import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/files/folder_store.dart';

/// How a backup travels to Android, which has little room for one message.
void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('vaelo/folder');
  final calls = <String>[];
  final sizes = <int>[];
  final written = BytesBuilder();
  var full = false;

  setUp(() {
    calls.clear();
    sizes.clear();
    written.clear();
    full = false;
    binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      if (call.method == 'append') {
        if (full && sizes.isNotEmpty) throw PlatformException(code: 'folder');
        final slice = call.arguments as Uint8List;
        sizes.add(slice.length);
        written.add(slice);
      }
      return null;
    });
  });

  Future<void> write(Uint8List content) => const AndroidFolderStore().write(
    'content://Copies',
    'a.json',
    content,
    mimeType: 'application/json',
  );

  test('a large backup goes in slices', () async {
    final content = Uint8List.fromList([for (var i = 0; i < 5000000; i++) i % 251]);
    await write(content);
    expect(sizes, everyElement(lessThanOrEqualTo(2 << 20)));
    expect(calls, ['begin', 'append', 'append', 'append', 'finish']);
    expect(written.takeBytes(), content);
  });

  test('half a backup is taken back', () async {
    full = true;
    await expectLater(write(Uint8List(5000000)), throwsA(isA<PlatformException>()));
    expect(calls, ['begin', 'append', 'append', 'cancel']);
  });
}
