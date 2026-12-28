import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

import '../icons/icon_view.dart';
import '../l10n/l10n.dart';
import '../theme/theme.dart';
import 'aurora_background.dart';
import 'buttons.dart';
import 'fit_text.dart';
import 'to_top.dart';

/// Side padding that also centers content on wide screens.
double pageGutter(BuildContext context) {
  final room = context.dependOnInheritedWidgetOfExactType<_PageRoom>();
  return room?.gutter ?? _gutterFor(MediaQuery.sizeOf(context).width, wide: false);
}

double _gutterFor(double width, {required bool wide}) =>
    math.max(Space.gutter, (width - (wide ? Space.wideWidth : Space.contentWidth)) / 2);

/// Tells the content of a page how much room it has.
class _PageRoom extends InheritedWidget {
  const _PageRoom({required this.gutter, required this.wide, required super.child});

  final double gutter;

  /// Whether cards may stand side by side.
  final bool wide;

  @override
  bool updateShouldNotify(_PageRoom old) => old.gutter != gutter || old.wide != wide;
}

/// Whether the page around [context] puts its cards side by side.
bool hasColumns(BuildContext context) =>
    context.dependOnInheritedWidgetOfExactType<_PageRoom>()?.wide ?? false;

/// Room a tab leaves for the floating navigation.
double dockClearance(BuildContext context) => MediaQuery.viewPaddingOf(context).bottom + 112;

/// The frame of every screen: a title that shrinks into a frosted bar while
/// the content scrolls underneath.
class VPage extends StatelessWidget {
  const VPage({
    super.key,
    required this.title,
    this.actions = const [],
    required this.slivers,
    this.isTab = false,
    this.wide = false,
    this.footer,
    this.controller,
    this.onBack,
  });

  static const _footerRoom = 54.0 + 24 + 22;

  final String title;
  final List<Widget> actions;
  final List<Widget> slivers;

  /// Tabs sit on the shared background and have no back button.
  final bool isTab;

  /// Takes more room on a large screen, for a page made of [PageCards] or a
  /// [PageSplit].
  final bool wide;

  /// A button row pinned to the bottom, above the keyboard.
  final Widget? footer;
  final ScrollController? controller;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final spread = wide && width >= Space.wideFrom;
    return _PageRoom(
      gutter: _gutterFor(width, wide: spread),
      wide: spread,
      child: Builder(builder: _frame),
    );
  }

  Widget _frame(BuildContext context) {
    final media = MediaQuery.of(context);
    final keyboard = media.viewInsets.bottom;
    final bottom = isTab
        ? math.max(dockClearance(context), keyboard + 24)
        : math.max(media.viewPadding.bottom, keyboard) + (footer == null ? 32 : _footerRoom);

    final scroll = CustomScrollView(
      controller: controller,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
      slivers: [
        SliverPersistentHeader(
          pinned: true,
          delegate: _HeaderDelegate(
            title: title,
            actions: actions,
            line: media.textScaler.scale(1) * context.text.leading(1.12),
            top: media.viewPadding.top,
            gutter: pageGutter(context),
            showBack: !isTab,
            onBack: onBack,
          ),
        ),
        ...slivers,
        SliverToBoxAdapter(child: SizedBox(height: bottom)),
      ],
    );

    if (isTab) return ToTop(controller: controller, child: scroll);
    return Stack(
      children: [
        const Positioned.fill(child: AuroraBackground()),
        Positioned.fill(child: scroll),
        if (footer != null)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _Frost(
              edge: _FrostEdge.top,
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  pageGutter(context),
                  12,
                  pageGutter(context),
                  12 + math.max(media.viewPadding.bottom, keyboard),
                ),
                child: footer,
              ),
            ),
          ),
      ],
    );
  }
}

enum _FrostEdge { top, bottom }

/// The frosted bars that content slides under.
class _Frost extends StatelessWidget {
  const _Frost({required this.edge, this.strength = 1, required this.child});

  final _FrostEdge edge;
  final double strength;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final line = BorderSide(
      color: colors.hairline.withValues(alpha: colors.hairline.a * strength),
    );
    final bar = DecoratedBox(
      decoration: BoxDecoration(
        color: colors.base.withValues(alpha: (context.reducedEffects ? 0.94 : 0.52) * strength),
        border: edge == _FrostEdge.top ? Border(top: line) : Border(bottom: line),
      ),
      child: child,
    );
    if (strength <= 0.02 || context.reducedEffects) return bar;
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20 * strength, sigmaY: 20 * strength),
        child: bar,
      ),
    );
  }
}

class _HeaderDelegate extends SliverPersistentHeaderDelegate {
  const _HeaderDelegate({
    required this.title,
    required this.actions,
    required this.line,
    required this.top,
    required this.gutter,
    required this.showBack,
    required this.onBack,
  });

  final String title;
  final List<Widget> actions;

  /// How high the title is for each unit of its size.
  final double line;
  final double top;
  final double gutter;
  final bool showBack;
  final VoidCallback? onBack;

  static const _bar = 62.0;
  static const _closedSize = 20.0;
  static const _openSize = 32.0;

  @override
  double get minExtent => top + _bar;

  @override
  double get maxExtent => top + (showBack ? 86 : 42) + _openSize * line;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final range = maxExtent - minExtent;
    final t = (shrinkOffset / range).clamp(0, 1).toDouble();
    final frost = Curves.easeIn.transform(t);
    final height = math.max(minExtent, maxExtent - shrinkOffset);
    final actionsWidth = actions.isEmpty ? 0.0 : actions.length * 54.0;

    final openStart = gutter;
    final closedStart = showBack ? gutter + 58 : gutter;
    final openTop = top + (showBack ? 70 : 18);
    final closedTop = top + (_bar - _closedSize * line) / 2;
    final size = lerpDouble(_openSize, _closedSize, t)!;
    final sideBySide = !showBack || t > 0.5;

    return SizedBox(
      height: height,
      child: Stack(
        children: [
          Positioned.fill(
            child: _Frost(
              edge: _FrostEdge.bottom,
              strength: frost,
              child: const SizedBox.expand(),
            ),
          ),
          PositionedDirectional(
            start: lerpDouble(openStart, closedStart, t),
            end: gutter + (sideBySide ? actionsWidth : 0),
            top: lerpDouble(openTop, closedTop, t),
            child: Semantics(
              header: true,
              child: FitText(
                title,
                smallest: 11,
                style: context.text.display.copyWith(
                  fontSize: size,
                  letterSpacing: context.text.tracking(lerpDouble(-1.1, -0.35, t)!),
                ),
              ),
            ),
          ),
          if (showBack)
            PositionedDirectional(
              start: gutter - 2,
              top: top + 8,
              child: IconOrb(
                icon: VIcon.back,
                label: context.l10n.commonBack,
                onTap: onBack ?? () => Navigator.of(context).maybePop(),
              ),
            ),
          if (actions.isNotEmpty)
            PositionedDirectional(
              end: gutter - 2,
              top: top + (showBack ? 8 : lerpDouble(14, 8, t)!),
              child: Row(
                children: [
                  for (final (index, action) in actions.indexed) ...[
                    if (index > 0) const SizedBox(width: 8),
                    action,
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(_HeaderDelegate old) =>
      old.title != title ||
      old.actions != actions ||
      old.line != line ||
      old.top != top ||
      old.gutter != gutter ||
      old.showBack != showBack ||
      old.onBack != onBack;
}

/// A sliver holding one box with the page's side padding.
class PageBox extends StatelessWidget {
  const PageBox({
    super.key,
    required this.child,
    this.top = 0,
    this.bottom = 0,
    this.slim = false,
  });

  final Widget child;
  final double top;
  final double bottom;

  /// Stays as narrow as on any other page if the page is a wide one.
  final bool slim;

  @override
  Widget build(BuildContext context) {
    final gutter = slim && hasColumns(context)
        ? _gutterFor(MediaQuery.sizeOf(context).width, wide: false)
        : pageGutter(context);
    return SliverPadding(
      padding: EdgeInsetsDirectional.fromSTEB(gutter, top, gutter, bottom),
      // Its own layer, so that scrolling moves the picture instead of
      // painting every box of the page again.
      sliver: SliverToBoxAdapter(child: RepaintBoundary(child: child)),
    );
  }
}

/// Cards below each other, or in two columns where there is room for it.
class PageCards extends StatelessWidget {
  const PageCards({super.key, this.top = 14, this.gap = 14, required this.children});

  final double top;
  final double gap;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => hasColumns(context)
      ? PageBox(
          top: top,
          child: _Columns(
            gap: gap,
            textDirection: Directionality.of(context),
            children: children,
          ),
        )
      : SliverMainAxisGroup(
          slivers: [
            for (final (i, child) in children.indexed)
              PageBox(key: child.key, top: i == 0 ? top : gap, child: child),
          ],
        );
}

/// [end] below [start], or beside it where there is room for it. [last] comes
/// after both, or fills up the side of [start].
class PageSplit extends StatelessWidget {
  const PageSplit({super.key, required this.start, required this.end, this.last = const []});

  final Widget start;
  final List<Widget> end;
  final List<Widget> last;

  @override
  Widget build(BuildContext context) {
    if (!hasColumns(context)) {
      return SliverMainAxisGroup(slivers: [start, ...end, ...last]);
    }
    Widget half(EdgeInsetsGeometry padding, Widget sliver) => SliverPadding(
      padding: padding,
      sliver: _PageRoom(gutter: 0, wide: false, child: sliver),
    );
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: pageGutter(context)),
      sliver: SliverCrossAxisGroup(
        slivers: [
          half(
            const EdgeInsetsDirectional.only(end: 10),
            SliverMainAxisGroup(slivers: [start, ...last]),
          ),
          half(const EdgeInsetsDirectional.only(start: 10), SliverMainAxisGroup(slivers: end)),
        ],
      ),
    );
  }
}

/// Puts every child below the column that is the shorter one so far.
class _Columns extends MultiChildRenderObjectWidget {
  const _Columns({required this.gap, required this.textDirection, required super.children});

  /// Between two children in the same column.
  final double gap;
  final TextDirection textDirection;

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderColumns(gap, textDirection);

  @override
  void updateRenderObject(BuildContext context, _RenderColumns renderObject) => renderObject
    ..gap = gap
    ..textDirection = textDirection;
}

class _ColumnsData extends ContainerBoxParentData<RenderBox> {}

class _RenderColumns extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _ColumnsData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _ColumnsData> {
  _RenderColumns(this._gap, this._textDirection);

  static const _between = 14.0;

  double _gap;
  set gap(double value) {
    if (_gap == value) return;
    _gap = value;
    markNeedsLayout();
  }

  TextDirection _textDirection;
  set textDirection(TextDirection value) {
    if (_textDirection == value) return;
    _textDirection = value;
    markNeedsLayout();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _ColumnsData) child.parentData = _ColumnsData();
  }

  @override
  void performLayout() {
    final width = (constraints.maxWidth - _between) / 2;
    final heights = [0.0, 0.0];
    for (var child = firstChild; child != null; child = childAfter(child)) {
      child.layout(BoxConstraints.tightFor(width: width), parentUsesSize: true);
      final column = heights[0] <= heights[1] ? 0 : 1;
      final atLeft = (column == 0) == (_textDirection == TextDirection.ltr);
      final top = heights[column] == 0 ? 0.0 : heights[column] + _gap;
      (child.parentData! as _ColumnsData).offset = Offset(atLeft ? 0 : width + _between, top);
      heights[column] = top + child.size.height;
    }
    size = constraints.constrain(Size(constraints.maxWidth, math.max(heights[0], heights[1])));
  }

  @override
  void paint(PaintingContext context, Offset offset) => defaultPaint(context, offset);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.trailing, this.top = 26});

  final String title;
  final Widget? trailing;
  final double top;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.only(
      // A link brings room of its own.
      top: trailing is LinkAction ? top - 4 : top,
      bottom: trailing is LinkAction ? 6 : 10,
      start: 2,
    ),
    child: SplitRow(
      minHeight: 28,
      start: Semantics(
        header: true,
        child: FitText(title, maxLines: null, style: context.text.heading),
      ),
      end: trailing,
    ),
  );
}
