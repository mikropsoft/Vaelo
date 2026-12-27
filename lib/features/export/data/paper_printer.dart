import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/paper.dart';

/// Turns text into a PDF. Android does the drawing, as it brings the letters
/// of every language. PaperPrinter.kt answers.
abstract interface class PaperPrinter {
  /// [photos] holds what the pictures in [blocks] show.
  Future<Uint8List> pdf(
    List<PaperBlock> blocks, {
    required bool rightToLeft,
    Map<int, Uint8List> photos = const {},
  });
}

class AndroidPaperPrinter implements PaperPrinter {
  const AndroidPaperPrinter();

  static const _channel = MethodChannel('vaelo/paper');

  @override
  Future<Uint8List> pdf(
    List<PaperBlock> blocks, {
    required bool rightToLeft,
    Map<int, Uint8List> photos = const {},
  }) async {
    final file = await _channel.invokeMethod<Uint8List>('pdf', {
      'blocks': [
        for (final block in blocks)
          if (block.photoId == null)
            block.toMap()
          else if (photos[block.photoId] case final photo?)
            {'photo': photo},
      ],
      'rightToLeft': rightToLeft,
    });
    return file!;
  }
}

final paperPrinterProvider = Provider<PaperPrinter>((ref) => const AndroidPaperPrinter());
