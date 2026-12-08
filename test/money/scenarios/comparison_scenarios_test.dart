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

void main() {
  test('equality, hash code and compareTo agree', () {
    // Arrange
    final random = Random(60);
    final wrong = <String>[];

    // Act
    for (var round = 0; round < 10000; round++) {
      final first = Money.minor(
        minorUnits: randomMinorUnits(random),
        currency: .eur,
      );
      final second = random.nextBool()
          ? Money.minor(minorUnits: first.minorUnits, currency: .eur)
          : Money.minor(minorUnits: randomMinorUnits(random), currency: .eur);
      final isEqual = first == second;
      final isSameOrder = first.compareTo(second) == 0;
      final isSameHash = first.hashCode == second.hashCode;
      if (isEqual != isSameOrder || (isEqual && !isSameHash)) {
        wrong.add('$first and $second');
      }
    }

    // Assert
    expect(wrong, isEmpty);
  });

  test('compareTo orders as the minor units do', () {
    // Arrange
    final random = Random(61);
    final amounts = [
      for (var index = 0; index < 1000; index++)
        Money.minor(minorUnits: randomMinorUnits(random), currency: .eur),
    ];

    // Act
    final sorted = [...amounts]..sort();

    // Assert
    expect(
      sorted.map((amount) => amount.minorUnits),
      [...amounts.map((amount) => amount.minorUnits)]..sort(),
    );
  });

  test('amounts in two currencies are never equal and never compared', () {
    // Arrange
    const euro = Money.minor(minorUnits: 100, currency: Currency.eur);
    const dollar = Money.minor(minorUnits: 100, currency: Currency.usd);

    // Act
    final isEqual = euro == dollar;
    final mixes = <String, Object? Function()>{
      '+': () => euro + dollar,
      '-': () => euro - dollar,
      '<': () => euro < dollar,
      '<=': () => euro <= dollar,
      '>': () => euro > dollar,
      '>=': () => euro >= dollar,
      'compareTo': () => euro.compareTo(dollar),
      'min': () => euro.min(dollar),
      'max': () => euro.max(dollar),
      'sum': () => Money.sum(amounts: const [euro, dollar], currency: .eur),
      'sort': () => [euro, dollar]..sort(),
    };

    // Assert
    expect(isEqual, isFalse);
    for (final MapEntry(key: name, value: mix) in mixes.entries) {
      expect(mix, throwsA(isA<CurrencyMismatchError>()), reason: name);
    }
  });

  test('zero and negative zero minor units are the same amount', () {
    // Arrange
    const zero = Money.minor(minorUnits: 0, currency: Currency.eur);
    const negativeZero = Money.minor(minorUnits: -0, currency: Currency.eur);

    // Act
    final isEqual = zero == negativeZero;

    // Assert
    expect(isEqual, isTrue);
    expect(zero.hashCode, negativeZero.hashCode);
  });
}
