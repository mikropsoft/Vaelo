import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/notifications/planned_reminder.dart';
import '../core/providers/providers.dart';
import '../features/settings/data/auto_backup.dart';
import 'reminder_actions.dart';

/// What has to be done about once a day, whether somebody opens the app or not.
class Upkeep {
  const Upkeep(this._ref);

  final Ref _ref;

  Future<void> bookRenewals() => _ref.read(financeRepositoryProvider).bookDueRenewals();

  /// Removes for good what was only kept for a while.
  Future<void> tidyUp() async {
    await _ref.read(trashRepositoryProvider).dropOld();
    await _ref.read(backupServiceProvider).dropOldSafetyCopy();
    await _ref.read(asideVaultsProvider).dropOld();
  }

  Future<AutoBackupResult> backUp() async => _ref.read(settingsProvider).onboarded
      ? await _ref.read(autoBackupProvider.notifier).run()
      : AutoBackupResult.notNeeded;

  /// Does everything, and goes on if a part of it fails.
  Future<void> run() async {
    for (final step in [bookRenewals, tidyUp, backUp]) {
      try {
        await step();
      } on Object catch (error, stack) {
        FlutterError.reportError(
          FlutterErrorDetails(exception: error, stack: stack, library: 'vaelo upkeep'),
        );
      }
    }
  }
}

final upkeepProvider = Provider(Upkeep.new);

/// Runs without any window. DailyCare.kt starts it and waits for the answer.
Future<void> keepUp() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await answerFromOutside(ReminderAction.upkeep, null);
  } on Object catch (error, stack) {
    FlutterError.reportError(
      FlutterErrorDetails(exception: error, stack: stack, library: 'vaelo upkeep'),
    );
  } finally {
    await const MethodChannel('vaelo/care').invokeMethod<void>('done');
  }
}
