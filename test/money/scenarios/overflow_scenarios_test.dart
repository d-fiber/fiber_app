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

const int _largest = 9223372036854775807;
const int _smallest = -9223372036854775807 - 1;

void main() {
  test('every operation that leaves the int range throws the typed error', () {
    // Arrange
    const largest = Money.minor(minorUnits: _largest, currency: Currency.eur);
    const smallest = Money.minor(minorUnits: _smallest, currency: Currency.eur);
    const cent = Money.minor(minorUnits: 1, currency: Currency.eur);
    final operations = <String, Money Function()>{
      'largest + 1': () => largest + cent,
      'smallest - 1': () => smallest - cent,
      '-smallest': () => -smallest,
      'abs of smallest': smallest.abs,
      'largest * 2': () => largest * 2,
      'largest / 0.5': () => largest / 0.5,
      'percent 200 of largest': () => largest.percent(percent: 200),
      'sum past largest': () =>
          Money.sum(amounts: const [largest, cent], currency: .eur),
      'of 1e17 euros': () => Money.of(amount: 1e17, currency: .eur),
      'parse past largest': () =>
          Money.parse(text: '92233720368547758.08', currency: .eur),
    };

    // Act
    final names = operations.keys;

    // Assert
    for (final name in names) {
      expect(
        operations[name],
        throwsA(isA<MoneyOverflowError>()),
        reason: name,
      );
    }
  });

  test('the error tells the exact count that did not fit', () {
    // Arrange
    const largest = Money.minor(minorUnits: _largest, currency: Currency.eur);

    // Act
    Money doubled() => largest * 2;

    // Assert
    expect(
      doubled,
      throwsA(
        isA<MoneyOverflowError>()
            .having(
              (error) => error.minorUnits,
              'minorUnits',
              BigInt.parse('18446744073709551614'),
            )
            .having((error) => error.currency, 'currency', Currency.eur),
      ),
    );
  });

  test('a sum that passes the range and comes back is exact', () {
    // Arrange
    const amounts = [
      Money.minor(minorUnits: _largest, currency: Currency.eur),
      Money.minor(minorUnits: 1, currency: Currency.eur),
      Money.minor(minorUnits: -5, currency: Currency.eur),
    ];

    // Act
    final total = Money.sum(amounts: amounts, currency: .eur);

    // Assert
    expect(
      total,
      const Money.minor(minorUnits: _largest - 4, currency: Currency.eur),
    );
  });

  test('the largest amount parses and writes exactly', () {
    // Arrange
    const text = '92233720368547758.07';

    // Act
    final amount = Money.parse(text: text, currency: .eur);

    // Assert
    expect(amount.minorUnits, _largest);
    expect(amount.toString(), 'EUR $text');
  });

  test('sums near 2^53 stay exact on the VM', () {
    // Arrange
    const limit = 1 << 53;
    const amounts = [
      Money.minor(minorUnits: limit, currency: Currency.eur),
      Money.minor(minorUnits: 1, currency: Currency.eur),
    ];

    // Act
    final total = Money.sum(amounts: amounts, currency: .eur);
    final added = amounts.first + amounts.last;

    // Assert
    expect(total.minorUnits, limit + 1);
    expect(added.minorUnits, limit + 1);
  });
}
