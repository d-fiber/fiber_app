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
import 'package:fiber_app/src/widgets/raw/loader/raw_spinner_painter.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const Color _red = Color(0xFFFF0000);
const Color _blue = Color(0xFF0000FF);

Future<void> _pump({required WidgetTester tester, required Widget spinner}) => tester.pumpWidget(
  Directionality(
    textDirection: TextDirection.ltr,
    child: Center(child: spinner),
  ),
);

RawSpinnerPainter _painterOf(WidgetTester tester) => tester
    .widgetList<CustomPaint>(find.descendant(of: find.byType(RawSpinner), matching: find.byType(CustomPaint)))
    .map((paint) => paint.painter)
    .whereType<RawSpinnerPainter>()
    .single;

void main() {
  testWidgets('draws every kind of loader at each point of its turn', (tester) async {
    for (final kind in LoaderKind.values) {
      // Act
      await _pump(
        tester: tester,
        spinner: RawSpinner(kind: kind, size: 32, fill: const Fill.color(_red), trackFill: const Fill.color(_blue)),
      );
      await tester.pump(const Duration(milliseconds: 250));
      await tester.pump(const Duration(milliseconds: 500));

      // Assert
      expect(tester.takeException(), isNull, reason: '$kind');
      expect(
        tester.renderObject(find.descendant(of: find.byType(RawSpinner), matching: find.byType(CustomPaint))),
        paints..something((method, _) => '$method'.contains('draw')),
        reason: '$kind',
      );
    }
  });

  testWidgets('a linear loader is as long as its size and as high as its stroke', (tester) async {
    // Act
    await _pump(
      tester: tester,
      spinner: const RawSpinner(kind: LoaderKind.linear, size: 100, strokeWidth: 4),
    );

    // Assert
    expect(tester.getSize(find.byType(RawSpinner)), const Size(100, 4));
  });

  testWidgets('takes the size and the color of the icons around it, then a tenth of its size as its stroke', (
    tester,
  ) async {
    // Act
    await _pump(
      tester: tester,
      spinner: const IconTheme(
        data: IconThemeData(size: 40, color: _blue),
        child: RawSpinner(),
      ),
    );

    // Assert
    final painter = _painterOf(tester);
    expect(tester.getSize(find.byType(RawSpinner)), const Size.square(40));
    expect(painter.kind, LoaderKind.circular);
    expect(painter.strokeWidth, 4);
    expect(painter.strokeCap, StrokeCap.round);
    expect(painter.fill, const Fill.color(_blue));
  });

  testWidgets('takes the color of the text when no icon color is around it', (tester) async {
    // Act
    await _pump(
      tester: tester,
      spinner: const DefaultTextStyle(
        style: TextStyle(color: _red),
        child: RawSpinner(),
      ),
    );

    // Assert
    expect(_painterOf(tester).fill, const Fill.color(_red));
    expect(tester.getSize(find.byType(RawSpinner)), const Size.square(24));
  });

  testWidgets('says its label to a screen reader, and nothing without one', (tester) async {
    // Arrange
    final semantics = tester.ensureSemantics();

    // Act
    await _pump(
      tester: tester,
      spinner: const RawSpinner(semanticLabel: 'Loading'),
    );
    final labelled = find.bySemanticsLabel('Loading').evaluate().length;
    await _pump(tester: tester, spinner: const RawSpinner());

    // Assert
    expect(labelled, 1);
    expect(find.bySemanticsLabel('Loading'), findsNothing);
    semantics.dispose();
  });

  testWidgets('turns at its new pace when its period changes', (tester) async {
    // Arrange
    await _pump(
      tester: tester,
      spinner: const RawSpinner(period: Duration(seconds: 2)),
    );
    final first = _painterOf(tester).turn;

    // Act
    await _pump(
      tester: tester,
      spinner: const RawSpinner(period: Duration(milliseconds: 500)),
    );
    await tester.pump(const Duration(milliseconds: 250));

    // Assert
    expect(first.value, closeTo(0.5, 0.01));
  });

  testWidgets('turns twice slower when the system asks for less motion', (tester) async {
    // Arrange
    const spinner = MediaQuery(
      data: MediaQueryData(disableAnimations: true),
      child: RawSpinner(period: Duration(seconds: 1)),
    );

    // Act
    await _pump(tester: tester, spinner: spinner);
    await tester.pump(const Duration(milliseconds: 500));

    // Assert
    expect(_painterOf(tester).turn.value, closeTo(0.25, 0.01));
  });

  testWidgets('stands still when the system asks for less motion and it is not essential', (tester) async {
    // Arrange
    const spinner = MediaQuery(data: MediaQueryData(disableAnimations: true), child: RawSpinner(isEssential: false));

    // Act
    await _pump(tester: tester, spinner: spinner);
    await tester.pump(const Duration(milliseconds: 500));

    // Assert
    expect(_painterOf(tester).turn.value, 0);
    expect(tester.hasRunningAnimations, isFalse);
  });

  test('repaints only when what it draws changes', () {
    // Arrange
    const turn = AlwaysStoppedAnimation<double>(0);
    RawSpinnerPainter painter({double strokeWidth = 2}) => RawSpinnerPainter(
      kind: LoaderKind.circular,
      turn: turn,
      strokeWidth: strokeWidth,
      strokeCap: StrokeCap.round,
      fill: const Fill.color(_red),
      trackFill: null,
      textDirection: TextDirection.ltr,
    );

    // Act
    final isSameRepainted = painter().shouldRepaint(painter());
    final isOtherRepainted = painter().shouldRepaint(painter(strokeWidth: 3));

    // Assert
    expect(isSameRepainted, isFalse);
    expect(isOtherRepainted, isTrue);
  });
}
