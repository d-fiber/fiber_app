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

import '../../../support/surface_harness.dart';

const Color _black = Color(0xFF000000);
const Color _white = Color(0xFFFFFFFF);

SurfaceStyle _style({List<PropertyMotion>? properties}) => SurfaceStyle(
  background: const BackgroundFacet(
    fill: States<Fill>(
      normal: Fill.color(_black),
      selected: StateValues<Fill>(normal: Fill.color(_white)),
      pressed: Fill.color(_white),
    ),
  ),
  effects: const EffectsFacet(opacity: States<double>(normal: 1, selected: StateValues<double>(normal: 0))),
  motion: MotionFacet(
    effects: const MotionSpec.timing(duration: Duration(milliseconds: 1000)),
    properties: properties,
  ),
);

double _red(WidgetTester tester) => (paintOf(tester).look.fill! as ColorFill).color.r;

void main() {
  group('RawSurface with PropertyMotion', () {
    testWidgets('moves a look on its own time while the others follow their channel', (tester) async {
      // Arrange
      final style = _style(
        properties: const <PropertyMotion>[
          PropertyMotion(
            property: AnimatedProperty.fill,
            motion: MotionSpec.timing(duration: Duration(milliseconds: 200)),
          ),
        ],
      );
      await pumpSurface(
        tester: tester,
        surface: RawSurface(style: style, child: content),
      );

      // Act
      await pumpSurface(
        tester: tester,
        surface: RawSurface(style: style, isSelected: true, child: content),
      );
      await tester.pump(const Duration(milliseconds: 100));
      final fill = _red(tester);
      final opacity = paintOf(tester).look.opacity;

      // Assert
      expect(fill, closeTo(0.5, 0.02));
      expect(opacity, closeTo(0.9, 0.02));
    });

    testWidgets('leaves a look to its channel when the change of state is not one of its states', (tester) async {
      // Arrange
      final style = _style(
        properties: const <PropertyMotion>[
          PropertyMotion(
            property: AnimatedProperty.fill,
            states: <StyleState>[StyleState.pressed],
            motion: MotionSpec.timing(duration: Duration(milliseconds: 200)),
          ),
        ],
      );
      await pumpSurface(
        tester: tester,
        surface: RawSurface(style: style, child: content),
      );

      // Act
      await pumpSurface(
        tester: tester,
        surface: RawSurface(style: style, isSelected: true, child: content),
      );
      await tester.pump(const Duration(milliseconds: 100));

      // Assert
      expect(_red(tester), closeTo(0.1, 0.02));
    });

    testWidgets('takes the reverse time of its motion when it leaves its states', (tester) async {
      // Arrange
      final style = _style(
        properties: const <PropertyMotion>[
          PropertyMotion(
            property: AnimatedProperty.fill,
            states: <StyleState>[StyleState.selected],
            motion: MotionSpec.timing(
              duration: Duration(milliseconds: 100),
              reverseDuration: Duration(milliseconds: 400),
            ),
          ),
        ],
      );
      await pumpSurface(
        tester: tester,
        surface: RawSurface(style: style, child: content),
      );
      await pumpSurface(
        tester: tester,
        surface: RawSurface(style: style, isSelected: true, child: content),
      );
      await tester.pumpAndSettle();

      // Act
      await pumpSurface(
        tester: tester,
        surface: RawSurface(style: style, child: content),
      );
      await tester.pump(const Duration(milliseconds: 200));

      // Assert
      expect(_red(tester), closeTo(0.5, 0.02));
    });

    testWidgets('jumps when the system asks for less motion', (tester) async {
      // Arrange
      final style = _style(
        properties: const <PropertyMotion>[
          PropertyMotion(
            property: AnimatedProperty.fill,
            motion: MotionSpec.timing(duration: Duration(milliseconds: 200)),
          ),
        ],
      );
      const media = MediaQueryData(size: Size(400, 600), disableAnimations: true);
      await pumpSurface(
        tester: tester,
        surface: RawSurface(style: style, child: content),
        media: media,
      );

      // Act
      await pumpSurface(
        tester: tester,
        surface: RawSurface(style: style, isSelected: true, child: content),
        media: media,
      );

      // Assert
      expect(_red(tester), 1);
    });
  });
}
