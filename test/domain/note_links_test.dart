import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/features/notes/domain/note.dart';
import 'package:vaelo/features/notes/domain/note_links.dart';
import 'package:vaelo/features/notes/domain/rich_document.dart';

void main() {
  test('addresses are found without what is around them', () {
    List<String> found(String text) => [
      for (final link in linksIn(text)) text.substring(link.start, link.end),
    ];
    expect(found('See https://example.org/a?b=1#c, please.'), ['https://example.org/a?b=1#c']);
    expect(found('(www.example.org) and (https://en.wikipedia.org/wiki/Cat_(animal))'), [
      'www.example.org',
      'https://en.wikipedia.org/wiki/Cat_(animal)',
    ]);
    expect(found('Ends with http://a.example…'), ['http://a.example']);
    expect(found('http:// www. https://nothing example.org'), isEmpty);
    expect(linksIn('WWW.Example.org').single.uri.scheme, 'https');
  });

  test('a text becomes a list and a text again', () {
    final document = RichDocument(text: '• Milk\n\n  Bread \n• Tea');
    document.setMark(19, 22, TextMark.strike, on: true);
    final checks = checksOf(document);
    expect(checks, const [
      NoteCheckDraft(content: 'Milk'),
      NoteCheckDraft(content: 'Bread'),
      NoteCheckDraft(content: 'Tea', done: true),
    ]);
    final back = documentOf([...checks, const NoteCheckDraft(content: ' ')]);
    expect(back.text, '• Milk\n• Bread\n• Tea');
    expect(checksOf(back), checks);
  });
}
