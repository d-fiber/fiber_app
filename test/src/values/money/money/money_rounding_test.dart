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

const List<String> _amounts = [
  '2.5',
  '3.5',
  '2.4',
  '2.6',
  '-2.5',
  '-3.5',
  '-2.4',
  '-2.6',
];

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
  for (final expectation in _expectations) {
    test('${expectation.mode.name} rounds positive and negative amounts', () {
      // Arrange
      final mode = expectation.mode;

      // Act
      final results = [
        for (final text in _amounts)
          Money.parse(text: text, currency: .jpy, rounding: mode).minorUnits,
      ];

      // Assert
      expect(results, expectation.results);
    });
  }

  test('a value already on a minor unit is never moved', () {
    // Arrange
    const text = '-12.34';

    // Act
    final results = [
      for (final mode in RoundingMode.values)
        Money.parse(text: text, currency: .eur, rounding: mode).minorUnits,
    ];

    // Assert
    expect(results, everyElement(-1234));
  });

  test('half to even rounds the halves of the cents both ways', () {
    // Arrange
    const texts = ['0.125', '0.135', '-0.125', '-0.135'];

    // Act
    final results = [
      for (final text in texts)
        Money.parse(text: text, currency: .eur).minorUnits,
    ];

    // Assert
    expect(results, [12, 14, -12, -14]);
  });

  test('a product rounds exactly where a double would drift', () {
    // Arrange
    final price = Money.of(amount: 1.005, currency: .usd, rounding: .down);
    final base = Money.of(amount: 10, currency: .eur);

    // Act
    final product = base.multiply(factor: 0.1005, rounding: .halfUp);

    // Assert
    expect(price.minorUnits, 100);
    expect(product.minorUnits, 101, reason: '10 times 0.1005 is 1.005');
  });
}
