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

import 'package:fiber_app/src/values/kit_common/arithmetic/exact_decimal.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('reads a plain decimal as its digits and its scale', () {
    // Arrange
    const text = '19.99';

    // Act
    final decimal = ExactDecimal.tryParse(text);

    // Assert
    expect(decimal?.unscaled, BigInt.from(1999));
    expect(decimal?.scale, 2);
  });

  test('reads a sign, a bare dot and an exponent', () {
    // Arrange
    const texts = ['-0.5', '.5', '3.', '+3', '1.5e3', '25E-1'];

    // Act
    final values = [
      for (final text in texts) ExactDecimal.tryParse(text)?.toDouble(),
    ];

    // Assert
    expect(values, [-0.5, 0.5, 3, 3, 1500, 2.5]);
  });

  test('refuses a text that is not a plain decimal', () {
    // Arrange
    const texts = ['', '.', '-', '12,50', '1.2.3', '1 000', 'e5', '1e401'];

    // Act
    final decimals = [for (final text in texts) ExactDecimal.tryParse(text)];

    // Assert
    expect(decimals, everyElement(isNull));
  });

  test('reads a double as the shortest decimal that gives it back', () {
    // Arrange
    const value = 0.1;

    // Act
    final decimal = ExactDecimal.ofNum(value);

    // Assert
    expect(decimal?.unscaled, BigInt.one);
    expect(decimal?.denominator, BigInt.from(10));
  });

  test('reads an int as it is and a large double without a fraction', () {
    // Arrange
    const values = <num>[42, 1e21];

    // Act
    final decimals = [for (final value in values) ExactDecimal.ofNum(value)];

    // Assert
    expect(decimals[0]?.unscaled, BigInt.from(42));
    expect(decimals[1]?.unscaled, BigInt.from(10).pow(21));
    expect(decimals[1]?.scale, 0);
  });

  test('gives null for a double that is not finite', () {
    // Arrange
    const values = [double.nan, double.infinity, double.negativeInfinity];

    // Act
    final decimals = [for (final value in values) ExactDecimal.ofNum(value)];

    // Assert
    expect(decimals, everyElement(isNull));
  });

  test('knows when it is zero', () {
    // Arrange
    const texts = ['0', '-0.000', '0.001'];

    // Act
    final zeros = [
      for (final text in texts) ExactDecimal.tryParse(text)?.isZero,
    ];

    // Assert
    expect(zeros, [true, true, false]);
  });
}
