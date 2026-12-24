import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/widgets.dart';

import '../icons/icon_view.dart';
import '../l10n/l10n.dart';
import '../theme/theme.dart';
import 'aurora_background.dart';
import 'buttons.dart';
import 'fit_text.dart';

/// Side padding that also centers content on wide screens.
double pageGutter(BuildContext context) =>
    math.max(Space.gutter, (MediaQuery.sizeOf(context).width - Space.contentWidth) / 2);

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

  /// A button row pinned to the bottom, above the keyboard.
  final Widget? footer;
  final ScrollController? controller;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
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

    if (isTab) return scroll;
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
    required this.top,
    required this.gutter,
    required this.showBack,
    required this.onBack,
  });

  final String title;
  final List<Widget> actions;
  final double top;
  final double gutter;
  final bool showBack;
  final VoidCallback? onBack;

  static const _bar = 62.0;

  @override
  double get minExtent => top + _bar;

  @override
  double get maxExtent => top + (showBack ? 122 : 78);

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
    const closedSize = 20.0;
    const openSize = 32.0;
    final closedTop = top + (_bar - closedSize * context.text.leading(1.12)) / 2;
    final size = lerpDouble(openSize, closedSize, t)!;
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
      old.top != top ||
      old.gutter != gutter ||
      old.showBack != showBack ||
      old.onBack != onBack;
}

/// A sliver holding one box with the page's side padding.
class PageBox extends StatelessWidget {
  const PageBox({super.key, required this.child, this.top = 0, this.bottom = 0});

  final Widget child;
  final double top;
  final double bottom;

  @override
  Widget build(BuildContext context) {
    final gutter = pageGutter(context);
    return SliverPadding(
      padding: EdgeInsetsDirectional.fromSTEB(gutter, top, gutter, bottom),
      // Its own layer, so that scrolling moves the picture instead of
      // painting every box of the page again.
      sliver: SliverToBoxAdapter(child: RepaintBoundary(child: child)),
    );
  }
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
