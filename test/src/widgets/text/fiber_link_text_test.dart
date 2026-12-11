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

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const TextStyle _style = TextStyle(fontSize: 14, color: Color(0xFF111111));
const Color _link = Color(0xFF1680D1);

Future<void> _pump(WidgetTester tester, Widget link) => tester.pumpWidget(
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
      tester,
      FiberLinkText(
        'Forgot password?',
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
    await _pump(tester, FiberLinkText('Help', style: _style, onTap: () {}));

    // Assert
    expect(tester.widget<Text>(find.text('Help')).style?.color, const Color(0xFF111111));
  });

  testWidgets('shows a hand over the link', (tester) async {
    // Act
    await _pump(tester, FiberLinkText('Help', style: _style, onTap: () {}));

    // Assert
    final region = tester.widget<MouseRegion>(
      find.ancestor(of: find.text('Help'), matching: find.byType(MouseRegion)).first,
    );
    expect(region.cursor, SystemMouseCursors.click);
  });

  testWidgets('draws a disabled link at half opacity and ignores its taps', (tester) async {
    // Arrange
    var taps = 0;
    await _pump(
      tester,
      FiberLinkText('Help', style: _style, onTap: () => taps++, isEnabled: false, isHapticFeedbackOn: false),
    );

    // Act
    await tester.tap(find.text('Help'), warnIfMissed: false);

    // Assert
    expect(tester.widget<Opacity>(find.ancestor(of: find.text('Help'), matching: find.byType(Opacity))).opacity, 0.5);
    expect(taps, 0);
  });
}
