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
import 'package:flutter/physics.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FiberCurve', () {
    test('the linear curve keeps the time as it is', () {
      // Arrange
      const curve = FiberCurve.linear;

      // Act
      final value = curve.transform(0.3);

      // Assert
      expect(value, 0.3);
      expect(curve, const FiberLinearCurve());
    });

    test('a cubic curve follows the Bézier curve of Flutter with the same points', () {
      // Arrange
      const curve = FiberCurve.cubic(x1: 0.2, y1: 0, x2: 0, y2: 1);

      // Act
      final value = curve.transform(0.4);

      // Assert
      expect(value, closeTo(const Cubic(0.2, 0, 0, 1).transform(0.4), 1e-9));
      expect(FiberCurve.standard, curve);
    });

    test('copyWith of a cubic curve changes the points given alone', () {
      // Arrange
      const curve = FiberCubicCurve(x1: 0.1, y1: 0.2, x2: 0.3, y2: 0.4);

      // Act
      final changed = curve.copyWith(y2: 1);
      final same = curve.copyWith();

      // Assert
      expect(changed, const FiberCubicCurve(x1: 0.1, y1: 0.2, x2: 0.3, y2: 1));
      expect(same, curve);
    });

    test('a piecewise curve runs straight between its points and holds past its ends', () {
      // Arrange
      const curve = FiberCurve.piecewise(<Offset>[Offset(0, 0), Offset(0.5, 1.2), Offset(1, 1)]);

      // Act
      final values = <double>[curve.transform(0), curve.transform(0.25), curve.transform(0.75), curve.transform(1)];

      // Assert
      expect(values[0], 0);
      expect(values[1], closeTo(0.6, 1e-9));
      expect(values[2], closeTo(1.1, 1e-9));
      expect(values[3], 1);
    });

    test('a piecewise curve with fewer than two points is straight, and a zero span jumps', () {
      // Arrange
      const straight = FiberPiecewiseCurve(<Offset>[Offset(0, 1)]);
      const jump = FiberPiecewiseCurve(<Offset>[Offset(0.2, 0), Offset(0.2, 1), Offset(0.8, 1)]);
      const short = FiberPiecewiseCurve(<Offset>[Offset(0, 0), Offset(0.5, 0.5)]);

      // Act
      final values = <double>[straight.transform(0.4), jump.transform(0.2), short.transform(0.9)];

      // Assert
      expect(values, <double>[0.4, 0, 0.5]);
      expect(jump.transformInternal(0.2), 0);
      expect(jump.transformInternal(0.200001), closeTo(1, 1e-9));
    });

    test('a stepped curve jumps as each jump kind of CSS says', () {
      // Arrange
      const end = FiberCurve.steps(4);
      const start = FiberStepsCurve(4, jump: FiberStepJump.start);
      const none = FiberStepsCurve(4, jump: FiberStepJump.none);
      const both = FiberStepsCurve(3, jump: FiberStepJump.both);
      const single = FiberStepsCurve(1, jump: FiberStepJump.none);

      // Act
      final values = <double>[
        end.transform(0),
        end.transform(0.3),
        start.transform(0),
        start.transform(0.3),
        none.transform(0.5),
        none.transform(1),
        both.transform(0),
        both.transform(1),
        single.transform(0.5),
        single.transform(1),
      ];

      // Assert
      expect(values, <double>[0, 0.25, 0.25, 0.5, 2 / 3, 1, 0.25, 1, 0, 1]);
    });

    test('copyWith of a stepped curve sets and clears the jump', () {
      // Arrange
      const curve = FiberStepsCurve(2, jump: FiberStepJump.start);

      // Act
      final changed = curve.copyWith(count: 3);
      final cleared = curve.copyWith(jump: () => null);

      // Assert
      expect(changed, const FiberStepsCurve(3, jump: FiberStepJump.start));
      expect(cleared, const FiberStepsCurve(2));
    });

    test('the presets of the web and of Material 3 are cubic curves', () {
      // Arrange
      const presets = <FiberCurve>[
        FiberCurve.ease,
        FiberCurve.easeIn,
        FiberCurve.easeOut,
        FiberCurve.easeInOut,
        FiberCurve.standardAccelerate,
        FiberCurve.standardDecelerate,
        FiberCurve.emphasizedAccelerate,
        FiberCurve.emphasizedDecelerate,
      ];

      // Act
      final ends = <double>[for (final preset in presets) preset.transform(1)];

      // Assert
      expect(presets, everyElement(isA<FiberCubicCurve>()));
      expect(ends, everyElement(1));
    });
  });

  group('FiberMotionSpec', () {
    test('a timing motion holds its values and copyWith sets and clears them', () {
      // Arrange
      const spec = FiberMotionSpec.timing(
        duration: Duration(milliseconds: 200),
        reverseDuration: Duration(milliseconds: 100),
        curve: FiberCurve.ease,
        reverseCurve: FiberCurve.easeIn,
        delay: Duration(milliseconds: 50),
      );

      // Act
      const timing = spec as FiberTimingMotion;
      final changed = timing.copyWith(delay: () => null, curve: () => FiberCurve.linear);

      // Assert
      expect(changed.delay, isNull);
      expect(changed.curve, FiberCurve.linear);
      expect(changed.duration, timing.duration);
      expect(changed.reverseDuration, timing.reverseDuration);
      expect(changed.reverseCurve, timing.reverseCurve);
      expect(timing.copyWith(), timing);
    });

    test('a spring gives the spring Flutter simulates, half a second with no bounce by default', () {
      // Arrange
      const plain = FiberMotionSpec.spring();
      const bouncy = FiberSpringMotion(duration: Duration(milliseconds: 300), bounce: 0.3);

      // Act
      final description = (plain as FiberSpringMotion).toSpringDescription();
      final bouncyDescription = bouncy.toSpringDescription();

      // Assert
      final expected = SpringDescription.withDurationAndBounce();
      final expectedBouncy = SpringDescription.withDurationAndBounce(
        duration: const Duration(milliseconds: 300),
        bounce: 0.3,
      );
      expect(description.stiffness, closeTo(expected.stiffness, 1e-9));
      expect(description.damping, closeTo(expected.damping, 1e-9));
      expect(bouncyDescription.stiffness, closeTo(expectedBouncy.stiffness, 1e-9));
      expect(bouncyDescription.damping, closeTo(expectedBouncy.damping, 1e-9));
      expect(bouncy.copyWith(bounce: () => null), const FiberSpringMotion(duration: Duration(milliseconds: 300)));
      expect(
        bouncy.copyWith(delay: () => Duration.zero, duration: () => null),
        const FiberSpringMotion(bounce: 0.3, delay: Duration.zero),
      );
    });

    test('keyframes give a curve through each value, each taking its share of the time', () {
      // Arrange
      const spec = FiberKeyframesMotion(
        keyframes: <FiberKeyframe>[
          FiberKeyframe(value: 1.2),
          FiberKeyframe(value: 1, weight: 3, curve: FiberCurve.linear),
        ],
        duration: Duration(milliseconds: 400),
      );

      // Act
      final curve = spec.toCurve();

      // Assert
      expect(curve.transform(0), 0);
      expect(curve.transform(0.25), closeTo(1.2, 1e-9));
      expect(curve.transform(0.125), closeTo(0.6, 1e-9));
      expect(curve.transform(1), closeTo(1, 1e-9));
    });

    test('keyframes with no frame are straight, and with no weight end on the last value', () {
      // Arrange
      const empty = FiberKeyframesMotion(keyframes: <FiberKeyframe>[]);
      const weightless = FiberKeyframesMotion(keyframes: <FiberKeyframe>[FiberKeyframe(value: 0.5, weight: 0)]);
      const zeroFirst = FiberKeyframesMotion(
        keyframes: <FiberKeyframe>[FiberKeyframe(value: 0.3, weight: 0), FiberKeyframe(value: 1)],
      );

      // Act
      final values = <double>[
        empty.toCurve().transform(0.4),
        weightless.toCurve().transform(0.4),
        zeroFirst.toCurve().transform(0),
      ];

      // Assert
      expect(values[0], 0.4);
      expect(values[1], 0.5);
      expect(values[2], closeTo(0.3, 1e-9));
    });

    test('copyWith of keyframes and of a repeat change the values given alone', () {
      // Arrange
      const keyframes = FiberMotionSpec.keyframes(
        keyframes: <FiberKeyframe>[FiberKeyframe(value: 1)],
        delay: Duration(milliseconds: 10),
      );
      const repeat = FiberMotionSpec.repeat(spec: keyframes, count: 3, isReversed: true);

      // Act
      final changedFrames = (keyframes as FiberKeyframesMotion).copyWith(
        duration: () => const Duration(seconds: 1),
        delay: () => null,
      );
      final changedRepeat = (repeat as FiberRepeatMotion).copyWith(count: () => null);

      // Assert
      expect(changedFrames.duration, const Duration(seconds: 1));
      expect(changedFrames.delay, isNull);
      expect(changedFrames.keyframes, keyframes.keyframes);
      expect(changedRepeat, const FiberRepeatMotion(spec: keyframes, isReversed: true));
      expect(
        changedRepeat.copyWith(spec: const FiberThemedMotion(FiberSpringToken.fastEffects), isReversed: () => null),
        const FiberRepeatMotion(spec: FiberMotionSpec.themed(FiberSpringToken.fastEffects)),
      );
      expect(keyframes.copyWith(keyframes: const <FiberKeyframe>[]).keyframes, isEmpty);
    });

    test('a themed motion names a spring of the theme', () {
      // Arrange
      const spec = FiberMotionSpec.themed(FiberSpringToken.defaultSpatial);

      // Act
      final token = (spec as FiberThemedMotion).token;

      // Assert
      expect(token, FiberSpringToken.defaultSpatial);
      expect(spec, isNot(const FiberMotionSpec.themed(FiberSpringToken.slowSpatial)));
    });
  });
}
