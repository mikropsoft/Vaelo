import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:vaelo/core/database/unsaved_texts.dart';
import 'package:vaelo/core/domain/lost_text.dart';
import 'package:vaelo/core/utils/auto_save.dart';

void main() {
  late Directory folder;
  setUp(() => folder = Directory.systemTemp.createTempSync('vaelo_unsaved'));
  tearDown(() => folder.deleteSync(recursive: true));

  UnsavedTexts texts() =>
      UnsavedTexts(folder: () async => folder, key: () async => 'a key of the vault');
  File file() => File(p.join(folder.path, UnsavedTexts.fileName));

  test('what cannot be stored survives the end of the app, and only encrypted', () async {
    final unsaved = texts();
    await unsaved.keep((
      write: () => throw StateError('The disk is full'),
      text: const LostText(title: 'Trip', text: 'Pack the blue bag'),
    ));
    expect(await unsaved.retry(), isFalse);
    unsaved.close();
    expect(String.fromCharCodes(file().readAsBytesSync()), isNot(contains('blue bag')));

    final later = texts();
    final left = await later.left();
    expect((left.single.title, left.single.text), ('Trip', 'Pack the blue bag'));
    await later.settle();
    expect(file().existsSync(), isFalse);
    expect(await later.left(), isEmpty);
  });

  test('it is forgotten once the database takes it', () async {
    var works = false;
    final stored = <String>[];
    final unsaved = texts();
    await unsaved.keep((
      write: () async => works ? stored.add('note') : throw StateError('busy'),
      text: const LostText(title: '', text: 'Words'),
    ));
    works = true;
    expect(await unsaved.retry(), isTrue);
    expect(stored, ['note']);
    expect((unsaved.isEmpty, file().existsSync()), (true, false));
  });

  test('it tries again by itself', () async {
    var tries = 0;
    final done = Completer<void>();
    final unsaved = UnsavedTexts(
      folder: () async => folder,
      key: () async => 'a key',
      pause: const Duration(milliseconds: 5),
    );
    await unsaved.keep((
      write: () async => ++tries < 3 ? throw StateError('busy') : done.complete(),
      text: const LostText(title: '', text: ''),
    ));
    await done.future;
    await Future<void>.delayed(const Duration(milliseconds: 30));
    expect((tries, unsaved.isEmpty), (3, true));
  });

  test('a page that is closed hands over what failed', () async {
    final lost = <Unsaved>[];
    final saver = AutoSave(
      capture: () => (
        write: () => throw StateError('broken'),
        text: const LostText(title: 'Diary', text: 'Today'),
      ),
      onChanged: () {},
      onLost: (unsaved) async => lost.add(unsaved),
    )..touch();
    await saver.close();
    expect(lost.single.text.title, 'Diary');
  }, timeout: const Timeout(Duration(seconds: 30)));
}
