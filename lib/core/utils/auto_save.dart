import 'dart:async';

/// Saves a page while it is being written.
///
/// Writes run one after another. One that fails is repeated with the newest
/// content until it works, so nothing typed is lost to a passing problem.
class AutoSave {
  AutoSave({required this.capture, required this.onChanged});

  static const _pause = Duration(milliseconds: 600);
  static const _retry = Duration(seconds: 4);
  static const _lastTries = 3;

  /// Copies the page as it is now and returns the way to store that copy.
  final Future<void> Function() Function() capture;

  /// Called when [pending] or [failed] may be different.
  final void Function() onChanged;

  Timer? _timer;
  Future<void> _queue = Future.value();
  bool _dirty = false;
  bool _closed = false;
  bool _stopped = false;
  int _running = 0;

  /// Whether the last attempt to write did not work.
  bool failed = false;
  bool get pending => _dirty || _running > 0;

  void touch() {
    _dirty = true;
    _timer?.cancel();
    _timer = Timer(_pause, () => unawaited(flush()));
  }

  /// Writes what is still open. Completes when everything is stored, or with
  /// [failed] set.
  Future<void> flush() {
    _timer?.cancel();
    if (!_dirty || _stopped) return _queue;
    _dirty = false;
    _running++;
    final write = capture();
    return _queue = _queue.then((_) => _run(write));
  }

  Future<void> _run(Future<void> Function() write) async {
    for (var tries = 1; !_stopped; tries++) {
      try {
        await write();
        failed = false;
        break;
      } on Object {
        failed = true;
        if (!_closed) {
          _dirty = true;
          _timer?.cancel();
          _timer = Timer(_retry, () => unawaited(flush()));
          break;
        }
        // The page is gone, so this copy is all there is.
        if (tries == _lastTries) break;
        await Future<void>.delayed(_retry);
      }
    }
    _running--;
    if (!_closed) onChanged();
  }

  /// Ends saving because what was edited has been deleted.
  Future<void> stop() async {
    await _queue;
    _stopped = true;
    _timer?.cancel();
  }

  /// Writes the last changes when the page goes away.
  Future<void> close() {
    final last = flush();
    _closed = true;
    return last;
  }
}
