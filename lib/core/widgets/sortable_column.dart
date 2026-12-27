import 'dart:math' as math;

import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../icons/icon_view.dart';
import '../l10n/l10n.dart';
import '../theme/theme.dart';
import 'pressable.dart';

/// Rows whose order the user can change by dragging a handle. It takes part in
/// the scrolling of whatever is around it, so it fits into the middle of a form.
class SortableColumn<T extends Object> extends StatefulWidget {
  const SortableColumn({
    super.key,
    required this.items,
    required this.onMove,
    required this.itemBuilder,
  });

  /// Told apart by their identity, so they may look the same.
  final List<T> items;

  /// Has to change [items] right away.
  final void Function(int from, int to) onMove;

  /// Builds a row around the handle it is moved with.
  final Widget Function(BuildContext context, int index, Widget handle) itemBuilder;

  @override
  State<SortableColumn<T>> createState() => _SortableColumnState<T>();
}

class _SortableColumnState<T extends Object> extends State<SortableColumn<T>> {
  final _slots = Map<T, GlobalKey<_SlotState>>.identity();
  T? _dragged;

  /// Where the finger is, and how far below the top of the row it took hold.
  Offset _finger = Offset.zero;
  double _grip = 0;

  /// How far the row has changed its place since the last layout.
  double _ahead = 0;
  EdgeDraggingAutoScroller? _scroller;

  @override
  void dispose() {
    _scroller?.stopAutoScroll();
    super.dispose();
  }

  RenderBox? _boxOf(T item) => _slots[item]?.currentContext?.findRenderObject() as RenderBox?;

  void _start(T item, Offset finger) {
    final box = _boxOf(item);
    if (box == null) return;
    HapticFeedback.mediumImpact();
    _dragged = item;
    _ahead = 0;
    _finger = finger;
    _grip = box.globalToLocal(finger).dy;
    if (Scrollable.maybeOf(context) case final scrollable?) {
      _scroller = EdgeDraggingAutoScroller(
        scrollable,
        onScrollViewScrolled: _follow,
        velocityScalar: 50,
      );
    }
    _slots[item]?.currentState?.lift();
  }

  void _drag(Offset finger) {
    _finger = finger;
    _follow();
  }

  /// Brings the row under the finger, and lets it trade places on the way.
  void _follow() {
    final item = _dragged;
    final own = item == null ? null : _boxOf(item);
    if (item == null || own == null) return;
    var index = widget.items.indexOf(item);
    var shift = own.globalToLocal(_finger).dy - _grip - _ahead;
    while (shift != 0) {
      final next = shift < 0 ? index - 1 : index + 1;
      if (next < 0 || next >= widget.items.length) break;
      final other = widget.items[next];
      final height = _boxOf(other)?.size.height ?? 0;
      if (height == 0 || shift.abs() <= height / 2) break;
      final down = next > index;
      widget.onMove(index, next);
      HapticFeedback.selectionClick();
      _slots[other]?.currentState?.slideFrom(down ? own.size.height : -own.size.height);
      if (_ahead == 0) WidgetsBinding.instance.addPostFrameCallback((_) => _ahead = 0);
      _ahead += down ? height : -height;
      shift += down ? -height : height;
      index = next;
    }
    _slots[item]?.currentState?.shiftTo(shift);
    final top = _finger.dy - _grip;
    _scroller?.startAutoScrollIfNecessary(
      Rect.fromLTWH(_finger.dx, top, 1, math.max(1, own.size.height)),
    );
  }

  void _drop() {
    _scroller?.stopAutoScroll();
    _scroller = null;
    _slots[_dragged]?.currentState?.settle();
    _dragged = null;
  }

  @override
  Widget build(BuildContext context) {
    _slots.removeWhere((item, _) => !widget.items.any((other) => identical(item, other)));
    final words = WidgetsLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, item) in widget.items.indexed)
          _Slot(
            key: _slots[item] ??= GlobalKey(),
            child: widget.itemBuilder(
              context,
              index,
              Semantics(
                container: true,
                label: context.l10n.habitsReorder,
                customSemanticsActions: {
                  if (index > 0)
                    CustomSemanticsAction(label: words.reorderItemUp): () =>
                        widget.onMove(index, index - 1),
                  if (index < widget.items.length - 1)
                    CustomSemanticsAction(label: words.reorderItemDown): () =>
                        widget.onMove(index, index + 1),
                },
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onVerticalDragStart: (details) => _start(item, details.globalPosition),
                  onVerticalDragUpdate: (details) => _drag(details.globalPosition),
                  onVerticalDragEnd: (_) => _drop(),
                  onVerticalDragCancel: _drop,
                  child: SizedBox(
                    width: 36,
                    height: touchSize,
                    child: Center(
                      child: VIconView(VIcon.grip, size: 18, color: context.colors.inkFaint),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// The place of a row, and how far the row is away from it right now.
class _Slot extends StatefulWidget {
  const _Slot({super.key, required this.child});

  final Widget child;

  @override
  State<_Slot> createState() => _SlotState();
}

class _SlotState extends State<_Slot> with SingleTickerProviderStateMixin {
  late final _way = AnimationController(vsync: this, duration: Motion.quick, value: 1);
  double _from = 0;
  bool _lifted = false;

  double get _shift => _from * (1 - Curves.easeOut.transform(_way.value));

  void lift() {
    setState(() => _lifted = true);
    shiftTo(0);
  }

  void shiftTo(double shift) {
    _from = shift;
    _way.stop();
    // Also tells the painter when nothing but the distance has changed.
    if (_way.value == 0) {
      setState(() {});
    } else {
      _way.value = 0;
    }
  }

  void slideFrom(double distance) {
    _from = _shift + distance;
    _way.forward(from: 0);
  }

  void settle() {
    setState(() => _lifted = false);
    slideFrom(0);
  }

  @override
  void dispose() {
    _way.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _way,
    child: widget.child,
    builder: (context, child) => Transform.translate(
      offset: Offset(0, _shift),
      child: Opacity(opacity: _lifted ? 0.8 : 1, child: child),
    ),
  );
}
