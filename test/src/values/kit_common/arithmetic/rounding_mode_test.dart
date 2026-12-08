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

import 'package:fiber_app/src/values/kit_common/arithmetic/rounding_mode.dart';
import 'package:flutter_test/flutter_test.dart';

final class _Expectation {
  final RoundingMode mode;
  final List<int> results;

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
  test('every mode has an expectation', () {
    // Arrange
    final tested = {for (final expectation in _expectations) expectation.mode};

    // Act
    final missing = RoundingMode.values.where((mode) => !tested.contains(mode));

    // Assert
    expect(missing, isEmpty);
  });

  for (final expectation in _expectations) {
    test(
      '${expectation.mode.name} divides positive and negative whole numbers',
      () {
        // Arrange
        final mode = expectation.mode;
        final numerators = [25, 35, 24, 26, -25, -35, -24, -26];

        // Act
        final results = [
          for (final numerator in numerators)
            mode
                .divide(
                  numerator: BigInt.from(numerator),
                  denominator: BigInt.from(10),
                )
                .toInt(),
        ];

        // Assert
        expect(results, expectation.results);
      },
    );
  }
  test('divide by a negative denominator flips both signs first', () {
    // Arrange
    const mode = RoundingMode.floor;

    // Act
    final quotient = mode.divide(
      numerator: BigInt.from(5),
      denominator: BigInt.from(-2),
    );

    // Assert
    expect(quotient, BigInt.from(-3));
  });

  test('divide of an exact quotient keeps it in every mode', () {
    // Arrange
    final numerator = BigInt.from(-12);

    // Act
    final quotients = {
      for (final mode in RoundingMode.values)
        mode.divide(numerator: numerator, denominator: BigInt.from(4)),
    };

    // Assert
    expect(quotients, {BigInt.from(-3)});
  });
}
