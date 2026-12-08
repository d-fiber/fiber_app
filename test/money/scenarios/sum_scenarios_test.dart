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
  test('the sum of nothing is zero in the given currency', () {
    // Arrange
    const amounts = <Money>[];

    // Act
    final total = Money.sum(amounts: amounts, currency: .jpy);

    // Assert
    expect(total, const Money.zero(Currency.jpy));
  });

  test('the sum of one amount is that amount', () {
    // Arrange
    const amount = Money.minor(minorUnits: -1234, currency: Currency.eur);

    // Act
    final total = Money.sum(amounts: const [amount], currency: .eur);

    // Assert
    expect(total, amount);
  });

  test('the sum of thousands of amounts matches a BigInt total', () {
    // Arrange
    final random = Random(70);
    final amounts = [
      for (var index = 0; index < 5000; index++)
        Money.minor(minorUnits: randomMinorUnits(random), currency: .eur),
    ];
    final expected = amounts.fold(
      BigInt.zero,
      (total, amount) => total + BigInt.from(amount.minorUnits),
    );

    // Act
    final total = Money.sum(amounts: amounts, currency: .eur);

    // Assert
    expect(BigInt.from(total.minorUnits), expected);
  });

  test('the sum of one hundred thousand cents is exact', () {
    // Arrange
    final amounts = [
      for (var cents = 0; cents < 100000; cents++)
        Money.minor(minorUnits: cents, currency: Currency.eur),
    ];

    // Act
    final total = Money.sum(amounts: amounts, currency: .eur);

    // Assert
    expect(
      total,
      const Money.minor(minorUnits: 4999950000, currency: Currency.eur),
    );
  });

  test('the sum checks the currency of every amount, not only the first', () {
    // Arrange
    const amounts = [
      Money.minor(minorUnits: 1, currency: Currency.eur),
      Money.minor(minorUnits: 1, currency: Currency.eur),
      Money.minor(minorUnits: 1, currency: Currency.usd),
    ];

    // Act
    Money sum() => Money.sum(amounts: amounts, currency: .eur);

    // Assert
    expect(sum, throwsA(isA<CurrencyMismatchError>()));
  });
}
