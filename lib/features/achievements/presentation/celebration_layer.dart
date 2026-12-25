import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/hue.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/entrance.dart';
import '../../../core/widgets/glass.dart';
import '../domain/achievement.dart';
import 'achievement_labels.dart';
import 'badge_medal.dart';
import 'unlock_watcher.dart';

/// Shows earned badges and new levels above whatever is on screen.
class CelebrationLayer extends ConsumerStatefulWidget {
  const CelebrationLayer({super.key, required this.child, required this.onViewAll});

  final Widget child;
  final VoidCallback onViewAll;

  @override
  ConsumerState<CelebrationLayer> createState() => _CelebrationLayerState();
}

class _CelebrationLayerState extends ConsumerState<CelebrationLayer>
    with WidgetsBindingObserver {
  /// Whether the pages below have something to go back to.
  bool _pagesCanPop = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// This lies above the pages, so going back closes it first.
  @override
  Future<bool> didPopRoute() async {
    if (ref.read(celebrationProvider).isEmpty) return false;
    ref.read(celebrationProvider.notifier).next();
    return true;
  }

  /// Android asks the app about the back button only if it wants to be asked.
  void _claimBack(bool open) =>
      NavigationNotification(canHandlePop: open || _pagesCanPop).dispatch(context);

  bool _heardFromPages(NavigationNotification notification) {
    _pagesCanPop = notification.canHandlePop;
    return ref.read(celebrationProvider).isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(celebrationProvider.select((q) => q.isNotEmpty), (_, open) => _claimBack(open));
    final queue = ref.watch(celebrationProvider);
    return Stack(
      children: [
        NotificationListener<NavigationNotification>(
          onNotification: _heardFromPages,
          child: ExcludeSemantics(excluding: queue.isNotEmpty, child: widget.child),
        ),
        Positioned.fill(
          child: AnimatedSwitcher(
            duration: Motion.base,
            child: queue.isEmpty
                ? const SizedBox.shrink()
                : _Celebration(
                    key: ObjectKey(queue.first),
                    celebration: queue.first,
                    onDone: ref.read(celebrationProvider.notifier).next,
                    onViewAll: widget.onViewAll,
                  ),
          ),
        ),
      ],
    );
  }
}

class _Celebration extends StatefulWidget {
  const _Celebration({
    super.key,
    required this.celebration,
    required this.onDone,
    required this.onViewAll,
  });

  final Celebration celebration;
  final VoidCallback onDone;
  final VoidCallback onViewAll;

  @override
  State<_Celebration> createState() => _CelebrationState();
}

class _CelebrationState extends State<_Celebration> with SingleTickerProviderStateMixin {
  late final _burst = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1700),
  );

  @override
  void initState() {
    super.initState();
    HapticFeedback.heavyImpact();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_burst.isDismissed) context.stillMotion ? _burst.value = 1 : _burst.forward();
  }

  @override
  void dispose() {
    _burst.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final (
      Widget emblem,
      String title,
      String message,
      String? extra,
    ) = switch (widget.celebration) {
      BadgeCelebration(badges: [final badge]) => (
        BadgeMedal(badge: badge, earned: true, size: 132),
        badgeText(l10n, badge).name,
        badgeText(l10n, badge).info,
        badge.xp > 0 ? l10n.achReward('${badge.xp}') : null,
      ),
      BadgeCelebration(:final badges) => (
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final badge in badges.take(3))
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: BadgeMedal(badge: badge, earned: true, size: 78),
              ),
          ],
        ),
        l10n.achManyTitle(badges.length),
        l10n.achManyMessage,
        l10n.achReward('${badges.fold(0, (sum, b) => sum + b.xp)}'),
      ),
      LevelCelebration(:final level, :final from) => (
        _LevelSun(level: level),
        l10n.achLevelUpTitle('$level'),
        l10n.achLevelUpMessage,
        // A big reward can skip levels that bring something as well.
        switch ([
          for (final aura in Aura.values)
            if (aura.requiredLevel > from && aura.requiredLevel <= level) auraLabel(l10n, aura),
        ]) {
          [] => null,
          final auras => l10n.achLevelUpReward(auras.join(context.fmt.comma)),
        },
      ),
    };

    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onDone,
            child: const ColoredBox(color: Color(0xB3060709)),
          ),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: CustomPaint(
              painter: _RayPainter(_burst, [
                colors.aura.start,
                colors.aura.end,
                colors.hue(Hue.gold),
                colors.hue(Hue.tide),
              ]),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(30),
          child: Entrance(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: Semantics(
                liveRegion: true,
                child: GlassPanel(
                  blur: true,
                  fill: colors.sheet,
                  radius: 36,
                  padding: const EdgeInsetsDirectional.fromSTEB(24, 32, 24, 20),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        emblem,
                        const SizedBox(height: 22),
                        if (widget.celebration is BadgeCelebration) ...[
                          Text(l10n.achUnlockedTitle, style: context.text.labelSoft),
                          const SizedBox(height: 4),
                        ],
                        Text(title, textAlign: TextAlign.center, style: context.text.title),
                        const SizedBox(height: 6),
                        Text(
                          message,
                          textAlign: TextAlign.center,
                          style: context.text.bodySoft,
                        ),
                        if (extra != null) ...[
                          const SizedBox(height: 10),
                          Text(
                            extra,
                            textAlign: TextAlign.center,
                            style: context.text.label.copyWith(color: colors.accent),
                          ),
                        ],
                        const SizedBox(height: 24),
                        VButton(label: l10n.achContinue, expand: true, onTap: widget.onDone),
                        const SizedBox(height: 6),
                        VButton(
                          label: l10n.achView,
                          kind: ButtonKind.quiet,
                          expand: true,
                          onTap: () {
                            widget.onDone();
                            widget.onViewAll();
                          },
                        ),
                      ],
                    ),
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

class _LevelSun extends StatelessWidget {
  const _LevelSun({required this.level});

  final int level;

  @override
  Widget build(BuildContext context) => Container(
    width: 124,
    height: 124,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: context.colors.accentGradient,
      boxShadow: [
        BoxShadow(color: context.colors.aura.end.withValues(alpha: 0.5), blurRadius: 44),
      ],
    ),
    child: Text('$level', style: context.text.hero.copyWith(color: context.colors.onAccent)),
  );
}

/// Short strokes of light flying outward and fading.
class _RayPainter extends CustomPainter {
  _RayPainter(this.progress, this.colors) : super(repaint: progress);

  final Animation<double> progress;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final t = Curves.easeOutCubic.transform(progress.value);
    if (t == 0 || t == 1) return;
    final center = Offset(size.width / 2, size.height * 0.42);
    final random = math.Random(7);
    final reach = size.shortestSide * 0.75;
    for (var i = 0; i < 46; i++) {
      final angle = i / 46 * math.pi * 2 + random.nextDouble() * 0.2;
      final speed = 0.45 + random.nextDouble() * 0.55;
      final length = 8 + random.nextDouble() * 20;
      final direction = Offset(math.cos(angle), math.sin(angle));
      final start = center + direction * (90 + reach * speed * t);
      final end = start + direction * length * (1 - t);
      canvas.drawLine(
        start,
        end,
        Paint()
          ..color = colors[i % colors.length].withValues(alpha: 1 - t)
          ..strokeWidth = 3 + random.nextDouble() * 3
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(_RayPainter old) => old.colors != colors;
}
