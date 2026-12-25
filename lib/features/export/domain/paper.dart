import '../../notes/domain/rich_document.dart';

enum PaperStyle { title, heading, detail, label, body, quote }

/// One paragraph of a printed page or a text file.
class PaperBlock {
  const PaperBlock(this.style, this.text, {this.spans = const []});

  final PaperStyle style;
  final String text;

  /// Formatting inside [text], such as bold words.
  final List<({int start, int end, int mask})> spans;

  Map<String, Object> toMap() => {
    'style': style.name,
    'text': text,
    'spans': [
      for (final span in spans)
        [
          '${span.start}',
          '${span.end}',
          RichDocument.marksOf(span.mask).map((mark) => mark.name).join(' '),
        ],
    ],
  };
}

/// The same content without any formatting.
String paperText(List<PaperBlock> blocks) {
  final text = StringBuffer();
  for (final (index, block) in blocks.indexed) {
    if (index > 0) {
      final gap = switch (block.style) {
        PaperStyle.title || PaperStyle.heading => '\n\n\n',
        PaperStyle.label => '\n\n',
        PaperStyle.detail || PaperStyle.body || PaperStyle.quote => '\n',
      };
      text.write(gap);
    }
    text.write(block.text);
  }
  text.write('\n');
  return '$text';
}
