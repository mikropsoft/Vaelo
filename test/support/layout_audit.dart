import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/widgets/fit_text.dart';

/// Every route of the app, with items the sample data brings.
const allRoutes = [
  '/',
  '/tasks',
  '/habits',
  '/spaces',
  '/tasks/1',
  '/habits/1',
  '/habits/archive', //
  '/goals',
  '/goals/2',
  '/goals/3',
  '/notes',
  '/notes/1',
  '/notes/3',
  '/notes/new',
  '/notes/new?kind=checklist',
  '/finance',
  '/finance/history',
  '/finance/budgets',
  '/finance/subscriptions',
  '/finance/accounts',
  '/finance/accounts/1',
  '/calendar',
  '/calendar?day=2026-07-26', '/calendar?view=day',
  '/focus',
  '/focus?task=1',
  '/focus/history',
  '/focus/session',
  '/journal',
  '/journal/2026-07-21',
  '/review',
  '/review?week=2026-07-13',
  '/achievements',
  '/achievements/history',
  '/timeline',
  '/statistics',
  '/categories',
  '/categories/tags',
  '/settings',
  '/settings/notifications',
  '/settings/data',
  '/settings/privacy',
  '/settings/about',
  '/settings/errors',
  '/settings/licenses',
  '/settings/trash',
  '/search',
];

enum LayoutFlaw {
  /// Lines are missing, an ellipsis stands in for them.
  cut,

  /// A single word is wider than its room and breaks in the middle.
  split,

  /// Lines stick out above or below the box around them.
  tall,

  /// Shrunk to fit until it is hard to read.
  tiny,
}

/// Letters below this height, in logical pixels, count as too small.
const _smallest = 7.0;

typedef LayoutFinding = ({LayoutFlaw flaw, String text, String detail});

double _longestWord(RenderParagraph paragraph) {
  final painter = TextPainter(
    text: paragraph.text,
    textDirection: paragraph.textDirection,
    textScaler: paragraph.textScaler,
    locale: paragraph.locale,
  );
  final width = longestWord(painter);
  painter.dispose();
  return width;
}

/// Looks at every text that is laid out and reports the ones that suffer.
List<LayoutFinding> auditTexts(WidgetTester tester) {
  final found = <LayoutFinding>[];
  void report(LayoutFlaw flaw, String text, String detail) =>
      found.add((flaw: flaw, text: text.replaceAll('\n', ' '), detail: detail));

  void visit(RenderObject object) {
    if (object is RenderParagraph && object.hasSize) {
      final text = object.text.toPlainText();
      if (text.trim().isNotEmpty) {
        final width = object.size.width;
        if (object.didExceedMaxLines) {
          report(LayoutFlaw.cut, text, 'width ${width.round()}, lines ${object.maxLines}');
        } else {
          if (object.getMaxIntrinsicWidth(double.infinity) > width + 0.6) {
            final word = _longestWord(object);
            if (word > width + 0.6) {
              report(LayoutFlaw.split, text, 'word ${word.round()} in ${width.round()}');
            }
          }
          final height = object.getMaxIntrinsicHeight(width);
          if (height > object.size.height + 1) {
            report(LayoutFlaw.tall, text, '${height.round()} in ${object.size.height.round()}');
          }
        }
        final size = object.textScaler.scale(object.text.style?.fontSize ?? 14);
        final shown = size * object.getTransformTo(null).getMaxScaleOnAxis();
        if (shown < _smallest) report(LayoutFlaw.tiny, text, shown.toStringAsFixed(1));
      }
    }
    object.visitChildren(visit);
  }

  visit(tester.binding.rootElement!.renderObject!);
  return found;
}
