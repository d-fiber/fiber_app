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

import 'dart:math';

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/exact_rounding.dart';

const int _rounds = 3000;

String? _mismatch({
  required String label,
  required BigInt expected,
  required Money Function() compute,
}) {
  if (!expected.isValidInt) return null;
  final got = BigInt.from(compute().minorUnits);
  return got == expected ? null : '$label: got $got, expected $expected';
}

void main() {
  for (final rounding in RoundingMode.values) {
    test('multiply with ${rounding.name} matches the exact reference', () {
      // Arrange
      final random = Random(10 + rounding.index);
      final wrong = <String>[];

      // Act
      for (var round = 0; round < _rounds; round++) {
        final amount = Money.minor(
          minorUnits: randomMinorUnits(random),
          currency: .eur,
        );
        final factor = ExactFactor.random(random);
        final expected = exactRounding(
          numerator:
              BigInt.from(amount.minorUnits) * BigInt.from(factor.unscaled),
          denominator: factor.denominator,
          rounding: rounding,
        );
        final mismatch = _mismatch(
          label: '$amount x ${factor.value}',
          expected: expected,
          compute: () =>
              amount.multiply(factor: factor.value, rounding: rounding),
        );
        if (mismatch != null) {
          wrong.add(mismatch);
        }
      }

      // Assert
      expect(wrong, isEmpty);
    });

    test('divide with ${rounding.name} matches the exact reference', () {
      // Arrange
      final random = Random(20 + rounding.index);
      final wrong = <String>[];

      // Act
      for (var round = 0; round < _rounds; round++) {
        final amount = Money.minor(
          minorUnits: randomMinorUnits(random),
          currency: .eur,
        );
        final factor = ExactFactor.random(random);
        if (factor.unscaled == 0) continue;
        final expected = exactRounding(
          numerator: BigInt.from(amount.minorUnits) * factor.denominator,
          denominator: BigInt.from(factor.unscaled),
          rounding: rounding,
        );
        final mismatch = _mismatch(
          label: '$amount / ${factor.value}',
          expected: expected,
          compute: () =>
              amount.divide(divisor: factor.value, rounding: rounding),
        );
        if (mismatch != null) {
          wrong.add(mismatch);
        }
      }

      // Assert
      expect(wrong, isEmpty);
    });

    test('percent with ${rounding.name} matches the exact reference', () {
      // Arrange
      final random = Random(30 + rounding.index);
      final wrong = <String>[];

      // Act
      for (var round = 0; round < _rounds; round++) {
        final amount = Money.minor(
          minorUnits: randomMinorUnits(random),
          currency: .eur,
        );
        final factor = ExactFactor.random(random);
        final expected = exactRounding(
          numerator:
              BigInt.from(amount.minorUnits) * BigInt.from(factor.unscaled),
          denominator: factor.denominator * BigInt.from(100),
          rounding: rounding,
        );
        final mismatch = _mismatch(
          label: '${factor.value}% of $amount',
          expected: expected,
          compute: () =>
              amount.percent(percent: factor.value, rounding: rounding),
        );
        if (mismatch != null) {
          wrong.add(mismatch);
        }
      }

      // Assert
      expect(wrong, isEmpty);
    });
  }

  test('adding then subtracting gives the amount back', () {
    // Arrange
    final random = Random(40);
    final wrong = <String>[];

    // Act
    for (var round = 0; round < _rounds; round++) {
      final first = Money.minor(
        minorUnits: randomMinorUnits(random),
        currency: .eur,
      );
      final second = Money.minor(
        minorUnits: randomMinorUnits(random),
        currency: .eur,
      );
      final opposite = -first;
      if (first + second - second != first || -opposite != first) {
        wrong.add('$first and $second');
      }
    }

    // Assert
    expect(wrong, isEmpty);
  });

  test('a division by any zero throws the typed error', () {
    // Arrange
    const amount = Money.minor(minorUnits: 1, currency: Currency.eur);

    // Act
    Money integer() => amount.divide(divisor: 0);
    Money positiveZero() => amount / 0.0;
    Money negativeZero() => amount / -0.0;

    // Assert
    expect(integer, throwsA(isA<MoneyDivisionByZeroError>()));
    expect(positiveZero, throwsA(isA<MoneyDivisionByZeroError>()));
    expect(negativeZero, throwsA(isA<MoneyDivisionByZeroError>()));
  });

  test('a factor that is not finite throws the typed error', () {
    // Arrange
    const amount = Money.minor(minorUnits: 1, currency: Currency.eur);

    // Act
    Money nan() => amount.multiply(factor: double.nan);
    Money infinity() => amount.percent(percent: double.infinity);

    // Assert
    expect(nan, throwsA(isA<InvalidAmountError>()));
    expect(infinity, throwsA(isA<InvalidAmountError>()));
  });

  test('the smallest double factor rounds to zero, not to an error', () {
    // Arrange
    const amount = Money.minor(minorUnits: 1, currency: Currency.eur);

    // Act
    final tiny = amount.multiply(factor: 5e-324);
    final up = amount.multiply(factor: 5e-324, rounding: .up);

    // Assert
    expect(tiny, const Money.zero(Currency.eur));
    expect(up, const Money.minor(minorUnits: 1, currency: Currency.eur));
  });
}
