// Copyright (C) 2026 Fiber
//
// All rights reserved. This script, including its code and logic, is the
// exclusive property of Fiber. Redistribution, reproduction,
// or modification of any part of this script is strictly prohibited
// without prior written permission from Fiber.
//
// Conditions of use:
// - The code may not be copied, duplicated, or used, in whole or in part,
//   for any purpose without explicit authorization.
// - Redistribution of this code, with or without modification, is not
//   permitted unless expressly agreed upon by Fiber.
// - The name "Fiber" and any associated branding, logos, or
//   trademarks may not be used to endorse or promote derived products
//   or services without prior written approval.
//
// Disclaimer:
// THIS SCRIPT AND ITS CODE ARE PROVIDED "AS IS" WITHOUT WARRANTY OF ANY KIND,
// EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE, OR NON-INFRINGEMENT. IN NO EVENT SHALL
// Fiber BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
// EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING BUT NOT LIMITED TO LOSS OF USE,
// DATA, PROFITS, OR BUSINESS INTERRUPTION) ARISING OUT OF OR RELATED TO THE USE
// OR INABILITY TO USE THIS SCRIPT, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
//
// Unauthorized copying or reproduction of this script, in whole or in part,
// is a violation of applicable intellectual property laws and will result
// in legal action.

import 'package:fiber_app/mobile.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/shown_family.dart';

const TextStyle _style = TextStyle(fontSize: 14, color: Color(0xFF111111));
const Color _link = Color(0xFF1680D1);
final String _long = List<String>.filled(60, 'word').join(' ');

Future<void> _pump({required WidgetTester tester, required Widget text, bool isMotionReduced = false}) =>
    tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(size: const Size(200, 600), disableAnimations: isMotionReduced),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(width: 200, child: text),
          ),
        ),
      ),
    );

void main() {
  testWidgets('draws the text in the style it is given, in the color given over the one of the style', (tester) async {
    // Arrange
    const text = RawText(data: 'Tasks', style: _style, color: Color(0xFF00FF00), decoration: TextDecoration.underline);

    // Act
    await _pump(tester: tester, text: text);

    // Assert
    final drawn = tester.widget<Text>(find.text('Tasks'));
    expect(drawn.style?.fontSize, 14);
    expect(drawn.style?.color, const Color(0xFF00FF00));
    expect(drawn.style?.decoration, TextDecoration.underline);
  });

  testWidgets('keeps the color of the style when it is given none', (tester) async {
    // Act
    await _pump(
      tester: tester,
      text: const RawText(data: 'Tasks', style: _style),
    );

    // Assert
    expect(tester.widget<Text>(find.text('Tasks')).style?.color, const Color(0xFF111111));
  });

  testWidgets('cuts the text to its most characters without splitting an emoji', (tester) async {
    // Act
    await _pump(
      tester: tester,
      text: const RawText(data: 'ab👍🏽cd', style: _style, maxLength: 3),
    );

    // Assert
    expect(find.text('ab👍🏽'), findsOneWidget);
  });

  testWidgets('shows a short text whole with no button', (tester) async {
    // Act
    await _pump(
      tester: tester,
      text: const RawText(
        data: 'Short',
        style: _style,
        readMore: ReadMore.inline(more: 'More', less: 'Less'),
      ),
    );

    // Assert
    expect(find.text('Short'), findsOneWidget);
    expect(find.textContaining('More', findRichText: true), findsNothing);
  });

  testWidgets('ends a long text with the inline button in its color, and opens it on a tap', (tester) async {
    // Arrange
    await _pump(
      tester: tester,
      text: RawText(
        data: _long,
        style: _style,
        readMore: const ReadMore.inline(more: 'More', less: 'Less', maxLines: 2),
        readMoreColor: _link,
      ),
    );
    final closed = find.textContaining(' More', findRichText: true);
    final root = tester.widget<RichText>(closed.first).text as TextSpan;
    final text = root.children!.single as TextSpan;
    final button = text.children!.single as TextSpan;

    // Act
    await tester.tap(closed.first);
    await tester.pumpAndSettle();

    // Assert
    expect(button.style?.color, _link);
    expect(find.textContaining(' Less', findRichText: true), findsWidgets);
  });

  testWidgets('fades a long text under the button, and opens it on a tap of the button', (tester) async {
    // Arrange
    await _pump(
      tester: tester,
      text: RawText(
        data: _long,
        style: _style,
        readMore: const ReadMore.fade(more: 'Read more', maxLines: 2),
      ),
    );
    final closedHeight = tester.getSize(find.byType(RawText)).height;

    // Act
    await tester.tap(find.text('Read more'));
    await tester.pumpAndSettle();

    // Assert
    expect(tester.getSize(find.byType(RawText)).height, greaterThan(closedHeight));
  });

  testWidgets('shows an icon under the text with the icon trigger, and opens the text on a tap of it', (tester) async {
    // Arrange
    const glyph = IconGlyph(data: IconData(0xe5c8), scale: 1.5);
    await _pump(
      tester: tester,
      text: RawText(
        data: _long,
        style: _style,
        readMore: const ReadMore.fade(more: 'Read more', maxLines: 2, trigger: ReadMoreTrigger.icon(glyph)),
      ),
    );
    final closedHeight = tester.getSize(find.byType(RawText)).height;

    // Act
    await tester.tap(find.byType(RawIcon));
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('Read more'), findsNothing);
    expect(tester.getSize(find.byType(RawText)).height, greaterThan(closedHeight));
  });

  for (final readMore in const <ReadMore>[
    ReadMore.inline(more: 'More', less: 'Less', maxLines: 2),
    ReadMore.fade(more: 'More', maxLines: 2),
  ]) {
    testWidgets('opens at once when the system asks for less motion, with ${readMore.runtimeType}', (tester) async {
      // Arrange
      await _pump(
        tester: tester,
        text: RawText(data: _long, style: _style, readMore: readMore),
        isMotionReduced: true,
      );
      final closedHeight = tester.getSize(find.byType(RawText)).height;

      // Act
      await tester.tap(find.textContaining('More', findRichText: true).first);
      await tester.pump();
      await tester.pump();

      // Assert
      expect(tester.getSize(find.byType(RawText)).height, greaterThan(closedHeight));
      expect(tester.hasRunningAnimations, isFalse);
    });
  }

  testWidgets('shows the button of the app instead of its words', (tester) async {
    // Arrange
    await _pump(
      tester: tester,
      text: RawText(
        data: _long,
        style: _style,
        readMore: ReadMore.fade(
          more: 'Read more',
          maxLines: 2,
          trigger: ReadMoreTrigger.custom((_, toggle) => GestureDetector(onTap: toggle, child: const Text('Open'))),
        ),
      ),
    );
    final closedHeight = tester.getSize(find.byType(RawText)).height;

    // Act
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('Read more'), findsNothing);
    expect(tester.getSize(find.byType(RawText)).height, greaterThan(closedHeight));
  });

  testWidgets('adds no cursor over a text that opens on mobile', (tester) async {
    // Arrange
    showFamily(PlatformFamily.mobile);

    // Act
    await _pump(
      tester: tester,
      text: Column(
        children: [
          RawText(
            data: _long,
            style: _style,
            readMore: const ReadMore.inline(more: 'More', less: 'Less', maxLines: 2),
          ),
          RawText(
            data: _long,
            style: _style,
            readMore: const ReadMore.fade(more: 'Read more', maxLines: 2),
          ),
        ],
      ),
    );

    // Assert
    final root = tester.widget<RichText>(find.textContaining(' More', findRichText: true).first).text as TextSpan;
    final button = (root.children!.single as TextSpan).children!.single as TextSpan;
    expect(button.mouseCursor, MouseCursor.defer);
    expect(find.descendant(of: find.byType(RawText), matching: find.byType(MouseRegion)), findsNothing);
  });

  for (final family in pointerFamilies) {
    testWidgets('shows a hand over a text that opens inline on ${family.name}', (tester) async {
      // Arrange
      showFamily(family);

      // Act
      await _pump(
        tester: tester,
        text: RawText(
          data: _long,
          style: _style,
          readMore: const ReadMore.inline(more: 'More', less: 'Less', maxLines: 2),
        ),
      );

      // Assert
      final root = tester.widget<RichText>(find.textContaining(' More', findRichText: true).first).text as TextSpan;
      final button = (root.children!.single as TextSpan).children!.single as TextSpan;
      final regions = tester.widgetList<MouseRegion>(
        find.descendant(of: find.byType(RawText), matching: find.byType(MouseRegion)),
      );
      expect(button.mouseCursor, SystemMouseCursors.click);
      expect(regions.map((region) => region.cursor).toList(), [SystemMouseCursors.click]);
    });

    testWidgets('shows a hand over a fading text and its button on ${family.name}', (tester) async {
      // Arrange
      showFamily(family);

      // Act
      await _pump(
        tester: tester,
        text: RawText(
          data: _long,
          style: _style,
          readMore: const ReadMore.fade(more: 'Read more', maxLines: 2),
        ),
      );

      // Assert
      final regions = tester.widgetList<MouseRegion>(
        find.descendant(of: find.byType(RawText), matching: find.byType(MouseRegion)),
      );
      expect(regions.map((region) => region.cursor).toList(), [SystemMouseCursors.click, SystemMouseCursors.click]);
    });
  }
}
