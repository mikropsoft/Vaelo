import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/photo.dart';
import '../icons/icon_view.dart';
import '../l10n/l10n.dart';
import '../providers/providers.dart';
import '../theme/theme.dart';
import '../utils/error_log.dart';
import 'buttons.dart';
import 'fit_text.dart';
import 'overlays.dart';
import 'pressable.dart';

/// Fills its room with a picture.
class PhotoView extends ConsumerWidget {
  const PhotoView(this.photo, {super.key, this.fit = BoxFit.cover, this.whole = false});

  final Photo photo;
  final BoxFit fit;

  /// Keeps every pixel, for looking at it closely.
  final bool whole;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final content = ref.watch(photoProvider(photo));
    final bytes = content.value;
    if (bytes == null) {
      return content.isLoading ? const SizedBox.expand() : const _NoPhoto();
    }
    final ratio = MediaQuery.devicePixelRatioOf(context);
    return LayoutBuilder(
      builder: (context, room) {
        // As many pixels as the screen can show, so that a list of notes
        // does not need the memory of whole photos.
        final shown = room.maxWidth / room.maxHeight > photo.aspect
            ? room.maxWidth
            : room.maxHeight * photo.aspect;
        return Image.memory(
          bytes,
          fit: fit,
          width: room.maxWidth,
          height: room.maxHeight,
          cacheWidth: whole ? null : (shown * ratio).ceil().clamp(1, photo.width),
          gaplessPlayback: true,
          excludeFromSemantics: true,
          errorBuilder: (_, _, _) => const _NoPhoto(),
          frameBuilder: (context, child, frame, atOnce) => atOnce || context.stillMotion
              ? child
              : AnimatedOpacity(
                  opacity: frame == null ? 0 : 1,
                  duration: Motion.quick,
                  child: child,
                ),
        );
      },
    );
  }
}

class _NoPhoto extends StatelessWidget {
  const _NoPhoto();

  @override
  Widget build(BuildContext context) =>
      Center(child: VIconView(VIcon.photo, size: 28, color: context.colors.inkFaint));
}

/// Pictures side by side.
class PhotoRail extends StatelessWidget {
  const PhotoRail({super.key, required this.photos, required this.onOpen});

  final List<Photo> photos;
  final ValueChanged<int> onOpen;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, room) {
      final alone = photos.length == 1;
      final height = alone ? 220.0 : 148.0;
      return SizedBox(
        height: height,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: photos.length,
          separatorBuilder: (_, _) => const SizedBox(width: 10),
          itemBuilder: (context, i) {
            final width = (height * photos[i].aspect).clamp(
              96.0,
              alone ? room.maxWidth : room.maxWidth * 0.8,
            );
            return Pressable(
              key: ValueKey(photos[i].id),
              semanticLabel: context.l10n.notesPhotoOf('${i + 1}', '${photos.length}'),
              radius: 18,
              onTap: () => onOpen(i),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: ColoredBox(
                  color: context.colors.glassStrong,
                  child: SizedBox(width: width, height: height, child: PhotoView(photos[i])),
                ),
              ),
            );
          },
        ),
      );
    },
  );
}

/// Lets the user choose photos for something that holds [most] of them and
/// already [has] some. Says why if there is no room.
Future<List<PhotoDraft>> takePhotos(
  BuildContext context,
  WidgetRef ref, {
  required int has,
  required int most,
}) async {
  final l10n = context.l10n;
  if (has >= most) {
    Toasts.show(context, l10n.photosFull('$most'), icon: VIcon.info);
    return const [];
  }
  FocusScope.of(context).unfocus();
  try {
    return [
      for (final (:content, :width, :height)
          in await ref.read(photoStoreProvider).pick(most: most - has))
        PhotoDraft(content: content, width: width, height: height),
    ];
  } on Object catch (error, stack) {
    errorLog.add(error, stack, during: 'reading photos');
    if (context.mounted) Toasts.show(context, l10n.notesPhotosFailed, icon: VIcon.alert);
    return const [];
  }
}

/// Shows [photos] one at a time on the whole screen. Returns the one that the
/// user wants to delete.
Future<T?> showPhotos<T extends Photo>(BuildContext context, List<T> photos, int first) {
  Toasts.dismiss();
  final still = context.stillMotion;
  return Navigator.of(context, rootNavigator: true).push(
    PageRouteBuilder<T>(
      transitionDuration: still ? Duration.zero : Motion.base,
      reverseTransitionDuration: still ? Duration.zero : Motion.quick,
      pageBuilder: (_, _, _) => PhotoViewer(photos: photos, first: first),
      transitionsBuilder: (_, animation, _, child) =>
          FadeTransition(opacity: animation, child: child),
    ),
  );
}

class PhotoViewer extends StatefulWidget {
  const PhotoViewer({super.key, required this.photos, required this.first});

  final List<Photo> photos;
  final int first;

  @override
  State<PhotoViewer> createState() => _PhotoViewerState();
}

class _PhotoViewerState extends State<PhotoViewer> {
  late final _pages = PageController(initialPage: widget.first);
  late int _index = widget.first;

  /// Whether the photo is larger than the screen. A finger then moves it
  /// instead of going on to the next one.
  bool _close = false;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final media = MediaQuery.of(context);
    final number = l10n.notesPhotoOf('${_index + 1}', '${widget.photos.length}');
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: ColoredBox(
        color: const Color(0xFF000000),
        child: Stack(
          children: [
            PageView.builder(
              controller: _pages,
              physics: _close ? const NeverScrollableScrollPhysics() : null,
              itemCount: widget.photos.length,
              onPageChanged: (index) => setState(() => _index = index),
              itemBuilder: (context, i) => _ZoomPhoto(
                key: ValueKey(widget.photos[i].id),
                photo: widget.photos[i],
                label: l10n.notesPhotoOf('${i + 1}', '${widget.photos.length}'),
                onZoom: (close) {
                  if (close != _close) setState(() => _close = close);
                },
              ),
            ),
            PositionedDirectional(
              top: media.viewPadding.top + 8,
              start: 14,
              end: 14,
              child: Row(
                children: [
                  _ViewerButton(
                    icon: VIcon.close,
                    label: l10n.commonClose,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                  Expanded(
                    child: ExcludeSemantics(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: FitText(
                          widget.photos.length == 1 ? '' : number,
                          textAlign: TextAlign.center,
                          style: context.text.caption.copyWith(color: const Color(0xFFFFFFFF)),
                        ),
                      ),
                    ),
                  ),
                  _ViewerButton(
                    icon: VIcon.trash,
                    label: l10n.commonDelete,
                    onTap: () => Navigator.of(context).pop(widget.photos[_index]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A photo may be bright right where the button is.
class _ViewerButton extends StatelessWidget {
  const _ViewerButton({required this.icon, required this.label, required this.onTap});

  final VIcon icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(color: Color(0x8C000000), shape: BoxShape.circle),
    child: IconOrb(
      icon: icon,
      label: label,
      quiet: true,
      color: const Color(0xFFFFFFFF),
      onTap: onTap,
    ),
  );
}

class _ZoomPhoto extends StatefulWidget {
  const _ZoomPhoto({super.key, required this.photo, required this.label, required this.onZoom});

  final Photo photo;
  final String label;
  final ValueChanged<bool> onZoom;

  @override
  State<_ZoomPhoto> createState() => _ZoomPhotoState();
}

class _ZoomPhotoState extends State<_ZoomPhoto> with SingleTickerProviderStateMixin {
  static const _closer = 2.5;

  final _view = TransformationController();
  late final AnimationController _motion;
  Animatable<Matrix4>? _path;
  Offset _tapped = Offset.zero;

  @override
  void initState() {
    super.initState();
    _motion = AnimationController(vsync: this, duration: Motion.base)
      ..addListener(() => _view.value = _path!.evaluate(_motion));
    _view.addListener(() => widget.onZoom(_view.value.getMaxScaleOnAxis() > 1.01));
  }

  @override
  void dispose() {
    _motion.dispose();
    _view.dispose();
    super.dispose();
  }

  void _toggle() {
    final target = _view.value.getMaxScaleOnAxis() > 1.01
        ? Matrix4.identity()
        : (Matrix4.identity()
            ..translateByDouble(_tapped.dx, _tapped.dy, 0, 1)
            ..scaleByDouble(_closer, _closer, 1, 1)
            ..translateByDouble(-_tapped.dx, -_tapped.dy, 0, 1));
    if (context.stillMotion) {
      _view.value = target;
      return;
    }
    _path = Matrix4Tween(begin: _view.value, end: target).chain(CurveTween(curve: Motion.ease));
    unawaited(_motion.forward(from: 0));
  }

  @override
  Widget build(BuildContext context) => Semantics(
    image: true,
    label: widget.label,
    child: GestureDetector(
      onDoubleTapDown: (details) => _tapped = details.localPosition,
      onDoubleTap: _toggle,
      child: InteractiveViewer(
        transformationController: _view,
        maxScale: 6,
        child: SizedBox.expand(
          child: PhotoView(widget.photo, fit: BoxFit.contain, whole: true),
        ),
      ),
    ),
  );
}
