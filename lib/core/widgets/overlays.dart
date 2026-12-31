import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../icons/icon_view.dart';
import '../l10n/l10n.dart';
import '../theme/theme.dart';
import 'buttons.dart';
import 'curved.dart';
import 'fit_text.dart';
import 'glass.dart';
import 'pressable.dart';

/// Opens [builder] in a glass sheet that slides up from the bottom.
Future<T?> showVSheet<T>(BuildContext context, {required WidgetBuilder builder}) {
  // A message would lie on top of it.
  Toasts.dismiss();
  return Navigator.of(context, rootNavigator: true).push(
    _SheetRoute<T>(
      builder: builder,
      barrierLabel: context.l10n.commonClose,
      still: context.stillMotion,
    ),
  );
}

class _SheetRoute<T> extends PopupRoute<T> {
  _SheetRoute({required this.builder, required this.barrierLabel, required this.still});

  final WidgetBuilder builder;
  final bool still;

  @override
  final String barrierLabel;

  @override
  Color get barrierColor => const Color(0x80060709);

  @override
  bool get barrierDismissible => true;

  @override
  Duration get transitionDuration => still ? Duration.zero : const Duration(milliseconds: 420);

  @override
  Duration get reverseTransitionDuration =>
      still ? Duration.zero : const Duration(milliseconds: 240);

  /// How far a finger has pulled the sheet down, as a share of its height.
  late final AnimationController _pulled;

  @override
  void install() {
    super.install();
    _pulled = AnimationController(vsync: navigator!, duration: Motion.base);
  }

  @override
  void dispose() {
    _pulled.dispose();
    super.dispose();
  }

  Future<void> _letGo({required double velocity}) async {
    if (velocity > 650 || _pulled.value > 0.38) await navigator?.maybePop();
    // Still here: it was not pulled far enough, or the form asks first.
    if (!isActive || _pulled.value == 0) return;
    still ? _pulled.value = 0 : unawaited(_pulled.animateBack(0, curve: Motion.ease));
  }

  @override
  Widget buildPage(BuildContext context, Animation<double> animation, Animation<double> _) =>
      _SheetScope(
        route: this,
        child: Builder(builder: builder),
      );

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => Curved(
    parent: animation,
    curve: Motion.ease,
    reverseCurve: Curves.easeIn,
    builder: (rise) => SlideTransition(
      position: Tween(begin: const Offset(0, 1), end: Offset.zero).animate(rise),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: SlideTransition(position: _pulled.drive(_pull), child: child),
      ),
    ),
  );
}

final _pull = Tween(begin: Offset.zero, end: const Offset(0, 1));

class _SheetScope extends InheritedWidget {
  const _SheetScope({required this.route, required super.child});
  final _SheetRoute<dynamic> route;

  static _SheetRoute<dynamic>? of(BuildContext context) =>
      context.getInheritedWidgetOfExactType<_SheetScope>()?.route;

  @override
  bool updateShouldNotify(_SheetScope oldWidget) => oldWidget.route != route;
}

/// The frame of a bottom sheet: handle, title, scrolling body, pinned footer.
class VSheet extends StatelessWidget {
  const VSheet({
    super.key,
    this.title,
    this.trailing,
    required this.child,
    this.footer,
    this.scrollable = true,
  });

  final String? title;
  final Widget? trailing;
  final Widget child;
  final Widget? footer;
  final bool scrollable;

  void _drag(BuildContext context, DragUpdateDetails details) {
    final route = _SheetScope.of(context);
    final height = context.size?.height;
    if (route == null || height == null || height == 0) return;
    route._pulled.value += details.primaryDelta! / height;
  }

  void _release(BuildContext context, DragEndDetails details) =>
      _SheetScope.of(context)?._letGo(velocity: details.primaryVelocity ?? 0);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final media = MediaQuery.of(context);
    // An open keyboard already covers the bar at the bottom of the screen.
    final keyboard = media.viewInsets.bottom;
    final bar = media.viewPadding.bottom;
    const shape = BorderRadius.vertical(top: Radius.circular(Corner.sheet));

    Widget body = Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        Space.gutter,
        4,
        Space.gutter,
        footer == null ? 24 + math.max(bar, keyboard) : 20,
      ),
      child: child,
    );
    if (scrollable) body = SingleChildScrollView(child: body);

    Widget sheet = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: shape,
        color: context.reducedEffects ? colors.sheet.withValues(alpha: 1) : colors.sheet,
        border: Border(top: BorderSide(color: colors.edge)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onVerticalDragUpdate: (d) => _drag(context, d),
            onVerticalDragEnd: (d) => _release(context, d),
            onVerticalDragCancel: () => _SheetScope.of(context)?._letGo(velocity: 0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 10, bottom: 10),
                  child: Container(
                    width: 40,
                    height: 4.5,
                    decoration: BoxDecoration(
                      color: colors.ink.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
                if (title != null)
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      Space.gutter,
                      4,
                      Space.gutter,
                      14,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Semantics(
                            header: true,
                            child: FitText(
                              title!,
                              maxLines: null,
                              style: context.text.title.copyWith(fontSize: 22),
                            ),
                          ),
                        ),
                        ?trailing,
                      ],
                    ),
                  ),
              ],
            ),
          ),
          Flexible(child: body),
          if (footer != null)
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                Space.gutter,
                8,
                Space.gutter,
                math.max(16 + bar, 8 + keyboard),
              ),
              child: footer,
            ),
        ],
      ),
    );
    if (!context.reducedEffects) {
      sheet = BackdropFilter(filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30), child: sheet);
    }
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: media.size.height - media.viewPadding.top - 24,
        maxWidth: Space.contentWidth,
      ),
      child: ClipRRect(borderRadius: shape, child: sheet),
    );
  }
}

final _grow = Tween(begin: 0.92, end: 1.0).chain(CurveTween(curve: Motion.ease));

/// Asks before something is lost. Returns true only if the user confirms.
Future<bool> confirmAction(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  VIcon icon = VIcon.trash,
  bool destructive = true,
}) async {
  final result = await showGeneralDialog<bool>(
    context: context,
    barrierDismissible: true,
    barrierLabel: context.l10n.commonClose,
    barrierColor: const Color(0x99060709),
    transitionDuration: Motion.base,
    transitionBuilder: (context, animation, _, child) => FadeTransition(
      opacity: animation,
      child: ScaleTransition(scale: animation.drive(_grow), child: child),
    ),
    pageBuilder: (context, _, _) {
      final colors = context.colors;
      final tone = destructive ? colors.danger : colors.accent;
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: GlassPanel(
              blur: true,
              fill: colors.sheet,
              radius: 32,
              padding: const EdgeInsetsDirectional.fromSTEB(24, 26, 24, 20),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconBadge(icon: icon, color: tone, size: 56),
                    const SizedBox(height: 16),
                    FitText(
                      title,
                      maxLines: null,
                      textAlign: TextAlign.center,
                      style: context.text.heading,
                    ),
                    const SizedBox(height: 8),
                    FitText(
                      message,
                      maxLines: null,
                      textAlign: TextAlign.center,
                      style: context.text.bodySoft,
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Expanded(
                          child: VButton(
                            label: context.l10n.commonCancel,
                            kind: ButtonKind.glass,
                            expand: true,
                            onTap: () => Navigator.of(context).pop(false),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: VButton(
                            label: confirmLabel,
                            kind: destructive ? ButtonKind.danger : ButtonKind.primary,
                            expand: true,
                            onTap: () => Navigator.of(context).pop(true),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
  return result ?? false;
}

/// An icon resting on a tinted disc.
class IconBadge extends StatelessWidget {
  const IconBadge({
    super.key,
    required this.icon,
    required this.color,
    this.size = 44,
    this.ink,
  });

  final VIcon icon;
  final Color color;
  final double size;
  final Color? ink;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(size * 0.36),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [color.withValues(alpha: 0.34), color.withValues(alpha: 0.14)],
      ),
      border: Border.all(color: color.withValues(alpha: 0.28)),
    ),
    child: Center(
      child: VIconView(icon, size: size * 0.5, color: ink ?? context.colors.ink),
    ),
  );
}

/// Short messages above the navigation, optionally with an undo.
abstract final class Toasts {
  static OverlayEntry? _entry;
  static Timer? _timer;

  static void show(
    BuildContext context,
    String message, {
    VIcon icon = VIcon.check,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    final overlay = Navigator.of(context, rootNavigator: true).overlay;
    if (overlay == null) return;
    dismiss();
    HapticFeedback.lightImpact();
    final entry = OverlayEntry(
      builder: (context) => _Toast(
        message: message,
        icon: icon,
        actionLabel: actionLabel,
        onAction: onAction == null
            ? null
            : () {
                dismiss();
                onAction();
              },
      ),
    );
    _entry = entry;
    overlay.insert(entry);
    _timer = Timer(_timeFor(context, message, canAct: onAction != null), dismiss);
  }

  /// Something that can be undone stays longer. People who use a screen reader
  /// or a switch need time to get there, so for them it is much longer.
  static Duration _timeFor(BuildContext context, String message, {required bool canAct}) {
    final slow = MediaQuery.accessibleNavigationOf(context);
    if (canAct) return Duration(seconds: slow ? 60 : 8);
    // A line takes a moment to read, a longer one takes more.
    final reading = 2600 + 30 * math.max<int>(0, message.length - 40);
    return Duration(milliseconds: slow ? 2 * reading : reading);
  }

  static void dismiss() {
    _timer?.cancel();
    _timer = null;
    final entry = _entry;
    _entry = null;
    if (entry != null && entry.mounted) entry.remove();
  }
}

class _Toast extends StatelessWidget {
  const _Toast({
    required this.message,
    required this.icon,
    required this.actionLabel,
    required this.onAction,
  });

  final String message;
  final VIcon icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final media = MediaQuery.of(context);
    final keyboard = media.viewInsets.bottom;
    // Large words need the whole width.
    final below = media.textScaler.scale(10) > 13;
    final content = [
      Flexible(
        flex: below ? 0 : 1,
        child: Padding(
          padding: EdgeInsets.only(top: below && onAction != null ? 10 : 0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              VIconView(icon, size: 20, color: colors.accent),
              const SizedBox(width: 11),
              Flexible(child: FitText(message, maxLines: null, style: context.text.label)),
            ],
          ),
        ),
      ),
      if (onAction != null)
        Pressable(
          onTap: onAction,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(18, 14, 4, 14),
            child: Text(actionLabel!, style: context.text.label.copyWith(color: colors.accent)),
          ),
        ),
    ];
    return Positioned(
      left: Space.gutter,
      right: Space.gutter,
      bottom: keyboard > 0 ? keyboard + 16 : media.viewPadding.bottom + 104,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: context.stillMotion ? Duration.zero : Motion.base,
        curve: Motion.ease,
        builder: (context, t, child) => Opacity(
          opacity: t,
          child: Transform.translate(offset: Offset(0, 24 * (1 - t)), child: child),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Semantics(
              liveRegion: true,
              onDismiss: Toasts.dismiss,
              child: GlassPanel(
                blur: true,
                fill: colors.sheet,
                radius: 24,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 44),
                  child: Flex(
                    direction: below ? Axis.vertical : Axis.horizontal,
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: below && onAction != null
                        ? CrossAxisAlignment.end
                        : CrossAxisAlignment.center,
                    children: content,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
