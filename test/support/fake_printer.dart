import 'dart:typed_data';

import 'package:vaelo/features/export/data/paper_printer.dart';
import 'package:vaelo/features/export/domain/paper.dart';

/// Remembers what would have been drawn.
class FakePaperPrinter implements PaperPrinter {
  List<PaperBlock> printed = const [];
  bool? rightToLeft;

  @override
  Future<Uint8List> pdf(List<PaperBlock> blocks, {required bool rightToLeft}) async {
    printed = blocks;
    this.rightToLeft = rightToLeft;
    return Uint8List.fromList([37, 80, 68, 70]);
  }
}
