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
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/shown_family.dart';
import '../../../../support/surface_harness.dart';

const SwitchStyle _style = SwitchStyle(
  indicator: IndicatorFacet(trackSize: Size(50, 30), thumbInset: 2),
  motion: MotionFacet(spatial: MotionSpec.timing(duration: Duration(milliseconds: 200))),
  haptics: HapticsFacet(
    rules: <HapticRule>[
      HapticRule(trigger: HapticTrigger.toggleOn, kind: HapticKind.medium),
      HapticRule(trigger: HapticTrigger.toggleOff, kind: HapticKind.light),
    ],
  ),
  sound: SoundFacet(
    rules: <SoundRule>[SoundRule(trigger: SoundTrigger.toggleOn, sound: SoundRef.system(SystemSoundKind.click))],
  ),
  track: ControlPartStyle(
    background: BackgroundFacet(
      fill: States<Fill>(
        normal: Fill.color(Color(0xFF888888)),
        checked: StateValues<Fill>(normal: Fill.color(Color(0xFF0000FF))),
      ),
    ),
  ),
);

Finder get _thumb => find.byType(ControlPart).last;

void main() {
  testWidgets('is as large as the track of its indicator, the size of the switch of iOS without one', (tester) async {
    // Act
    await pumpSurface(
      tester: tester,
      surface: RawSwitch(isOn: false, onChanged: (isOn) {}, style: _style),
    );
    final sized = tester.getSize(find.byType(RawSwitch));
    await pumpSurface(
      tester: tester,
      surface: RawSwitch(isOn: false, onChanged: (isOn) {}, style: const SwitchStyle()),
    );

    // Assert
    expect(sized, const Size(50, 30));
    expect(tester.getSize(find.byType(RawSwitch)), RawSwitch.defaultTrackSize);
  });

  testWidgets('a tap calls onChanged with the other value, and the thumb slides once the screen gives it', (
    tester,
  ) async {
    // Arrange
    final values = <bool>[];
    await pumpSurface(
      tester: tester,
      surface: RawSwitch(isOn: false, onChanged: values.add, style: _style),
    );
    final start = tester.getCenter(_thumb).dx;

    // Act
    await tester.tap(find.byType(RawSwitch));
    await pumpSurface(
      tester: tester,
      surface: RawSwitch(isOn: true, onChanged: values.add, style: _style),
    );
    await tester.pump(const Duration(milliseconds: 100));
    final middle = tester.getCenter(_thumb).dx;
    await tester.pumpAndSettle();

    // Assert
    expect(values, <bool>[true]);
    expect(middle, greaterThan(start));
    expect(tester.getCenter(_thumb).dx, start + 20);
  });

  testWidgets('a drag of the thumb past the middle turns it on, a short one leaves it off', (tester) async {
    // Arrange
    final values = <bool>[];
    await pumpSurface(
      tester: tester,
      surface: RawSwitch(isOn: false, onChanged: values.add, style: _style),
    );

    // Act
    await tester.drag(find.byType(RawSwitch), const Offset(4, 0), touchSlopX: 0);
    await tester.pumpAndSettle();
    await tester.drag(find.byType(RawSwitch), const Offset(30, 0), touchSlopX: 0);
    await tester.pumpAndSettle();

    // Assert
    expect(values, <bool>[true]);
  });

  testWidgets('the space key turns it on through the keyboard', (tester) async {
    // Arrange
    final values = <bool>[];
    final focus = FocusNode();
    addTearDown(focus.dispose);
    await pumpSurface(
      tester: tester,
      surface: RawSwitch(isOn: false, onChanged: values.add, style: _style, focusNode: focus),
    );
    focus.requestFocus();
    await tester.pump();

    // Act
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();

    // Assert
    expect(values, <bool>[true]);
  });

  testWidgets('does not answer when disabled or without onChanged', (tester) async {
    // Arrange
    final values = <bool>[];

    // Act
    await pumpSurface(
      tester: tester,
      surface: RawSwitch(isOn: false, onChanged: values.add, style: _style, isEnabled: false),
    );
    await tester.tap(find.byType(RawSwitch));
    await pumpSurface(
      tester: tester,
      surface: const RawSwitch(isOn: false, onChanged: null, style: _style),
    );
    await tester.tap(find.byType(RawSwitch));

    // Assert
    expect(values, isEmpty);
  });

  testWidgets('is read as a toggle with its label and its value', (tester) async {
    // Arrange
    final semantics = tester.ensureSemantics();

    // Act
    await pumpSurface(
      tester: tester,
      surface: RawSwitch(isOn: true, onChanged: (isOn) {}, style: _style, semanticLabel: 'Sync'),
    );

    // Assert
    expect(
      tester.getSemantics(find.byType(RawSurface).first),
      isSemantics(label: 'Sync', hasToggledState: true, isToggled: true, hasTapAction: true),
    );
    semantics.dispose();
  });

  testWidgets('vibrates for on and off on a phone, and plays the sound of on', (tester) async {
    // Arrange
    showFamily(PlatformFamily.mobile);
    final calls = recordPlatformCalls(tester);
    await pumpSurface(
      tester: tester,
      surface: RawSwitch(isOn: false, onChanged: (isOn) {}, style: _style),
    );

    // Act
    await tester.tap(find.byType(RawSwitch));
    await pumpSurface(
      tester: tester,
      surface: RawSwitch(isOn: true, onChanged: (isOn) {}, style: _style),
    );
    await tester.tap(find.byType(RawSwitch));
    await tester.pumpAndSettle();

    // Assert
    expect(calls, <String>[
      'HapticFeedback.vibrate HapticFeedbackType.mediumImpact',
      'SystemSound.play SystemSoundType.click',
      'HapticFeedback.vibrate HapticFeedbackType.lightImpact',
    ]);
  });

  testWidgets('does not vibrate on a computer', (tester) async {
    // Arrange
    showFamily(PlatformFamily.desktop);
    final calls = recordPlatformCalls(tester);
    await pumpSurface(
      tester: tester,
      surface: RawSwitch(isOn: true, onChanged: (isOn) {}, style: _style),
    );

    // Act
    await tester.tap(find.byType(RawSwitch));
    await tester.pump();

    // Assert
    expect(calls, isEmpty);
  });

  testWidgets('the track takes the checked layer of its fill while on', (tester) async {
    // Act
    await pumpSurface(
      tester: tester,
      surface: RawSwitch(isOn: true, onChanged: (isOn) {}, style: _style),
    );

    // Assert
    final track = tester.widget<ControlPart>(find.byType(ControlPart).first);
    expect(track.isChecked, isTrue);
    expect(track.surfaceStyle.background, _style.track?.background);
    expect(track.surfaceStyle.sizing, const SizingFacet(width: 50, height: 30));
  });

  testWidgets('shows the marks of on and off when the indicator asks for them', (tester) async {
    // Act
    await pumpSurface(
      tester: tester,
      surface: RawSwitch(
        isOn: true,
        onChanged: (isOn) {},
        style: _style.copyWith(
          indicator: () => const IndicatorFacet(isOnOffLabelsShown: true),
          mark: () => const ControlPartStyle(sizing: SizingFacet(width: 2, height: 10)),
        ),
      ),
    );

    // Assert
    expect(find.byType(ControlPart), findsNWidgets(3));
  });
}
