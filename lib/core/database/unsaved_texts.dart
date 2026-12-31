import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;

import '../domain/lost_text.dart';
import '../utils/auto_save.dart';
import '../utils/error_log.dart';
import '../utils/packing.dart';
import 'sealed_backup.dart';

/// Looks after words whose page was closed while the database did not take
/// them. It goes on trying as long as the app runs. For the time after that
/// there is a file, encrypted with the key of the database.
class UnsavedTexts {
  UnsavedTexts({required this.folder, required this.key, this.pause = _pause});

  static const _pause = Duration(seconds: 20);

  static const fileName = 'unsaved.bin';

  final Future<Directory> Function() folder;
  final Future<String> Function() key;

  /// How long to wait before trying again.
  final Duration pause;
  Timer? _again;
  final _waiting = <Unsaved>[];

  bool get isEmpty => _waiting.isEmpty;

  Future<void> keep(Unsaved unsaved) async {
    _waiting.add(unsaved);
    _later();
    await _writeFile();
  }

  void _later() {
    _again?.cancel();
    _again = _waiting.isEmpty ? null : Timer(pause, () => unawaited(retry()));
  }

  void close() => _again?.cancel();

  /// Tries to store everything once more. Returns whether nothing is left.
  Future<bool> retry() async {
    for (final unsaved in [..._waiting]) {
      try {
        await unsaved.write();
        _waiting.remove(unsaved);
      } on Object catch (error, stack) {
        errorLog.add(error, stack, during: 'saving a text again');
        _later();
        return false;
      }
    }
    _later();
    await _forgetFile();
    return true;
  }

  /// What was still waiting when the app ended the last time.
  Future<List<LostText>> left() async {
    final file = await _file();
    if (!file.existsSync()) return const [];
    final text = await SealedBackup.open(await file.readAsBytes(), await key(), await folder());
    return [
      for (final item in jsonDecode(utf8.decode(text)) as List<dynamic>)
        LostText.fromJson(item as Map<String, dynamic>),
    ];
  }

  /// Called once [left] has found a new place.
  Future<void> settle() async {
    if (_waiting.isEmpty) await _forgetFile();
  }

  Future<File> _file() async => File(p.join((await folder()).path, fileName));

  Future<void> _forgetFile() async {
    final file = await _file();
    if (file.existsSync()) await file.delete();
  }

  Future<void> _writeFile() async {
    final texts = [
      for (final unsaved in _waiting)
        if (!unsaved.text.isBlank) unsaved.text.toJson(),
    ];
    if (texts.isEmpty) return;
    final content = await SealedBackup.seal(
      packText(jsonEncode(texts)),
      await key(),
      await folder(),
    );
    await (await _file()).writeAsBytes(content, flush: true);
  }
}
