import '../../../core/domain/day.dart';
import '../../../core/l10n/formats.dart';
import '../../journal/domain/journal.dart';
import '../../notes/domain/note.dart';
import '../../notes/domain/rich_document.dart';
import 'paper.dart';

/// Turns notes and journal entries into pages for reading outside of Vaelo.
/// Texts that need the interface are passed in.
class WrittenPages {
  const WrittenPages({
    required this.formats,
    required this.moodName,
    required this.question,
    required this.categoryName,
  });

  final Formats formats;
  final String Function(Mood mood) moodName;
  final String Function(JournalPrompt prompt) question;

  /// Null for things without a category.
  final String? Function(int? id) categoryName;

  static const _open = '☐';
  static const _done = '☑';

  /// Hundreds of [photos] would not fit into the memory of a phone at once, so
  /// they only belong to the pages of a single note.
  List<PaperBlock> notes(Iterable<NoteItem> notes, {bool photos = false}) => [
    for (final note in notes)
      if (!note.isBlank) ...[
        ..._note(note),
        if (photos)
          for (final photo in note.photos) PaperBlock.photo(photo.id),
      ],
  ];

  Iterable<PaperBlock> _note(NoteItem item) sync* {
    final note = item.note;
    if (note.title.trim().isNotEmpty) {
      yield PaperBlock(PaperStyle.heading, note.title.trim());
    }
    yield PaperBlock(
      note.title.trim().isEmpty ? PaperStyle.heading : PaperStyle.detail,
      [
        formats.date(Day.of(note.updatedAt.toLocal())),
        ?categoryName(note.categoryId),
        for (final tag in item.tags) '#${tag.name}',
      ].join('  ·  '),
    );
    if (note.kind == NoteKind.checklist) {
      for (final check in item.checks) {
        if (check.content.trim().isEmpty) continue;
        yield PaperBlock(
          PaperStyle.body,
          '${check.done ? _done : _open} ${check.content.trim()}',
        );
      }
    } else {
      yield* _paragraphs(RichDocument.decode(note.body));
    }
  }

  /// One block for each line. Headings and quotes always cover whole lines.
  Iterable<PaperBlock> _paragraphs(RichDocument document) sync* {
    final end = document.text.trimRight().length;
    var start = 0;
    while (start < end) {
      final line = document.linesAround(start, start);
      final first = line.start == line.end ? 0 : document.masks[line.start];
      yield PaperBlock(
        RichDocument.maskHas(first, TextMark.heading)
            ? PaperStyle.label
            : RichDocument.maskHas(first, TextMark.quote)
            ? PaperStyle.quote
            : PaperStyle.body,
        document.text.substring(line.start, line.end),
        spans: [
          for (final run in document.runs)
            if (run.mask != 0 && run.start < line.end && run.end > line.start)
              (
                start: (run.start < line.start ? line.start : run.start) - line.start,
                end: (run.end > line.end ? line.end : run.end) - line.start,
                mask: run.mask,
              ),
        ],
      );
      start = line.end + 1;
    }
  }

  List<PaperBlock> journal(Iterable<JournalItem> items) => [
    for (final item in items) ..._entry(item),
  ];

  Iterable<PaperBlock> _entry(JournalItem item) sync* {
    final l10n = formats.l10n;
    final entry = item.entry;
    yield PaperBlock(PaperStyle.heading, formats.fullDate(entry.day));
    final facts = [
      if (entry.mood case final mood?) moodName(mood),
      if (entry.rating case final rating?) l10n.journalRatingValue(formats.number(rating)),
    ];
    if (facts.isNotEmpty) yield PaperBlock(PaperStyle.detail, facts.join('  ·  '));
    for (final (label, text) in [
      (l10n.journalHighlight, entry.highlight),
      for (final own in item.own) (own.question.question, own.answer),
      for (final answer in item.answers) (question(answer.prompt), answer.answer),
      (l10n.journalReflection, entry.reflection),
    ]) {
      if (text.trim().isEmpty) continue;
      yield PaperBlock(PaperStyle.label, label);
      for (final line in text.trim().split('\n')) {
        yield PaperBlock(PaperStyle.body, line);
      }
    }
  }
}
