import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/app/home_widget.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/features/dashboard/presentation/today_page.dart';
import 'package:vaelo/features/notes/domain/note.dart';
import 'package:vaelo/features/tasks/domain/task.dart';

import '../support/test_vault.dart';

Future<void> _until(bool Function() reached) async {
  while (!reached()) {
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the day is there before everything else has been read', () async {
    final v = TestVault();
    await v.tasks.save(TaskDraft(title: 'Call Mum', dueDay: v.today));
    final notes = Completer<List<NoteItem>>();
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(v.db),
        clockProvider.overrideWithValue(() => v.now),
        notesProvider.overrideWith((ref) => Stream.fromFuture(notes.future)),
      ],
    );
    addTearDown(container.dispose);
    container.listen(todayOverviewProvider, (_, _) {});
    await _until(() => container.read(todayOverviewProvider).hasValue);
    final first = container.read(todayOverviewProvider).value!;
    expect((first.isWhole, first.open.single.task.title), (false, 'Call Mum'));
    expect(container.read(snapshotProvider).hasValue, isFalse);

    notes.complete(const []);
    await _until(() => container.read(snapshotProvider).hasValue);
    expect(container.read(todayOverviewProvider).value!.isWhole, isTrue);
  });

  test('the widget does not mind what it does not show', () async {
    final v = TestVault();
    final folder = Directory.systemTemp.createTempSync('vaelo_parts');
    addTearDown(() => folder.deleteSync(recursive: true));
    File('${folder.path}/${HomeWidget.markerName}').createSync();
    final file = File('${folder.path}/${HomeWidget.fileName}');
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(v.db),
        clockProvider.overrideWithValue(() => v.now),
        appFolderProvider.overrideWithValue(() async => folder),
      ],
    );
    addTearDown(container.dispose);
    container.listen(homeWidgetProvider, (_, _) {});
    await _until(file.existsSync);

    file.deleteSync();
    await v.notes.save(const NoteDraft(kind: NoteKind.text, title: 'Idea'));
    await _until(() => container.read(snapshotProvider).value!.notes.isNotEmpty);
    await Future<void>.delayed(const Duration(seconds: 1));
    expect(file.existsSync(), isFalse);

    await v.tasks.save(TaskDraft(title: 'Call Mum', dueDay: v.today));
    await _until(file.existsSync);
    expect(file.readAsStringSync(), contains('Call Mum'));
  });
}
