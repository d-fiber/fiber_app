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
import 'package:fiber_app/src/widgets/raw/control/parts/control_part.dart';
import 'package:fiber_app/src/widgets/raw/control/parts/mark_painter.dart';
import 'package:flutter/widgets.dart' hide Text;
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/shown_family.dart';
import '../../../../support/surface_harness.dart';

const RadioStyle _style = RadioStyle(
  indicator: IndicatorFacet(trackSize: Size(24, 24)),
  motion: MotionFacet(spatial: MotionSpec.timing(duration: Duration(milliseconds: 200))),
  haptics: HapticsFacet(
    rules: <HapticRule>[HapticRule(trigger: HapticTrigger.select, kind: HapticKind.selection)],
  ),
  mark: ControlPartStyle(sizing: SizingFacet(width: 10, height: 10)),
);

double _scaleOf(WidgetTester tester) => tester
    .widget<Transform>(find.ancestor(of: find.byType(ControlPart).last, matching: find.byType(Transform)).first)
    .transform
    .storage[0];

void main() {
  testWidgets('shows the dot of its mark part once selected, grown in by its spatial motion', (tester) async {
    // Arrange
    await pumpSurface(
      tester: tester,
      surface: RawRadioButton(isSelected: false, onSelected: () {}, style: _style),
    );
    final unselected = _scaleOf(tester);

    // Act
    await pumpSurface(
      tester: tester,
      surface: RawRadioButton(isSelected: true, onSelected: () {}, style: _style),
    );
    await tester.pump(const Duration(milliseconds: 100));
    final halfway = _scaleOf(tester);
    await tester.pumpAndSettle();

    // Assert
    expect(tester.getSize(find.byType(RawRadioButton)), const Size(24, 24));
    expect(unselected, 0);
    expect(halfway, inExclusiveRange(0, 1));
    expect(_scaleOf(tester), 1);
    expect(tester.getSize(find.byType(ControlPart).last), const Size(10, 10));
  });

  testWidgets('a tap picks the choice once, and a selected one does not call again', (tester) async {
    // Arrange
    var picks = 0;
    await pumpSurface(
      tester: tester,
      surface: RawRadioButton(isSelected: false, onSelected: () => picks++, style: _style),
    );

    // Act
    await tester.tap(find.byType(RawRadioButton));
    await pumpSurface(
      tester: tester,
      surface: RawRadioButton(isSelected: true, onSelected: () => picks++, style: _style),
    );
    await tester.tap(find.byType(RawRadioButton));
    await pumpSurface(
      tester: tester,
      surface: RawRadioButton(isSelected: false, onSelected: () => picks++, style: _style, isEnabled: false),
    );
    await tester.tap(find.byType(RawRadioButton));

    // Assert
    expect(picks, 1);
  });

  testWidgets('paints another mark of the indicator in place of the dot', (tester) async {
    // Act
    await pumpSurface(
      tester: tester,
      surface: RawRadioButton(
        isSelected: true,
        onSelected: () {},
        style: const RadioStyle(
          indicator: IndicatorFacet(mark: Mark.check, markColor: States<Color>.all(Color(0xFF123456))),
        ),
      ),
    );

    // Assert
    final painter = tester
        .widgetList<CustomPaint>(find.byType(CustomPaint))
        .map((paint) => paint.painter)
        .whereType<MarkPainter>()
        .single;
    expect(painter.mark, Mark.check);
    expect(painter.color, const Color(0xFF123456));
    expect(tester.getSize(find.byType(RawRadioButton)), RawRadioButton.defaultSize);
  });

  testWidgets('is read as a checked radio button of a group', (tester) async {
    // Arrange
    final semantics = tester.ensureSemantics();

    // Act
    await pumpSurface(
      tester: tester,
      surface: RawRadioButton(isSelected: true, onSelected: () {}, style: _style, semanticLabel: 'By date'),
    );

    // Assert
    expect(
      tester.getSemantics(find.byType(RawSurface).first),
      isSemantics(label: 'By date', hasCheckedState: true, isChecked: true, isInMutuallyExclusiveGroup: true),
    );
    semantics.dispose();
  });

  testWidgets('vibrates on a phone as it is picked', (tester) async {
    // Arrange
    showFamily(PlatformFamily.mobile);
    final calls = recordPlatformCalls(tester);
    await pumpSurface(
      tester: tester,
      surface: RawRadioButton(isSelected: false, onSelected: () {}, style: _style),
    );

    // Act
    await tester.tap(find.byType(RawRadioButton));
    await tester.pump();

    // Assert
    expect(calls, <String>['HapticFeedback.vibrate HapticFeedbackType.selectionClick']);
  });
}
