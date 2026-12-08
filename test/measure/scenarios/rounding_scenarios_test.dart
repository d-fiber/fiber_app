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
import 'package:flutter_test/flutter_test.dart';

const List<double> _values = [2.5, 3.5, 2.4, 2.6, -2.5, -3.5, -2.4, -2.6];

final class _Expectation {
  final RoundingMode mode;
  final List<double> results;

  const _Expectation({required this.mode, required this.results});
}

const List<_Expectation> _expectations = [
  _Expectation(mode: .halfUp, results: [3, 4, 2, 3, -3, -4, -2, -3]),
  _Expectation(mode: .halfDown, results: [2, 3, 2, 3, -2, -3, -2, -3]),
  _Expectation(mode: .halfEven, results: [2, 4, 2, 3, -2, -4, -2, -3]),
  _Expectation(mode: .up, results: [3, 4, 3, 3, -3, -4, -3, -3]),
  _Expectation(mode: .down, results: [2, 3, 2, 2, -2, -3, -2, -2]),
  _Expectation(mode: .ceiling, results: [3, 4, 3, 3, -2, -3, -2, -2]),
  _Expectation(mode: .floor, results: [2, 3, 2, 2, -3, -4, -3, -3]),
];

void main() {
  for (final expectation in _expectations) {
    test('${expectation.mode.name} rounds to a whole step like Money', () {
      // Arrange
      final masses = [for (final value in _values) Mass.kilograms(value)];

      // Act
      final rounded = [
        for (final mass in masses)
          mass
              .roundTo(step: Mass.kilograms(1), rounding: expectation.mode)
              .value,
      ];

      // Assert
      expect(rounded, expectation.results);
    });

    test('${expectation.mode.name} rounds a half step of 0.5 kg', () {
      // Arrange
      final masses = [for (final value in _values) Mass.kilograms(value / 2)];

      // Act
      final rounded = [
        for (final mass in masses)
          mass
              .roundTo(step: Mass.kilograms(0.5), rounding: expectation.mode)
              .value,
      ];

      // Assert
      expect(rounded, [for (final result in expectation.results) result / 2]);
    });

    test('${expectation.mode.name} keeps zero and an exact step', () {
      // Arrange
      final measures = [
        Length.meters(0),
        Length.meters(-0.0),
        Length.meters(300),
      ];

      // Act
      final rounded = [
        for (final measure in measures)
          measure.roundTo(step: Length.meters(100), rounding: expectation.mode),
      ];

      // Assert
      expect(rounded, [Length.zero, Length.zero, Length.meters(300)]);
    });

    test('${expectation.mode.name} matches exact integer rounding', () {
      // Arrange
      final thousandths = [for (var k = -5000; k <= 5000; k += 7) k];

      // Act
      final rounded = [
        for (final k in thousandths)
          Length.meters(k / 1000)
              .roundTo(step: Length.meters(0.25), rounding: expectation.mode)
              .value,
      ];

      // Assert
      for (var index = 0; index < thousandths.length; index++) {
        final count = expectation.mode.divide(
          numerator: BigInt.from(thousandths[index]),
          denominator: BigInt.from(250),
        );
        expect(rounded[index], count.toInt() * 0.25);
      }
    });
  }

  test('the default mode is half to even', () {
    // Arrange
    final mass = Mass.kilograms(2.25);

    // Act
    final rounded = mass.roundTo(step: Mass.kilograms(0.5));

    // Assert
    expect(rounded, Mass.kilograms(2));
  });

  test('a decimal half rounds exactly where a double division drifts', () {
    // Arrange
    final mass = Mass.kilograms(1.15);

    // Act
    final rounded = mass.roundTo(step: Mass.kilograms(0.1), rounding: .halfUp);

    // Assert
    expect((1.15 / 0.1).round(), 11);
    expect(rounded.value, 1.2);
  });

  test('a result is the nearest double to a whole count of steps', () {
    // Arrange
    final length = Length.meters(2.31);

    // Act
    final rounded = length.roundTo(step: Length.meters(0.1));

    // Assert
    expect(rounded.value, 2.3);
    expect(23 * 0.1, isNot(2.3));
  });

  test('the result is in the unit of the step', () {
    // Arrange
    final length = Length.meters(1249);

    // Act
    final rounded = length.roundTo(step: Length.kilometers(0.5));

    // Assert
    expect(rounded.unit, LengthUnit.kilometer);
    expect(rounded.value, 1);
  });

  test('rounding to five minutes of arc reads the angle in that unit', () {
    // Arrange
    final angle = Angle.degrees(12.04);

    // Act
    final rounded = angle.roundTo(step: Angle.of(value: 5, unit: .arcminute));

    // Assert
    expect(rounded.value, 720);
  });

  test('a step of zero or below throws an InvalidStepError', () {
    // Arrange
    final length = Length.meters(3);

    // Act
    final calls = [
      () => length.roundTo(step: Length.zero),
      () => length.roundTo(step: Length.meters(-1)),
    ];

    // Assert
    for (final call in calls) {
      expect(call, throwsA(isA<InvalidStepError>()));
    }
  });

  test('a large measure rounds without overflow', () {
    // Arrange
    final far = Length.meters(1e300);

    // Act
    final rounded = far.roundTo(step: Length.meters(0.001));

    // Assert
    expect(rounded.value, 1e300);
  });

  test('a tiny measure rounds to zero or one step', () {
    // Arrange
    final tiny = Length.meters(1e-300);

    // Act
    final down = tiny.roundTo(step: Length.meters(1));
    final up = tiny.roundTo(step: Length.meters(1), rounding: .up);

    // Assert
    expect(down, Length.zero);
    expect(up, Length.meters(1));
  });
}
