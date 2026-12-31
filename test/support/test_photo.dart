import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/files/photo_store.dart';

/// A picture of nothing but [color], as the photo picker would give it.
Future<PickedPhoto> photo(WidgetTester tester, int width, int height, Color color) async {
  final content = await tester.runAsync(() async {
    final recorder = ui.PictureRecorder();
    Canvas(recorder).drawColor(color, BlendMode.src);
    final image = await recorder.endRecording().toImage(width, height);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    return png!.buffer.asUint8List();
  });
  return (content: content!, width: width, height: height);
}
