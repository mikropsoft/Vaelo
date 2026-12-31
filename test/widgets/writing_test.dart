import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/domain/day.dart';
import 'package:vaelo/core/domain/hue.dart';
import 'package:vaelo/core/providers/providers.dart';
import 'package:vaelo/core/system/system_bridge.dart';
import 'package:vaelo/features/calendar/domain/calendar_event.dart';
import 'package:vaelo/features/export/domain/paper.dart';
import 'package:vaelo/features/journal/domain/journal.dart';
import 'package:vaelo/features/notes/domain/note.dart';
import 'package:vaelo/features/notes/domain/rich_document.dart';
import 'package:vaelo/features/notes/presentation/notes_page.dart';

import '../support/app_harness.dart';

final _now = DateTime(2026, 7, 22, 14, 20);
final _today = Day(2026, 7, 22);

/// Notes and the journal, and everything that comes in or goes out as a file.
final _pixel = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==',
);

void main() {
  setUpAll(loadFonts);
  Finder label(String text) => find.bySemanticsLabel(text);
  Finder field(int index) => find.byType(EditableText).hitTestable().at(index);

  Future<void> save(AppHarness app, NoteDraft note) async {
    await app.tester.runAsync(() => app.container.read(noteRepositoryProvider).save(note));
    await app.dismissCelebrations();
  }

  testWidgets('a note can take back what was typed', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/notes/new');
    await tester.enterText(field(1), 'First thought');
    app.now = app.now.add(const Duration(seconds: 5));
    await tester.enterText(field(1), '');
    await app.dismissCelebrations();
    await app.tap(label('Undo'));
    expect(find.text('First thought'), findsWidgets);
    await tester.pump(const Duration(seconds: 1));
    await app.settle();
    expect(app.container.read(notesProvider).value!.single.note.plainText, 'First thought');
    await app.dismissCelebrations();
    await app.tap(label('Redo'));
    expect(find.text('First thought'), findsNothing);
    await app.go('/notes');
    expect(app.container.read(notesProvider).value, isEmpty, reason: 'nothing is left of it');
    await app.stop();
  });

  testWidgets('notes are arranged as asked, and it stays that way', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    final notes = app.container.read(noteRepositoryProvider);
    await tester.runAsync(() async {
      for (final title in ['Beta', 'Alpha', 'Gamma']) {
        await notes.save(NoteDraft(kind: NoteKind.text, title: title));
        app.now = app.now.add(const Duration(minutes: 1));
      }
      await notes.save(const NoteDraft(id: 1, kind: NoteKind.text, title: 'Beta', body: ''));
      await notes.setFavorite(2, favorite: true);
    });
    await app.dismissCelebrations();
    await app.go('/notes');
    // The cards stand in two columns, and are read from the top.
    List<String> shown() {
      final cards = {
        for (final card in find.byType(NoteCard).evaluate())
          (card.widget as NoteCard).item.note.title: tester.getTopLeft(
            find.byWidget(card.widget),
          ),
      };
      return cards.keys.sorted((a, b) {
        final (p, q) = (cards[a]!, cards[b]!);
        return p.dy == q.dy ? p.dx.compareTo(q.dx) : p.dy.compareTo(q.dy);
      });
    }

    Future<void> sortBy(String order) async {
      await app.tap(find.bySemanticsLabel('Sort by'));
      await app.tap(find.text(order));
    }

    expect(shown(), ['Beta', 'Gamma', 'Alpha']);
    expect(find.bySemanticsLabel(RegExp('Favorites')), findsWidgets);
    await sortBy('Title');
    expect(shown(), ['Alpha', 'Beta', 'Gamma']);
    await sortBy('Newest first');
    expect(shown(), ['Gamma', 'Alpha', 'Beta']);
    await app.restart();
    expect(app.container.read(settingsProvider).noteOrder, NoteOrder.newest);
    await app.stop();
  });

  testWidgets('one note becomes a PDF or a text file', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    final body = RichDocument(text: 'Plan\nBuy bread and milk\n\nLess is more')
      ..setMark(0, 4, TextMark.heading, on: true)
      ..setMark(9, 14, TextMark.bold, on: true)
      ..setMark(25, 37, TextMark.quote, on: true);
    await save(
      app,
      NoteDraft(
        kind: NoteKind.text,
        title: 'Weekend',
        body: body.encode(),
        plainText: body.text,
        tags: const ['home'],
      ),
    );
    await app.go('/notes/1');
    await app.tap(label('More options'));
    await app.tap(find.text('Save as file'));
    await app.tap(find.text('PDF'));
    expect(app.files.saved.keys, ['vaelo-note-2026-07-22.pdf']);
    expect(app.printer.rightToLeft, isFalse);
    final blocks = app.printer.printed;
    expect(
      [for (final b in blocks) (b.style, b.text)],
      [
        (PaperStyle.heading, 'Weekend'),
        (PaperStyle.detail, 'Jul 22, 2026  ·  #home'),
        (PaperStyle.label, 'Plan'),
        (PaperStyle.body, 'Buy bread and milk'),
        (PaperStyle.body, ''),
        (PaperStyle.quote, 'Less is more'),
      ],
    );
    expect(blocks[3].spans.single, (start: 4, end: 9, mask: 1 << TextMark.bold.index));

    await app.tap(label('More options'));
    await app.tap(find.text('Save as file'));
    await app.tap(find.text('Text file'));
    final text = utf8.decode(app.files.saved['vaelo-note-2026-07-22.txt']!);
    expect(text, startsWith('Weekend\nJul 22, 2026'));
    expect(text, contains('Buy bread and milk\n\nLess is more\n'));
    await app.stop();
  });

  testWidgets('all notes and the whole journal can be saved', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/settings/data');
    await app.scrollTo(find.text('Import bank statement'));
    await app.tap(find.text('Journal').last);
    expect(find.text('There is nothing to save yet.'), findsOneWidget);
    await save(
      app,
      const NoteDraft(
        kind: NoteKind.checklist,
        checks: [
          NoteCheckDraft(content: 'Milk', done: true),
          NoteCheckDraft(content: 'Tea'),
          NoteCheckDraft(content: '  '),
        ],
      ),
    );
    await tester.runAsync(() async {
      final journal = app.container.read(journalRepositoryProvider);
      await journal.save(
        JournalDraft(
          day: _today,
          mood: Mood.good,
          rating: 8,
          highlight: 'A walk',
          reflection: 'a\nb',
        ),
      );
      await journal.save(
        JournalDraft(
          day: _today.addDays(-3),
          answers: const {JournalPrompt.learned: 'To wait'},
        ),
      );
    });
    await app.dismissCelebrations();
    await app.tap(find.text('Notes'));
    await app.tap(find.text('PDF'));
    expect(app.printer.printed.map((b) => b.text).skip(1), ['☑ Milk', '☐ Tea']);

    await app.tap(find.text('Journal').last);
    await app.tap(find.text('Text file'));
    final text = utf8.decode(app.files.saved['vaelo-journal-2026-07-22.txt']!);
    expect(text, contains('What did you learn today?\nTo wait'));
    expect(text, contains('Good  ·  8 of 10'));
    expect(text.indexOf('To wait'), lessThan(text.indexOf('A walk')), reason: 'oldest first');
    await app.stop();
  });

  testWidgets('a calendar file brings its events once', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    List<CalendarEvent> events() => app.container.read(eventsProvider).value!;
    await app.go('/settings/data');
    await app.scrollTo(find.text('Import calendar'));
    app.files.next = utf8.encode('hello');
    await app.tap(find.text('Import calendar'));
    expect(find.text('This file is not a calendar.'), findsOneWidget);

    app.files.next = utf8.encode(
      [
        'BEGIN:VCALENDAR',
        'BEGIN:VEVENT',
        'SUMMARY:Dentist',
        'DTSTART:20260810T093000',
        'DTEND:20260810T100000',
        'END:VEVENT',
        'BEGIN:VEVENT',
        'SUMMARY:Club',
        'DTSTART;VALUE=DATE:20260811',
        'RRULE:FREQ=MONTHLY;BYDAY=2TU,4TU',
        'END:VEVENT',
        'BEGIN:VTODO',
        'UID:1',
        'SUMMARY:Pack',
        'DUE:20260809T180000',
        'END:VTODO',
        'BEGIN:VTODO',
        'SUMMARY:Socks',
        'RELATED-TO:1',
        'END:VTODO',
        'END:VCALENDAR',
      ].join('\r\n'),
    );
    await app.tap(find.text('Import calendar'));
    expect(find.text('Add 3 entries?'), findsOneWidget);
    expect(find.textContaining('Only its first date is added'), findsOneWidget);
    await app.tap(find.text('Add').last);
    expect(events().map((e) => e.title), ['Dentist', 'Club']);
    final pack = app.container.read(tasksProvider).value!.single;
    expect((pack.task.title, pack.subtasks.single.title), ('Pack', 'Socks'));
    await app.dismissCelebrations();
    await app.tap(find.text('Import calendar'));
    expect(find.text('There is nothing new in this file.'), findsOneWidget);

    await tester.runAsync(
      () => app.container
          .read(eventRepositoryProvider)
          .save(EventDraft(title: 'Own', startDay: _today, endDay: _today, hue: Hue.sky)),
    );
    await app.settle();
    await app.tap(find.text('Export calendar'));
    final file = utf8.decode(app.files.saved['vaelo-calendar-2026-07-22.ics']!);
    expect('BEGIN:VEVENT'.allMatches(file), hasLength(3));
    expect('BEGIN:VTODO'.allMatches(file), hasLength(2));
    await app.stop();
  });

  testWidgets('an import can be undone', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    await app.go('/settings/data');
    await app.scrollTo(find.text('Import calendar'));
    app.files.next = utf8.encode(
      'BEGIN:VCALENDAR\nBEGIN:VEVENT\nSUMMARY:A\nDTSTART:20260810T093000\nEND:VEVENT\n'
      'BEGIN:VTODO\nSUMMARY:B\nEND:VTODO\nEND:VCALENDAR',
    );
    await app.tap(find.text('Import calendar'));
    await app.tap(find.text('Add').last);
    expect(app.container.read(eventsProvider).value, hasLength(1));
    await app.tap(find.text('Undo'));
    expect(app.container.read(eventsProvider).value, isEmpty);
    expect(app.container.read(tasksProvider).value, isEmpty);
    expect(app.container.read(trashProvider).value ?? const [], isEmpty);
    await app.stop();
  });

  testWidgets('photos from another app become a note', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    app.system.onShare!(
      SharedPhotos([for (var i = 0; i < 2; i++) (content: _pixel, width: 1, height: 1)]),
    );
    await app.settle();
    expect(app.container.read(notesProvider).value!.single.photos, hasLength(2));
    expect(find.text('Title'), findsOneWidget, reason: 'the note is open');
    await app.stop();
  });

  testWidgets('files from another app find their place', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    Future<void> open(List<int> content) async {
      app.system.onShare!(SharedFile(Uint8List.fromList(content)));
      await app.settle();
    }

    await open(
      utf8.encode(
        'BEGIN:VCALENDAR\r\nBEGIN:VEVENT\r\nSUMMARY:A\r\nDTSTART:20260810T093000\r\n'
        'END:VEVENT\r\nEND:VCALENDAR',
      ),
    );
    expect(find.text('Add 1 entry?'), findsOneWidget);
    await app.tap(find.text('Cancel'));

    await open(
      utf8.encode('Date;Text;Amount\n2026-07-20;Bakery;-4,50\n2026-07-21;Shop;-9,00\n'),
    );
    expect(find.text('Bakery'), findsOneWidget);
    await app.go('/');

    await open(File('test/fixtures/backup_v2.json').readAsBytesSync());
    expect(find.text('What should come back?'), findsOneWidget);
    await app.go('/');

    await open(utf8.encode('%PDF-1.7'));
    expect(find.text('Vaelo cannot open this file.'), findsOneWidget);
    await app.waitForMessages();
    app.system.onShare!(const SharedNothing());
    await app.settle();
    expect(find.text('The file could not be read.'), findsOneWidget);
    await app.stop();
  });

  testWidgets('text from another app becomes a task or a note', (tester) async {
    final app = await AppHarness.start(tester, now: _now);
    app.system.onShare!(const SharedText('Read this\nhttps://example.org'));
    await app.settle();
    expect(find.text('What should it become?'), findsOneWidget);
    await app.tap(find.text('Task').last);
    expect(find.text('Read this'), findsOneWidget);
    await app.tap(find.text('Save').last);
    final task = app.container.read(tasksProvider).value!.single.task;
    expect((task.title, task.description), ('Read this', 'https://example.org'));

    app.system.onShare!(const SharedText('Recipe\nFlour\nWater'));
    await app.settle();
    await app.tap(find.text('Note').last);
    await app.dismissCelebrations();
    final note = app.container.read(notesProvider).value!.single.note;
    expect((note.title, note.plainText), ('Recipe', 'Flour\nWater'));
    expect(label('Undo'), findsOneWidget, reason: 'the note is open');

    app.system.onShare!(const SharedText('   '));
    await app.settle();
    expect(find.text('What should it become?'), findsNothing);
    await app.stop();
  });
}
