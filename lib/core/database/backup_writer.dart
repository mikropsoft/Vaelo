import 'dart:async';
import 'dart:convert';
import 'dart:io' show gzip;
import 'dart:isolate';
import 'dart:typed_data';

import '../utils/packing.dart';

/// A backup as it goes into a file. Its [mark] only changes with the content.
typedef BackupFile = ({Uint8List bytes, String mark});

typedef _Piece = ({String text, bool counts});

/// Puts a file together from pieces of text, which never exist as a whole. A
/// large one is worked on in an isolate of its own, piece by piece.
class BackupWriter {
  BackupWriter({required this.packed});

  /// Whether the file is made smaller.
  final bool packed;

  static const _large = 512 * 1024;

  final _waiting = <_Piece>[];
  int _size = 0;
  _Helper? _helper;

  /// Text that does not [counts] leaves the mark as it is.
  Future<void> add(String text, {bool counts = true}) async {
    _waiting.add((text: text, counts: counts));
    _size += text.length;
    if (_size < _large) return;
    final helper = _helper ??= await _Helper.start(packed: packed);
    await helper.take([..._waiting]);
    _waiting.clear();
    _size = 0;
  }

  Future<BackupFile> close() async {
    if (_helper case final helper?) return helper.finish([..._waiting]);
    final file = _Assembly(packed: packed);
    _waiting.forEach(file.add);
    return file.finish();
  }

  void cancel() => _helper?.stop();
}

class _Assembly {
  _Assembly({required bool packed}) {
    _input = packed ? gzip.encoder.startChunkedConversion(_content) : _content;
  }

  final _content = ByteCollector();
  late final ByteConversionSink _input;

  /// FNV-1a with 64 bits.
  int _mark = 0xcbf29ce484222325;

  void add(_Piece piece) {
    final bytes = utf8.encode(piece.text);
    if (piece.counts) {
      var mark = _mark;
      for (final byte in bytes) {
        mark = (mark ^ byte) * 0x100000001b3;
      }
      _mark = mark;
    }
    _input.add(bytes);
  }

  BackupFile finish() {
    _input.close();
    return (bytes: _content.take(), mark: _mark.toRadixString(16));
  }
}

/// The other isolate. It takes a few pieces at a time and says when it is ready
/// for more, so that they never pile up.
class _Helper {
  _Helper._(this._isolate, this._answers, this._port);

  static Future<_Helper> start({required bool packed}) async {
    final port = ReceivePort();
    final answers = StreamIterator<Object?>(port);
    final isolate = await Isolate.spawn(_run, (port.sendPort, packed), onError: port.sendPort);
    final helper = _Helper._(isolate, answers, port);
    helper._pieces = await helper._answer() as SendPort;
    return helper;
  }

  final Isolate _isolate;
  final StreamIterator<Object?> _answers;
  final ReceivePort _port;
  late final SendPort _pieces;

  static Future<void> _run((SendPort, bool) start) async {
    final (answers, packed) = start;
    final port = ReceivePort();
    answers.send(port.sendPort);
    final file = _Assembly(packed: packed);
    await for (final message in port) {
      final (pieces, last) = message as (List<_Piece>, bool);
      pieces.forEach(file.add);
      if (last) Isolate.exit(answers, file.finish());
      answers.send(null);
    }
  }

  Future<Object?> _answer() async {
    await _answers.moveNext();
    if (_answers.current case [final Object error, final stack]) {
      stop();
      throw RemoteError('$error', '$stack');
    }
    return _answers.current;
  }

  Future<void> take(List<_Piece> pieces) async {
    _pieces.send((pieces, false));
    await _answer();
  }

  Future<BackupFile> finish(List<_Piece> pieces) async {
    _pieces.send((pieces, true));
    final file = await _answer() as BackupFile;
    _port.close();
    return file;
  }

  void stop() {
    _port.close();
    _isolate.kill(priority: Isolate.immediate);
  }
}
