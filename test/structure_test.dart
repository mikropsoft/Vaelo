import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The rules of the README about who may know whom.
void main() {
  final sources = <String, String>{
    for (final file in Directory('lib').listSync(recursive: true).whereType<File>())
      if (file.path.endsWith('.dart')) file.path.replaceAll(r'\', '/'): file.readAsStringSync(),
  };

  /// The files below [folder] that import something that matches [forbidden].
  List<String> breaking(Pattern folder, RegExp forbidden) => [
    for (final MapEntry(key: path, value: source) in sources.entries)
      if (path.contains(folder) &&
          source
              .split('\n')
              .any((line) => line.startsWith('import ') && forbidden.hasMatch(line)))
        path,
  ];

  test('the rules know nothing of the database and the screens', () {
    expect(
      breaking('/domain/', RegExp('package:flutter|package:drift|/data/|/presentation/|/app/')),
      isEmpty,
    );
  });

  test('storage and the shared parts know nothing of the pages', () {
    expect(breaking('/data/', RegExp('/presentation/|/app/')), isEmpty);
    expect(breaking('lib/core/', RegExp('/presentation/|/app/')), isEmpty);
  });

  test('only the providers know how the features store something', () {
    expect(breaking('lib/core/', RegExp('features/.*/data/')), [
      'lib/core/providers/providers.dart',
    ]);
  });

  test('keys are never thrown away because they cannot be read today', () {
    final storages = {
      for (final MapEntry(key: path, value: source) in sources.entries)
        if (RegExp(r'FlutterSecureStorage\(').hasMatch(source)) path: source,
    };
    expect(storages.keys, ['lib/core/database/key_store.dart']);
    expect(
      RegExp(r'FlutterSecureStorage\(').allMatches(storages.values.single).length,
      RegExp('resetOnError: false').allMatches(storages.values.single).length,
    );
  });
}
