import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/base_providers.dart';
import '../domain/note.dart';
import 'drift_note_repository.dart';

final noteRepositoryProvider = Provider<NoteRepository>(
  (ref) => DriftNoteRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final notesProvider = StreamProvider<List<NoteItem>>(
  (ref) => ref.watch(noteRepositoryProvider).watchAll(),
);
