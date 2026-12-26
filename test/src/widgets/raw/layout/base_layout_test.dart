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

const Color _line = Color(0xFF2B303B);

Future<void> _pump({required WidgetTester tester, required Widget child}) => tester.pumpWidget(
  Directionality(
    textDirection: TextDirection.ltr,
    child: Center(child: SizedBox(width: 200, height: 100, child: child)),
  ),
);

void main() {
  group('RawGap', () {
    testWidgets('takes its extent down a column and no width', (tester) async {
      // Act
      await _pump(
        tester: tester,
        child: const Column(mainAxisSize: MainAxisSize.min, children: <Widget>[RawGap(extent: 12)]),
      );

      // Assert
      expect(tester.getSize(find.byType(RawGap)), const Size(0, 12));
    });

    testWidgets('takes its extent along a row when horizontal', (tester) async {
      // Act
      await _pump(
        tester: tester,
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[RawGap(extent: 8, axis: Axis.horizontal)],
        ),
      );

      // Assert
      expect(tester.getSize(find.byType(RawGap)), const Size(8, 0));
    });
  });

  group('RawSeparator', () {
    testWidgets('draws a line across a column with its space above and under it', (tester) async {
      // Act
      await _pump(
        tester: tester,
        child: const Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[RawSeparator(color: _line, space: 16, indent: 10)],
        ),
      );

      // Assert
      expect(tester.getSize(find.byType(RawSeparator)), const Size(200, 33));
      final line = tester.widget<Container>(find.byType(Container));
      expect(line.color, _line);
      expect(line.margin, const EdgeInsetsDirectional.only(start: 10, top: 16, bottom: 16));
    });

    testWidgets('draws a line down a row when horizontal', (tester) async {
      // Act
      await _pump(
        tester: tester,
        child: const Row(
          children: <Widget>[RawSeparator(color: _line, thickness: 2, space: 4, axis: Axis.horizontal)],
        ),
      );

      // Assert
      expect(tester.getSize(find.byType(RawSeparator)), const Size(10, 100));
    });
  });
}
