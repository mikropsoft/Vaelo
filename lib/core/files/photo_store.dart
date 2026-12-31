import 'package:flutter/services.dart';

/// A photo the user has chosen, already made smaller.
typedef PickedPhoto = ({Uint8List content, int width, int height});

/// Reads what PhotoPacker.kt has made.
PickedPhoto pickedPhoto(Map<Object?, Object?> photo) => (
  content: photo['content']! as Uint8List,
  width: photo['width']! as int,
  height: photo['height']! as int,
);

/// Lets the user choose photos. Kept behind an interface so everything around
/// it can be tested. PhotoPicker.kt answers.
abstract interface class PhotoStore {
  /// At most [most] photos, and none if the user backed out.
  Future<List<PickedPhoto>> pick({required int most});
}

class AndroidPhotoStore implements PhotoStore {
  const AndroidPhotoStore();

  static const _channel = MethodChannel('vaelo/photos');

  @override
  Future<List<PickedPhoto>> pick({required int most}) async {
    final photos = await _channel.invokeListMethod<Map<Object?, Object?>>('pick', most);
    return [for (final photo in photos ?? const <Map<Object?, Object?>>[]) pickedPhoto(photo)];
  }
}
