import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/base_providers.dart';
import '../domain/journal.dart';
import 'drift_journal_repository.dart';

final journalRepositoryProvider = Provider<JournalRepository>(
  (ref) => DriftJournalRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final journalQuestionsProvider = StreamProvider<List<JournalQuestion>>(
  (ref) => ref.watch(journalRepositoryProvider).watchQuestions(),
);
final journalProvider = StreamProvider<List<JournalItem>>(
  (ref) => ref.watch(journalRepositoryProvider).watchAll(),
);
