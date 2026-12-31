import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/base_providers.dart';
import '../domain/calendar_event.dart';
import 'drift_event_repository.dart';

final eventRepositoryProvider = Provider<EventRepository>(
  (ref) => DriftEventRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final eventsProvider = StreamProvider<List<CalendarEvent>>(
  (ref) => ref.watch(eventRepositoryProvider).watchAll(),
);
