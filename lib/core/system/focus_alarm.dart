import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../providers/providers.dart';

/// Has Android wake Vaelo when a focus phase is over and the next one follows
/// by itself, even if nobody has the app open by then.
///
/// The buttons on a notification are answered without any window, where only a
/// file reaches the Android side: FocusAlarm.kt sets the alarm as soon as a new
/// one is in place.
class FocusAlarm {
  const FocusAlarm(this._folder);

  /// Shared with FocusAlarm.kt.
  static const fileName = 'focus_alarm';

  /// A moment later, so that the phase is over for sure.
  static const _margin = Duration(milliseconds: 250);

  final Future<Directory> Function() _folder;

  /// Null for no alarm at all.
  Future<void> set(DateTime? moment) async {
    final file = File(p.join((await _folder()).path, fileName));
    if (moment == null && !file.existsSync()) return;
    final content = moment == null ? '0' : '${moment.add(_margin).millisecondsSinceEpoch}';
    // Moving it into place is what Android listens for.
    final fresh = File('${file.path}.new')..writeAsStringSync(content, flush: true);
    fresh.renameSync(file.path);
  }
}

final focusAlarmProvider = Provider((ref) => FocusAlarm(ref.watch(appFolderProvider)));
