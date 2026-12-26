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

const CheckboxStyle _style = CheckboxStyle(
  indicator: IndicatorFacet(trackSize: Size(20, 20), mark: Mark.cross, markStrokeWidth: 3),
  motion: MotionFacet(pathMotion: MotionSpec.timing(duration: Duration(milliseconds: 200))),
  haptics: HapticsFacet(
    rules: <HapticRule>[
      HapticRule(trigger: HapticTrigger.toggleOn, kind: HapticKind.selection),
      HapticRule(trigger: HapticTrigger.toggleOff, kind: HapticKind.selection),
    ],
  ),
  mark: ControlPartStyle(background: BackgroundFacet(fill: States<Fill>.all(Fill.color(Color(0xFF00FF00))))),
);

MarkPainter _painterOf(WidgetTester tester) => tester
    .widgetList<CustomPaint>(find.byType(CustomPaint))
    .map((paint) => paint.painter)
    .whereType<MarkPainter>()
    .single;

void main() {
  testWidgets('draws the mark of its indicator in the fill of its mark part once checked', (tester) async {
    // Act
    await pumpSurface(
      tester: tester,
      surface: RawCheckbox(isChecked: true, onChanged: (isChecked) {}, style: _style),
    );

    // Assert
    final painter = _painterOf(tester);
    expect(tester.getSize(find.byType(RawCheckbox)), const Size(20, 20));
    expect(painter.mark, Mark.cross);
    expect(painter.color, const Color(0xFF00FF00));
    expect(painter.strokeWidth, 3);
    expect(painter.progress, 1);
  });

  testWidgets('draws a dash while mixed, and a tap then checks it', (tester) async {
    // Arrange
    final values = <bool>[];
    await pumpSurface(
      tester: tester,
      surface: RawCheckbox(
        isChecked: false,
        isIndeterminate: true,
        onChanged: values.add,
        style: const CheckboxStyle(),
      ),
    );

    // Act
    await tester.tap(find.byType(RawCheckbox));

    // Assert
    expect(_painterOf(tester).mark, Mark.dash);
    expect(tester.getSize(find.byType(RawCheckbox)), RawCheckbox.defaultSize);
    expect(values, <bool>[true]);
  });

  testWidgets('a tap unchecks it, and the mark draws itself once the screen checks it again', (tester) async {
    // Arrange
    final values = <bool>[];
    await pumpSurface(
      tester: tester,
      surface: RawCheckbox(isChecked: false, onChanged: values.add, style: _style),
    );
    expect(_painterOf(tester).progress, 0);

    // Act
    await tester.tap(find.byType(RawCheckbox));
    await pumpSurface(
      tester: tester,
      surface: RawCheckbox(isChecked: true, onChanged: values.add, style: _style),
    );
    await tester.pump(const Duration(milliseconds: 100));
    final halfway = _painterOf(tester).progress;
    await tester.pumpAndSettle();

    // Assert
    expect(values, <bool>[true]);
    expect(halfway, inExclusiveRange(0, 1));
    expect(_painterOf(tester).progress, 1);
  });

  testWidgets('the enter key toggles it through the keyboard, and a disabled one does not answer', (tester) async {
    // Arrange
    final values = <bool>[];
    final focus = FocusNode();
    addTearDown(focus.dispose);
    await pumpSurface(
      tester: tester,
      surface: RawCheckbox(isChecked: true, onChanged: values.add, style: _style, focusNode: focus),
    );
    focus.requestFocus();
    await tester.pump();

    // Act
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await pumpSurface(
      tester: tester,
      surface: RawCheckbox(isChecked: true, onChanged: values.add, style: _style, isEnabled: false),
    );
    await tester.tap(find.byType(RawCheckbox));

    // Assert
    expect(values, <bool>[false]);
  });

  testWidgets('is read as a checked checkbox with its label', (tester) async {
    // Arrange
    final semantics = tester.ensureSemantics();

    // Act
    await pumpSurface(
      tester: tester,
      surface: RawCheckbox(isChecked: true, onChanged: (isChecked) {}, style: _style, semanticLabel: 'Done'),
    );

    // Assert
    expect(
      tester.getSemantics(find.byType(RawSurface).first),
      isSemantics(label: 'Done', hasCheckedState: true, isChecked: true),
    );
    semantics.dispose();
  });

  testWidgets('is read as mixed while indeterminate', (tester) async {
    // Arrange
    final semantics = tester.ensureSemantics();

    // Act
    await pumpSurface(
      tester: tester,
      surface: RawCheckbox(isChecked: false, isIndeterminate: true, onChanged: (isChecked) {}, style: _style),
    );

    // Assert
    expect(
      tester.getSemantics(find.byType(RawSurface).first),
      isSemantics(hasCheckedState: true, isCheckStateMixed: true),
    );
    semantics.dispose();
  });

  testWidgets('vibrates on a phone as it toggles', (tester) async {
    // Arrange
    showFamily(PlatformFamily.mobile);
    final calls = recordPlatformCalls(tester);
    await pumpSurface(
      tester: tester,
      surface: RawCheckbox(isChecked: false, onChanged: (isChecked) {}, style: _style),
    );

    // Act
    await tester.tap(find.byType(RawCheckbox));
    await tester.pump();

    // Assert
    expect(calls, <String>['HapticFeedback.vibrate HapticFeedbackType.selectionClick']);
  });

  testWidgets('its parts take the checked and the mixed layers of the checkbox', (tester) async {
    // Act
    await pumpSurface(
      tester: tester,
      surface: RawCheckbox(isChecked: true, isIndeterminate: true, onChanged: (isChecked) {}, style: _style),
    );

    // Assert
    final track = tester.widget<ControlPart>(find.byType(ControlPart));
    expect(track.isChecked, isTrue);
    expect(track.isIndeterminate, isTrue);
  });
}
