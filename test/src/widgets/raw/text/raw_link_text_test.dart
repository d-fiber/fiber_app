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

Future<void> _pump({required WidgetTester tester, required Widget link}) => tester.pumpWidget(
  MediaQuery(
    data: const MediaQueryData(size: Size(400, 600)),
    child: Directionality(
      textDirection: TextDirection.ltr,
      child: Align(alignment: Alignment.topLeft, child: link),
    ),
  ),
);

void main() {
  testWidgets('draws the link in its color and decoration, and runs its action on a tap', (tester) async {
    // Arrange
    var taps = 0;
    await _pump(
      tester: tester,
      link: RawLinkText(
        data: 'Forgot password?',
        style: _style,
        color: _link,
        decoration: TextDecoration.underline,
        onTap: () => taps++,
        isHapticFeedbackOn: false,
      ),
    );

    // Act
    await tester.tap(find.text('Forgot password?'));

    // Assert
    final drawn = tester.widget<Text>(find.text('Forgot password?'));
    expect(drawn.style?.color, _link);
    expect(drawn.style?.decoration, TextDecoration.underline);
    expect(taps, 1);
  });

  testWidgets('keeps the color of the style when it is given none', (tester) async {
    // Act
    await _pump(
      tester: tester,
      link: RawLinkText(data: 'Help', style: _style, onTap: () {}),
    );

    // Assert
    expect(tester.widget<Text>(find.text('Help')).style?.color, const Color(0xFF111111));
  });

  testWidgets('adds no cursor over the link on mobile', (tester) async {
    // Arrange
    showFamily(PlatformFamily.mobile);

    // Act
    await _pump(
      tester: tester,
      link: RawLinkText(data: 'Help', style: _style, onTap: () {}),
    );

    // Assert
    expect(find.descendant(of: find.byType(RawLinkText), matching: find.byType(MouseRegion)), findsNothing);
  });

  for (final family in pointerFamilies) {
    testWidgets('shows a hand over the link on ${family.name}', (tester) async {
      // Arrange
      showFamily(family);

      // Act
      await _pump(
        tester: tester,
        link: RawLinkText(data: 'Help', style: _style, onTap: () {}),
      );

      // Assert
      final region = tester.widget<MouseRegion>(
        find.descendant(of: find.byType(RawLinkText), matching: find.byType(MouseRegion)),
      );
      expect(region.cursor, SystemMouseCursors.click);
    });

    testWidgets('keeps the arrow of the system over a disabled link on ${family.name}', (tester) async {
      // Arrange
      showFamily(family);

      // Act
      await _pump(
        tester: tester,
        link: RawLinkText(data: 'Help', style: _style, onTap: () {}, isEnabled: false),
      );

      // Assert
      final region = tester.widget<MouseRegion>(
        find.descendant(of: find.byType(RawLinkText), matching: find.byType(MouseRegion)),
      );
      expect(region.cursor, SystemMouseCursors.basic);
    });
  }

  testWidgets('draws a disabled link at half opacity and ignores its taps', (tester) async {
    // Arrange
    var taps = 0;
    await _pump(
      tester: tester,
      link: RawLinkText(data: 'Help', style: _style, onTap: () => taps++, isEnabled: false, isHapticFeedbackOn: false),
    );

    // Act
    await tester.tap(find.text('Help'), warnIfMissed: false);

    // Assert
    expect(tester.widget<Opacity>(find.ancestor(of: find.text('Help'), matching: find.byType(Opacity))).opacity, 0.5);
    expect(taps, 0);
  });
}
