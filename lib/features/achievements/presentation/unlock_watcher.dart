import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/providers.dart';
import '../../../core/utils/trouble.dart';
import '../domain/achievement.dart';
import '../domain/metrics.dart';

/// Something worth a moment of attention.
sealed class Celebration {
  const Celebration();
}

class BadgeCelebration extends Celebration {
  const BadgeCelebration(this.badges);
  final List<Achievement> badges;
}

class LevelCelebration extends Celebration {
  const LevelCelebration(this.level, {required this.from});
  final int level;

  /// The level before.
  final int from;
}

class CelebrationQueue extends Notifier<List<Celebration>> {
  @override
  List<Celebration> build() => const [];

  void add(Celebration celebration) => state = [...state, celebration];

  void next() => state = state.skip(1).toList();
}

final celebrationProvider = NotifierProvider<CelebrationQueue, List<Celebration>>(
  CelebrationQueue.new,
);

/// Unlocks badges as soon as the data earns them. The database refuses to
/// store an unlock twice, so neither the badge nor its XP can repeat.
class UnlockWatcher {
  UnlockWatcher(this._ref);

  final Ref _ref;
  Timer? _settle;
  bool _running = false;
  int? _level;

  /// The sources of a snapshot reload one after another. Judging it only once
  /// they are quiet keeps erased and restored data from being mixed.
  void request() {
    _settle?.cancel();
    _settle = Timer(const Duration(milliseconds: 350), () => check().unattended('badges'));
  }

  void dispose() => _settle?.cancel();

  Future<void> check() async {
    if (_running) return request();
    final data = _ref.read(snapshotProvider).value;
    if (data == null) return;
    _running = true;
    try {
      final known = {for (final unlock in data.unlocks) unlock.key};
      final metrics = ActivityMetrics(data);
      final fresh = <Achievement>[];
      for (final badge in Achievement.values) {
        if (known.contains(badge.name) || !badge.isReached(metrics)) continue;
        final isNew = await _ref
            .read(experienceRepositoryProvider)
            .unlock(badge.name, xp: badge.xp);
        if (isNew) fresh.add(badge);
      }
      final level = data.level.level;
      final before = _level;
      _level = level;
      if (!_ref.read(settingsProvider).celebrations) return;
      final queue = _ref.read(celebrationProvider.notifier);
      if (fresh.isNotEmpty) queue.add(BadgeCelebration(fresh));
      if (before != null && level > before) queue.add(LevelCelebration(level, from: before));
    } finally {
      _running = false;
    }
  }

  /// Forgets the last level, so imported data is not celebrated as progress.
  void reset() => _level = null;
}

final unlockWatcherProvider = Provider<UnlockWatcher>((ref) {
  final watcher = UnlockWatcher(ref);
  ref.onDispose(watcher.dispose);
  ref.listen(snapshotProvider, (_, next) {
    if (next.hasValue) watcher.request();
  }, fireImmediately: true);
  return watcher;
});
