import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/files/photo_store.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/core/widgets/controls.dart';
import 'package:vaelo/features/export/domain/paper.dart';
import 'package:vaelo/features/notes/domain/note.dart';
import 'package:vaelo/features/notes/presentation/note_photos.dart';

import '../support/app_harness.dart';

final _now = DateTime(2026, 7, 22, 14, 20);

/// Photos in notes, and checklists that can be sorted and ticked off.
void main() {
  setUpAll(loadFonts);

  Future<PickedPhoto> photo(WidgetTester tester, int width, int height, Color color) async {
    final content = await tester.runAsync(() async {
      final recorder = ui.PictureRecorder();
      Canvas(recorder).drawColor(color, BlendMode.src);
      final image = await recorder.endRecording().toImage(width, height);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      return png!.buffer.asUint8List();
    });
    return (content: content!, width: width, height: height);
  }

  List<NoteItem> notes(AppHarness app) => app.container.read(notesProvider).value!;

  testWidgets('a note can be nothing but photos', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    app.photos.next = [
      await photo(tester, 80, 60, const Color(0xFF336699)),
      await photo(tester, 40, 90, const Color(0xFF993333)),
    ];
    await app.go('/notes/new');
    await app.tap(find.bySemanticsLabel('Add photos'));
    expect(app.photos.most, NoteItem.maxPhotos);
    expect(notes(app).single.photos, hasLength(2));
    expect(find.byType(NotePhotoView), findsNWidgets(2));
    expect(find.byType(RawImage), findsNWidgets(2));

    await app.go('/notes');
    expect(notes(app), hasLength(1), reason: 'it is not blank');
    expect(find.byType(NotePhotoView), findsOneWidget);
    expect(find.text('+1'), findsOneWidget);
    expect(find.text('Untitled'), findsOneWidget);
    await app.stop();
  });

  testWidgets('a photo is looked at, deleted and brought back', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    app.photos.next = [
      await photo(tester, 80, 60, const Color(0xFF336699)),
      await photo(tester, 40, 90, const Color(0xFF993333)),
    ];
    await app.go('/notes/new');
    await app.tap(find.bySemanticsLabel('Add photos'));
    final before = notes(app).single.photos.map((p) => (p.width, p.sortOrder)).toList();
    await app.tap(find.bySemanticsLabel('Photo 1 of 2'));
    expect(find.byType(PhotoViewer), findsOneWidget);

    final middle = tester.getCenter(find.byType(PhotoViewer));
    await tester.tapAt(middle);
    await tester.pump(const Duration(milliseconds: 60));
    await tester.tapAt(middle);
    await app.settle();
    await tester.dragFrom(middle, const Offset(-300, 0));
    await app.settle();
    expect(find.text('1 / 2'), findsNothing);
    expect(find.text('Photo 1 of 2'), findsOneWidget, reason: 'a close look moves the photo');
    await tester.tapAt(middle);
    await tester.pump(const Duration(milliseconds: 60));
    await tester.tapAt(middle);
    await app.settle();
    await tester.dragFrom(middle, const Offset(-300, 0));
    await app.settle();
    expect(find.text('Photo 2 of 2'), findsOneWidget);
    await tester.dragFrom(middle, const Offset(300, 0));
    await app.settle();

    await tester.tap(find.bySemanticsLabel('Delete'));
    await app.settle();
    expect(find.byType(PhotoViewer), findsNothing);
    expect(notes(app).single.photos.single.width, 40);
    await app.tap(find.text('Undo'));
    expect(notes(app).single.photos.map((p) => (p.width, p.sortOrder)), before);
    await app.stop();
  });

  testWidgets('without its last photo a blank note is gone', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    app.photos.next = [await photo(tester, 80, 60, const Color(0xFF336699))];
    await app.go('/notes/new?kind=checklist');
    await app.tap(find.text('Add photos'));
    await app.tap(find.bySemanticsLabel('Photo 1 of 1'));
    await tester.tap(find.bySemanticsLabel('Delete'));
    await app.settle();
    expect(notes(app).single.photos, isEmpty);
    expect(find.text('Photo deleted'), findsOneWidget);
    await app.go('/notes');
    expect(notes(app), isEmpty);
    expect(find.text('Undo'), findsNothing, reason: 'there is no note it could return to');
    await app.stop();
  });

  testWidgets('backing out and broken photos leave nothing behind', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/notes/new');
    await app.tap(find.bySemanticsLabel('Add photos'));
    expect(notes(app), isEmpty);
    app.photos.next = [
      (content: Uint8List.fromList([1, 2, 3]), width: 10, height: 10),
    ];
    await app.tap(find.bySemanticsLabel('Add photos'));
    expect(notes(app).single.photos, hasLength(1));
    expect(tester.takeException(), isNull);
    await app.stop();
  });

  testWidgets('a full note takes no more photos', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    final one = await photo(tester, 8, 6, const Color(0xFF336699));
    app.photos.next = [for (var i = 0; i < 25; i++) one];
    await app.go('/notes/new');
    await app.tap(find.bySemanticsLabel('Add photos'));
    expect(notes(app).single.photos, hasLength(NoteItem.maxPhotos));
    await app.tap(find.bySemanticsLabel('Add photos'));
    expect(find.text('A note holds up to 20 photos'), findsOneWidget);
    await app.stop();
  });

  testWidgets('the pages of a note show its photos', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    final one = await photo(tester, 8, 6, const Color(0xFF336699));
    app.photos.next = [one];
    await app.go('/notes/new');
    await app.tap(find.bySemanticsLabel('Add photos'));
    for (final (kind, ending) in [('PDF', 'pdf'), ('Text file', 'txt')]) {
      await app.tap(find.bySemanticsLabel('More options'));
      await app.tap(find.text('Save as file'));
      await app.tap(find.text(kind));
      expect(app.files.saved.keys.last, endsWith(ending));
    }
    final id = notes(app).single.photos.single.id;
    expect(app.printer.printed.last.style, PaperStyle.photo);
    expect(app.printer.photos, {id: one.content});

    await app.go('/settings/data');
    await app.scrollTo(find.textContaining('Without photos.'));
    await app.tap(find.textContaining('Without photos.'));
    await app.tap(find.text('PDF'));
    expect(app.printer.printed.where((block) => block.photoId != null), isEmpty);
    await app.stop();
  });

  Future<void> addList(AppHarness app, List<String> items) => app.tester.runAsync(
    () => app.container
        .read(noteRepositoryProvider)
        .save(
          NoteDraft(
            kind: NoteKind.checklist,
            title: 'Market',
            checks: [for (final item in items) NoteCheckDraft(content: item)],
          ),
        ),
  );

  testWidgets('items are ticked off without opening the note', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await addList(app, ['Basil', 'Olives', 'Bread', 'Salt', 'Figs']);
    await app.go('/notes');
    expect(find.byType(VCheck), findsNWidgets(4));
    await app.tap(find.bySemanticsLabel('Olives'));
    expect(notes(app).single.checks.where((c) => c.done).single.content, 'Olives');
    expect(find.text('1 of 5'), findsOneWidget);
    expect(find.text('Olives'), findsNothing, reason: 'what is open comes first');
    expect(find.text('Figs'), findsOneWidget);
    await app.tap(find.text('Basil'));
    expect(find.byType(EditableText), findsWidgets, reason: 'the words open the note');
    await app.stop();
  });

  testWidgets('a checklist can be put into another order', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await addList(app, ['Basil', 'Olives', 'Bread']);
    await app.go('/notes/1');
    final handle = find.bySemanticsLabel('Change order').first;
    final hold = await tester.startGesture(tester.getCenter(handle));
    await tester.pump(const Duration(milliseconds: 40));
    for (var i = 0; i < 12; i++) {
      await hold.moveBy(const Offset(0, 10));
      await tester.pump(const Duration(milliseconds: 16));
    }
    await hold.up();
    await app.settle();
    await app.go('/notes');
    expect(notes(app).single.checks.map((c) => c.content), ['Olives', 'Bread', 'Basil']);
    await app.stop();
  });
}
