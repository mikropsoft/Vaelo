import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/features/notes/domain/rich_document.dart';

void main() {
  test('formatting survives storage', () {
    final document = RichDocument(text: 'Hello big world')
      ..setMark(6, 9, TextMark.bold, on: true)
      ..setMark(6, 15, TextMark.highlight, on: true);
    final copy = RichDocument.decode(document.encode());
    expect(copy.text, document.text);
    expect(copy.masks, document.masks);
  });

  test('typing keeps the formatting of the rest', () {
    final document = RichDocument(text: 'ab cd')..setMark(3, 5, TextMark.italic, on: true);
    document.replaceText('ab X cd', insertMask: 0, caret: 5);
    expect(document.isMarked(5, 7, TextMark.italic), isTrue);
    expect(document.isMarked(0, 5, TextMark.italic), isFalse);
  });

  test('a repeated letter lands where the caret is', () {
    final document = RichDocument(text: 'aa')..setMark(0, 1, TextMark.bold, on: true);
    document.replaceText('aaa', insertMask: 0, caret: 2);
    expect(document.masks, [1, 0, 0]);
  });

  test('deleting across formats leaves no gaps', () {
    final document = RichDocument(text: 'one two three')
      ..setMark(4, 7, TextMark.bold, on: true)
      ..replaceText('one three', insertMask: 0, caret: 4);
    expect(document.masks.length, document.text.length);
    expect(document.runs.where((r) => r.mask != 0), isEmpty);
  });

  test('an emoji is never cut in half', () {
    final document = RichDocument(text: 'a😀b')..setMark(0, 2, TextMark.bold, on: true);
    final parts = [for (final r in document.runs) document.text.substring(r.start, r.end)];
    expect(parts, ['a😀', 'b']);
  });

  test('unknown content is kept as plain text', () {
    expect(RichDocument.decode('just words').text, 'just words');
    expect(RichDocument.decode('{"other":1}').text, '{"other":1}');
    expect(RichDocument.decode('{"text":"ok","spans":"bad"}').text, isNotEmpty);
  });
}
