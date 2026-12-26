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

import 'package:fiber_app/web.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/shown_family.dart';

const TextStyle _style = TextStyle(fontSize: 20, color: Color(0xFF111111));
const Color _text = Color(0xFF222222);
const Color _link = Color(0xFF1680D1);

Future<void> _pump({required WidgetTester tester, required Widget text}) => tester.pumpWidget(
  MediaQuery(
    data: const MediaQueryData(size: Size(400, 600)),
    child: Directionality(
      textDirection: TextDirection.ltr,
      child: Align(alignment: Alignment.topLeft, child: text),
    ),
  ),
);

/// The spans of the line drawn by the [RawRichText] on screen.
List<TextSpan> _spansOf(WidgetTester tester) {
  final drawn = tester.widget<RichText>(
    find.descendant(of: find.byType(RawRichText), matching: find.byType(RichText)).first,
  );
  final line = (drawn.text as TextSpan).children!.single as TextSpan;
  return line.children!.whereType<TextSpan>().toList();
}

void main() {
  testWidgets('joins the pieces by a space, unless one already ends with one', (tester) async {
    // Act
    await _pump(
      tester: tester,
      text: const RawRichText(
        items: [
          RichTextItem(text: 'Accept the'),
          RichTextItem(text: 'terms '),
          RichTextItem(text: 'now'),
        ],
        style: _style,
      ),
    );

    // Assert
    expect(find.text('Accept the terms now', findRichText: true), findsOneWidget);
  });

  testWidgets('draws a piece in the text color, a link in the link color, a piece in its own color', (tester) async {
    // Act
    await _pump(
      tester: tester,
      text: RawRichText(
        items: [
          const RichTextItem(text: 'Plain'),
          RichTextItem(text: 'Link', onTap: () {}),
          const RichTextItem(text: 'Own', color: Color(0xFF00FF00)),
        ],
        style: _style,
        color: _text,
        linkColor: _link,
      ),
    );

    // Assert
    final spans = _spansOf(tester);
    expect(spans[0].style?.color, _text);
    expect(spans[1].style?.color, _link);
    expect(spans[2].style?.color, const Color(0xFF00FF00));
  });

  testWidgets('draws a piece in its own style over the one of the line', (tester) async {
    // Act
    await _pump(
      tester: tester,
      text: const RawRichText(
        items: [
          RichTextItem(text: 'Small'),
          RichTextItem(text: 'Big', style: TextStyle(fontSize: 40)),
        ],
        style: _style,
        color: _text,
      ),
    );

    // Assert
    final spans = _spansOf(tester);
    expect(spans[0].style?.fontSize, 20);
    expect(spans[1].style?.fontSize, 40);
    expect(spans[1].style?.color, _text);
  });

  testWidgets('runs the action of a link on a tap', (tester) async {
    // Arrange
    var taps = 0;
    await _pump(
      tester: tester,
      text: RawRichText(
        items: [RichTextItem(text: 'Link', onTap: () => taps++, isHapticFeedbackOn: false)],
        style: _style,
      ),
    );
    final link = _spansOf(tester).single;

    // Act
    (link.recognizer! as TapGestureRecognizer).onTap!();

    // Assert
    expect(taps, 1);
  });

  testWidgets('draws a disabled link at half opacity, with no action', (tester) async {
    // Act
    await _pump(
      tester: tester,
      text: RawRichText(
        items: [RichTextItem(text: 'Link', onTap: () {}, isEnabled: false)],
        style: _style,
        linkColor: _link,
      ),
    );

    // Assert
    final link = _spansOf(tester).single;
    expect(link.recognizer, isNull);
    expect(link.style?.color, _link.withValues(alpha: 0.5));
  });

  testWidgets('leaves the cursor of its links to what lies under them on mobile', (tester) async {
    // Arrange
    showFamily(PlatformFamily.mobile);

    // Act
    await _pump(
      tester: tester,
      text: RawRichText(
        items: [
          RichTextItem(text: 'Link', onTap: () {}),
          RichTextItem(text: 'Off', onTap: () {}, isEnabled: false),
          RichTextItem(
            text: 'Next',
            icon: const IconGlyph(data: IconData(0xe5c8), scale: 1.5),
            onTap: () {},
          ),
        ],
        style: _style,
      ),
    );

    // Assert
    final spans = _spansOf(tester);
    expect(spans[0].mouseCursor, MouseCursor.defer);
    expect(spans[1].mouseCursor, MouseCursor.defer);
    expect(find.descendant(of: find.byType(RawRichText), matching: find.byType(MouseRegion)), findsNothing);
  });

  for (final family in pointerFamilies) {
    testWidgets('shows a hand over a link and the arrow over a disabled one on ${family.name}', (tester) async {
      // Arrange
      showFamily(family);

      // Act
      await _pump(
        tester: tester,
        text: RawRichText(
          items: [
            const RichTextItem(text: 'Plain'),
            RichTextItem(text: 'Link', onTap: () {}),
            RichTextItem(text: 'Off', onTap: () {}, isEnabled: false),
          ],
          style: _style,
        ),
      );

      // Assert
      final spans = _spansOf(tester);
      expect(spans[0].mouseCursor, MouseCursor.defer);
      expect(spans[1].mouseCursor, SystemMouseCursors.click);
      expect(spans[2].mouseCursor, SystemMouseCursors.basic);
    });

    testWidgets('shows a hand over a link with an icon, and the arrow once disabled, on ${family.name}', (
      tester,
    ) async {
      // Arrange
      showFamily(family);
      const icon = IconGlyph(data: IconData(0xe5c8), scale: 1.5);

      // Act
      await _pump(
        tester: tester,
        text: RawRichText(
          items: [
            RichTextItem(text: 'Next', icon: icon, onTap: () {}),
            RichTextItem(text: 'Off', icon: icon, onTap: () {}, isEnabled: false),
            const RichTextItem(text: 'Plain', icon: icon),
          ],
          style: _style,
        ),
      );

      // Assert
      final regions = tester.widgetList<MouseRegion>(
        find.descendant(of: find.byType(RawRichText), matching: find.byType(MouseRegion)),
      );
      expect(regions.map((region) => region.cursor).toList(), [SystemMouseCursors.click, SystemMouseCursors.basic]);
    });
  }

  testWidgets('draws the icon of a piece on its side, and runs its action on a tap of it', (tester) async {
    // Arrange
    var taps = 0;
    await _pump(
      tester: tester,
      text: RawRichText(
        items: [
          RichTextItem(
            text: 'Next',
            icon: const IconGlyph(data: IconData(0xe5c8), scale: 1.5),
            iconPosition: RichTextIconPosition.right,
            onTap: () => taps++,
            isHapticFeedbackOn: false,
          ),
        ],
        style: _style,
        linkColor: _link,
      ),
    );

    // Act
    await tester.tap(find.byType(Icon));

    // Assert
    final icon = tester.widget<Icon>(find.byType(Icon));
    expect(icon.size, 14);
    expect(icon.color, _link);
    expect(tester.getTopLeft(find.byType(Icon)).dx, greaterThan(tester.getTopLeft(find.text('Next')).dx));
    expect(taps, 1);
  });

  testWidgets('disposes the recognizers of its links on each build and when it leaves', (tester) async {
    // Arrange
    final created = <Object>[];
    final disposed = <Object>[];
    void listen(ObjectEvent event) {
      if (event.object is! TapGestureRecognizer) return;
      if (event is ObjectCreated) created.add(event.object);
      if (event is ObjectDisposed) disposed.add(event.object);
    }

    FlutterMemoryAllocations.instance.addListener(listen);
    addTearDown(() => FlutterMemoryAllocations.instance.removeListener(listen));
    Widget line(String text) => RawRichText(
      items: [RichTextItem(text: text, onTap: () {})],
      style: _style,
    );
    await _pump(tester: tester, text: line('One'));
    await _pump(tester: tester, text: line('Two'));

    // Act
    await _pump(tester: tester, text: const SizedBox());

    // Assert
    expect(created, hasLength(2));
    expect(disposed, created);
  });

  test('an item is tappable when it has an action and is enabled', () {
    // Arrange
    void open() {}

    // Act
    final tappable = <bool>[
      RichTextItem(text: 'Terms', onTap: open).isTappable,
      RichTextItem(text: 'Terms', onTap: open, isEnabled: false).isTappable,
      const RichTextItem(text: 'Terms').isTappable,
    ];

    // Assert
    expect(tappable, <bool>[true, false, false]);
  });

  test('tap runs the action of the item', () {
    // Arrange
    var taps = 0;
    final item = RichTextItem(text: 'Terms', onTap: () => taps++, isHapticFeedbackOn: false);

    // Act
    item.tap();

    // Assert
    expect(taps, 1);
  });
}
