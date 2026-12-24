import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../icons/icon_view.dart';
import '../l10n/l10n.dart';
import '../theme/theme.dart';
import 'buttons.dart';
import 'entrance.dart';
import 'fit_text.dart';
import 'glass.dart';

/// An invitation to start, drawn over the app's sun arc.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
    this.compact = false,
  });

  final VIcon icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool compact;

  @override
  Widget build(BuildContext context) => Entrance(
    child: Padding(
      padding: EdgeInsets.symmetric(vertical: compact ? 12 : 36, horizontal: 12),
      child: Column(
        children: [
          CustomPaint(
            painter: _HorizonPainter(context.colors),
            child: SizedBox(
              width: compact ? 120 : 168,
              height: compact ? 72 : 104,
              child: Align(
                alignment: const Alignment(0, 0.28),
                child: VIconView(icon, size: compact ? 30 : 40, color: context.colors.accent),
              ),
            ),
          ),
          SizedBox(height: compact ? 10 : 20),
          FitText(
            title,
            maxLines: null,
            textAlign: TextAlign.center,
            style: context.text.heading,
          ),
          const SizedBox(height: 6),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320),
            child: Text(message, textAlign: TextAlign.center, style: context.text.bodySoft),
          ),
          if (onAction != null) ...[
            const SizedBox(height: 20),
            VButton(label: actionLabel!, icon: VIcon.plus, onTap: onAction, compact: compact),
          ],
        ],
      ),
    ),
  );
}

class _HorizonPainter extends CustomPainter {
  const _HorizonPainter(this.colors);
  final VaeloColors colors;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final radius = size.height * 0.92;
    canvas.clipRect(Offset.zero & size);
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = RadialGradient(
          colors: [
            colors.aura.end.withValues(alpha: 0.30),
            colors.aura.end.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: center, radius: radius)),
    );
    for (var i = 0; i < 3; i++) {
      canvas.drawCircle(
        center,
        radius * (1 - i * 0.2),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2
          ..color = colors.aura.end.withValues(alpha: 0.42 - i * 0.12),
      );
    }
    canvas.drawLine(
      Offset(0, size.height - 0.6),
      Offset(size.width, size.height - 0.6),
      Paint()
        ..strokeWidth = 1.2
        ..shader = LinearGradient(
          colors: [
            colors.ink.withValues(alpha: 0),
            colors.ink.withValues(alpha: 0.35),
            colors.ink.withValues(alpha: 0),
          ],
        ).createShader(Offset.zero & size),
    );
  }

  @override
  bool shouldRepaint(_HorizonPainter old) => old.colors != colors;
}

class ErrorState extends StatelessWidget {
  const ErrorState({super.key, this.onRetry});

  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 24),
    child: GlassPanel(
      tint: context.colors.danger,
      child: Column(
        children: [
          VIconView(VIcon.alert, size: 34, color: context.colors.danger),
          const SizedBox(height: 12),
          Text(
            context.l10n.errorTitle,
            textAlign: TextAlign.center,
            style: context.text.heading,
          ),
          const SizedBox(height: 6),
          Text(
            context.l10n.errorMessage,
            textAlign: TextAlign.center,
            style: context.text.bodySoft,
          ),
          if (onRetry != null) ...[
            const SizedBox(height: 16),
            VButton(
              label: context.l10n.errorRetry,
              icon: VIcon.repeat,
              kind: ButtonKind.glass,
              compact: true,
              onTap: onRetry,
            ),
          ],
        ],
      ),
    ),
  );
}

/// Glass placeholders that breathe while data loads.
class LoadingState extends StatefulWidget {
  const LoadingState({super.key, this.rows = 3, this.height = 78});

  final int rows;
  final double height;

  @override
  State<LoadingState> createState() => _LoadingStateState();
}

class _LoadingStateState extends State<LoadingState> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.stillMotion) {
      _controller.value = 0.5;
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.l10n.commonLoading,
    child: FadeTransition(
      opacity: Tween(begin: 0.35, end: 0.9).animate(_controller),
      child: Column(
        children: [
          for (var i = 0; i < widget.rows; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GlassPanel(
                shadow: false,
                child: SizedBox(height: widget.height - 36, width: double.infinity),
              ),
            ),
        ],
      ),
    ),
  );
}

/// Shows loading, error or data for a provider value.
class AsyncBody<T> extends StatelessWidget {
  const AsyncBody({
    super.key,
    required this.value,
    required this.builder,
    this.onRetry,
    this.loadingRows = 3,
  });

  final AsyncValue<T> value;
  final Widget Function(BuildContext context, T data) builder;
  final VoidCallback? onRetry;
  final int loadingRows;

  @override
  Widget build(BuildContext context) => switch (value) {
    AsyncValue(hasValue: true, :final value) => builder(context, value as T),
    AsyncError() => ErrorState(onRetry: onRetry),
    _ => LoadingState(rows: loadingRows),
  };
}
