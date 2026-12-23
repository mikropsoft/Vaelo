import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/core/widgets/fit_text.dart';

import '../support/layout_audit.dart';

void main() {
  Future<double> widthOf(WidgetTester tester, Widget text, {double room = 100}) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Align(
          alignment: Alignment.topLeft,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: room),
            child: text,
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    return tester.getSize(find.byWidget(text)).width;
  }

  const style = TextStyle(fontSize: 14);

  testWidgets('short text keeps its size', (tester) async {
    expect(await widthOf(tester, const FitText('abc', style: style)), 42);
  });

  testWidgets('a long line shrinks until all of it is visible', (tester) async {
    expect(await widthOf(tester, const FitText('abcdefghij', style: style)), lessThan(100.1));
    expect(auditTexts(tester), isEmpty);
  });

  testWidgets('text is cut only where it would become too small', (tester) async {
    await widthOf(tester, FitText('abcde ' * 20, style: style));
    expect(auditTexts(tester).map((f) => f.flaw), contains(LayoutFlaw.cut));
  });

  testWidgets('words never break in the middle', (tester) async {
    await widthOf(tester, const FitText('a abcdefghij', style: style, maxLines: 2));
    expect(auditTexts(tester), isEmpty);
  });

  testWidgets('text that was made smaller can still be tapped', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: SizedBox(
            width: 100,
            child: GestureDetector(
              onTap: () => taps++,
              child: const FitText('abcdefghij', style: style),
            ),
          ),
        ),
      ),
    );
    final box = tester.getRect(find.byType(FitText));
    await tester.tapAt(box.centerLeft + const Offset(2, 0));
    await tester.tapAt(box.centerRight - const Offset(2, 0));
    expect(taps, 2);
  });

  testWidgets('titles people typed keep their size when only their lines run out', (
    tester,
  ) async {
    const text = FitText.words('one two three four five six', style: style, maxLines: 2);
    await widthOf(tester, text);
    final painted = tester.getRect(find.byType(Text)).height;
    expect(painted, 28);
  });
}
