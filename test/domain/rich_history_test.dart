import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/features/notes/domain/rich_document.dart';
import 'package:vaelo/features/notes/presentation/rich_text_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  var now = DateTime(2026, 3, 9, 10);
  RichTextController open(String text) =>
      RichTextController(RichDocument(text: text), clock: () => now);
  void type(RichTextController note, String text) {
    for (final char in text.split('')) {
      final next = note.text + char;
      note.value = TextEditingValue(
        text: next,
        selection: TextSelection.collapsed(offset: next.length),
      );
      now = now.add(const Duration(milliseconds: 200));
    }
  }

  test('words typed in one go are undone in one go', () {
    final note = open('');
    expect((note.canUndo, note.canRedo), (false, false));
    type(note, 'first');
    now = now.add(const Duration(seconds: 3));
    type(note, ' second');
    note.undo();
    expect(note.text, 'first');
    note.undo();
    expect(note.text, '');
    expect((note.canUndo, note.canRedo), (false, true));
    note
      ..redo()
      ..redo();
    expect(note.text, 'first second');
    expect(note.document.text, note.text);
  });

  test('formatting comes back together with its text', () {
    final note = open('one two')
      ..selection = const TextSelection(baseOffset: 0, extentOffset: 3)
      ..toggle(TextMark.bold);
    note.value = const TextEditingValue(selection: TextSelection.collapsed(offset: 0));
    expect(note.document.masks, isEmpty);
    note.undo();
    expect(note.text, 'one two');
    expect(note.document.isMarked(0, 3, TextMark.bold), isTrue);
    note.undo();
    expect(note.document.isMarked(0, 3, TextMark.bold), isFalse);
    note.redo();
    expect(note.document.isMarked(0, 3, TextMark.bold), isTrue);
  });

  test('a list of many lines is one step', () {
    final note = open('a\nb\nc')
      ..selection = const TextSelection(baseOffset: 0, extentOffset: 5)
      ..toggleBullets();
    expect(note.text, '• a\n• b\n• c');
    note.undo();
    expect(note.text, 'a\nb\nc');
    expect(note.canUndo, isFalse);
  });

  test('new typing ends the way forward, and moving the caret changes nothing', () {
    final note = open('');
    type(note, 'abc');
    note
      ..undo()
      ..selection = const TextSelection.collapsed(offset: 0);
    expect(note.canRedo, isTrue);
    type(note, 'x');
    expect(note.canRedo, isFalse);
  });

  test('only so much is remembered', () {
    final note = open('');
    for (var i = 0; i < 150; i++) {
      type(note, 'x');
      now = now.add(const Duration(seconds: 2));
    }
    var steps = 0;
    while (note.canUndo) {
      note.undo();
      steps++;
    }
    expect(steps, 100);
    expect(note.text, 'x' * 50);
  });
}
