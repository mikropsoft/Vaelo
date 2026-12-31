import 'dart:async';

import 'package:flutter/foundation.dart';

/// Reports what went wrong while nobody was waiting for it.
void reportTrouble(Object error, StackTrace? stack, String library, {String? during}) =>
    FlutterError.reportError(
      FlutterErrorDetails(
        exception: error,
        stack: stack,
        library: 'vaelo $library',
        context: during == null ? null : ErrorDescription('while $during'),
      ),
    );

extension Unattended on Future<void> {
  /// Goes on without waiting. An error is reported instead of being lost.
  void unattended(String library, {String? during}) => unawaited(
    catchError(
      (Object error, StackTrace stack) => reportTrouble(error, stack, library, during: during),
    ),
  );
}
