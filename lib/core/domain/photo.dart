import 'dart:typed_data';

/// A picture inside a note or an entry. What it shows is loaded on its own,
/// only when it can be seen.
abstract class Photo {
  const Photo({
    required this.id,
    required this.width,
    required this.height,
    required this.sortOrder,
  });

  final int id;
  final int width;
  final int height;
  final int sortOrder;

  double get aspect => width / height;

  @override
  bool operator ==(Object other) =>
      other is Photo && other.runtimeType == runtimeType && other.id == id;

  @override
  int get hashCode => Object.hash(runtimeType, id);
}

/// A picture on its way in, already made smaller.
class PhotoDraft {
  const PhotoDraft({
    required this.content,
    required this.width,
    required this.height,
    this.sortOrder,
  });

  final Uint8List content;
  final int width;
  final int height;

  /// Null for a place at the end.
  final int? sortOrder;
}

/// One that has not been stored yet.
class FreshPhoto extends Photo {
  FreshPhoto(this.draft)
    : super(
        id: --_last,
        width: draft.width,
        height: draft.height,
        sortOrder: draft.sortOrder ?? 0,
      );

  static int _last = 0;

  final PhotoDraft draft;
}
