import 'dart:convert';
import 'dart:io' show gzip;
import 'dart:typed_data';

import '../domain/failures.dart';

/// More than the text of a backup with thousands of photos. A small file can
/// claim to be any size, and one without a limit would fill the memory.
const mostUnpacked = 768 << 20;

Uint8List packText(String text) => Uint8List.fromList(gzip.encode(utf8.encode(text)));

/// Undoes what gzip has done, up to a size of [most].
Uint8List unpack(List<int> packed, {int most = mostUnpacked}) {
  const slice = 64 << 10;
  final content = ByteCollector(most: most);
  final input = gzip.decoder.startChunkedConversion(content);
  for (var from = 0; from < packed.length; from += slice) {
    final to = from + slice;
    input.add(packed.sublist(from, to > packed.length ? packed.length : to));
  }
  input.close();
  return content.take();
}

/// Holds what comes out of a conversion.
class ByteCollector extends ByteConversionSinkBase {
  ByteCollector({this.most});

  final int? most;
  final _content = BytesBuilder(copy: false);

  @override
  void add(List<int> chunk) {
    _content.add(chunk);
    if (_content.length > (most ?? _content.length)) {
      throw const BackupFailure(BackupProblem.tooLarge);
    }
  }

  @override
  void close() {}

  Uint8List take() => _content.takeBytes();
}
