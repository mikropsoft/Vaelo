import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../core/theme/theme.dart';
import '../core/widgets/aurora_background.dart';
import '../core/widgets/to_top.dart';
import '../features/dashboard/presentation/create_sheet.dart';
import 'dock.dart';

/// The four tabs, the light they share and the dock floating above them.
class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.shell, required this.branches});

  final StatefulNavigationShell shell;
  final List<Widget> branches;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  late final _tops = [for (final _ in widget.branches) ToTopSignal()];

  @override
  void dispose() {
    for (final top in _tops) {
      top.dispose();
    }
    super.dispose();
  }

  /// Goes to a tab, or back to the top of the one that is open.
  void _select(int index) {
    final open = index == widget.shell.currentIndex;
    widget.shell.goBranch(index, initialLocation: open);
    if (open) _tops[index].send();
  }

  @override
  Widget build(BuildContext context) {
    final index = widget.shell.currentIndex;
    final typing = MediaQuery.viewInsetsOf(context).bottom > 0;
    return PopScope(
      canPop: index == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _select(0);
      },
      child: Stack(
        children: [
          Positioned.fill(
            child: TweenAnimationBuilder(
              tween: Tween<double>(end: index.toDouble()),
              duration: context.stillMotion ? Duration.zero : Motion.slow,
              curve: Motion.ease,
              builder: (context, shift, _) => AuroraBackground(shift: shift),
            ),
          ),
          Positioned.fill(
            child: _TabStack(
              index: index,
              children: [
                for (final (i, branch) in widget.branches.indexed)
                  ToTopScope(signal: _tops[i], child: branch),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: IgnorePointer(
              ignoring: typing,
              child: AnimatedSlide(
                offset: Offset(0, typing ? 1.2 : 0),
                duration: Motion.base,
                curve: Motion.ease,
                child: Dock(
                  index: index,
                  onSelect: _select,
                  onCreate: () => showCreateSheet(context),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Keeps every visited tab alive and slides the chosen one in from its side.
class _TabStack extends StatefulWidget {
  const _TabStack({required this.index, required this.children});

  final int index;
  final List<Widget> children;

  @override
  State<_TabStack> createState() => _TabStackState();
}

class _TabStackState extends State<_TabStack> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 340),
    value: 1,
  );
  late final _progress = CurvedAnimation(parent: _controller, curve: Motion.ease);
  double _from = 0;

  @override
  void didUpdateWidget(_TabStack oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.index == widget.index) return;
    final forward = widget.index > oldWidget.index;
    final leftToRight = Directionality.of(context) == TextDirection.ltr;
    _from = forward == leftToRight ? 26 : -26;
    context.stillMotion ? _controller.value = 1 : _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _progress.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      for (final (i, child) in widget.children.indexed)
        Offstage(
          offstage: i != widget.index,
          child: ExcludeFocus(
            excluding: i != widget.index,
            child: TickerMode(
              enabled: i == widget.index,
              child: AnimatedBuilder(
                animation: _progress,
                child: child,
                builder: (context, child) {
                  final t = i == widget.index ? _progress.value : 1.0;
                  return Opacity(
                    opacity: t,
                    child: Transform.translate(
                      offset: Offset(_from * (1 - t), 0),
                      child: child,
                    ),
                  );
                },
              ),
            ),
          ),
        ),
    ],
  );
}
