import '../../notes/domain/rich_document.dart';

enum PaperStyle { title, heading, detail, label, body, quote, photo }

/// One paragraph of a printed page or a text file, or a picture between two.
class PaperBlock {
  const PaperBlock(this.style, this.text, {this.spans = const []}) : photoId = null;

  /// Only a printed page can show it.
  const PaperBlock.photo(int this.photoId)
    : style = PaperStyle.photo,
      text = '',
      spans = const [];

  final PaperStyle style;
  final String text;

  /// Formatting inside [text], such as bold words.
  final List<({int start, int end, int mask})> spans;

  /// Which picture of a note this is.
  final int? photoId;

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
  for (final (index, block) in blocks.where((block) => block.photoId == null).indexed) {
    if (index > 0) {
      final gap = switch (block.style) {
        PaperStyle.title || PaperStyle.heading => '\n\n\n',
        PaperStyle.label => '\n\n',
        PaperStyle.detail || PaperStyle.body || PaperStyle.quote || PaperStyle.photo => '\n',
      };
      text.write(gap);
    }
    text.write(block.text);
  }
  text.write('\n');
  return '$text';
}
