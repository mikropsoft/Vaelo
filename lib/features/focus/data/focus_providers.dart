import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/base_providers.dart';
import '../domain/focus.dart';
import 'drift_focus_repository.dart';

final focusRepositoryProvider = Provider<FocusRepository>(
  (ref) => DriftFocusRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final sessionsProvider = StreamProvider<List<FocusSession>>(
  (ref) => ref.watch(focusRepositoryProvider).watchSessions(),
);
final activeFocusProvider = StreamProvider<ActiveFocus?>(
  (ref) => ref.watch(focusRepositoryProvider).watchActive(),
);
