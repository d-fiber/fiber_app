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

void main() {
  test('adding euros to dollars names both currencies', () {
    // Arrange
    final euros = Money.of(amount: 1, currency: .eur);
    final dollars = Money.of(amount: 1, currency: .usd);

    // Act
    Money add() => euros + dollars;

    // Assert
    expect(
      add,
      throwsA(
        isA<CurrencyMismatchError>()
            .having((error) => error.left, 'left', Currency.eur)
            .having((error) => error.right, 'right', Currency.usd)
            .having((error) => error.message, 'message', contains('EUR'))
            .having((error) => error.message, 'message', contains('USD')),
      ),
    );
  });

  test('every operation on two currencies throws a mismatch', () {
    // Arrange
    final euros = Money.of(amount: 1, currency: .eur);
    final yens = Money.of(amount: 1, currency: .jpy);

    // Act
    final operations = <Object? Function()>[
      () => euros - yens,
      () => euros < yens,
      () => euros <= yens,
      () => euros > yens,
      () => euros >= yens,
      () => euros.compareTo(yens),
      () => euros.min(yens),
      () => euros.max(yens),
      () => Money.sum(amounts: [euros, yens], currency: .eur),
    ];

    // Assert
    for (final operation in operations) {
      expect(operation, throwsA(isA<CurrencyMismatchError>()));
    }
  });

  test('dividing by zero throws', () {
    // Arrange
    final amount = Money.of(amount: 12.5, currency: .eur);

    // Act
    Money divide() => amount / 0;

    // Assert
    expect(
      divide,
      throwsA(isA<MoneyDivisionByZeroError>().having((error) => error.message, 'message', contains('EUR 12.50'))),
    );
  });

  test('a division by zero keeps the amount divided', () {
    // Arrange
    final amount = Money.of(amount: 12.5, currency: .eur);

    // Act
    Money divide() => amount.divide(divisor: 0);

    // Assert
    expect(divide, throwsA(isA<MoneyDivisionByZeroError>().having((error) => error.dividend, 'dividend', amount)));
  });

  test('ratios that share nothing are kept in the error', () {
    // Arrange
    final bill = Money.of(amount: 10, currency: .eur);

    // Act
    List<Money> allocate() => bill.allocate(const [2, -1]);

    // Assert
    expect(
      allocate,
      throwsA(
        isA<InvalidRatiosError>()
            .having((error) => error.ratios, 'ratios', const [2, -1])
            .having((error) => error.message, 'message', contains('[2, -1]')),
      ),
    );
  });

  test('a split in no part names the count asked', () {
    // Arrange
    final bill = Money.of(amount: 10, currency: .eur);

    // Act
    List<Money> split() => bill.split(0);

    // Assert
    expect(
      split,
      throwsA(
        isA<InvalidPartsError>()
            .having((error) => error.parts, 'parts', 0)
            .having((error) => error.message, 'message', contains('0 parts')),
      ),
    );
  });

  test('a number that is not finite is not an amount', () {
    // Arrange
    final amount = Money.of(amount: 1, currency: .eur);

    // Act
    Money ofNan() => Money.of(amount: double.nan, currency: .eur);
    Money timesInfinity() => amount * double.infinity;

    // Assert
    expect(ofNan, throwsA(isA<InvalidAmountError>()));
    expect(timesInfinity, throwsA(isA<InvalidAmountError>()));
  });

  test('a result beyond an int throws an overflow', () {
    // Arrange
    const largest = Money.minor(minorUnits: 9223372036854775807, currency: Currency.eur);

    // Act
    Money add() => largest + const Money.minor(minorUnits: 1, currency: Currency.eur);
    Money negate() => -const Money.minor(minorUnits: -9223372036854775807 - 1, currency: .eur);

    // Assert
    expect(add, throwsA(isA<MoneyOverflowError>()));
    expect(negate, throwsA(isA<MoneyOverflowError>()));
  });

  test('a difference below the smallest int throws an overflow', () {
    // Arrange
    const smallest = Money.minor(minorUnits: -9223372036854775807 - 1, currency: Currency.eur);

    // Act
    Money subtract() => smallest - const Money.minor(minorUnits: 1, currency: Currency.eur);

    // Assert
    expect(subtract, throwsA(isA<MoneyOverflowError>()));
  });

  test('a sum past an int throws an overflow', () {
    // Arrange
    const largest = Money.minor(minorUnits: 9223372036854775807, currency: Currency.eur);

    // Act
    Money sum() => Money.sum(amounts: [largest, largest, -largest], currency: .eur);
    Money overflow() => Money.sum(amounts: const [largest, largest], currency: .eur);

    // Assert
    expect(sum(), largest, reason: 'the sum stays exact past an int');
    expect(overflow, throwsA(isA<MoneyOverflowError>()));
  });

  test('a text with no amount names the text and the expected form', () {
    // Act
    Money parse() => Money.parse(text: '12,50', currency: .eur);

    // Assert
    expect(
      parse,
      throwsA(
        isA<InvalidAmountError>()
            .having((error) => error.text, 'text', '12,50')
            .having((error) => error.message, 'message', "'12,50' is not a decimal amount such as '19.99' or '-0.5'."),
      ),
    );
  });

  test('an overflow names the minor units and the currency', () {
    // Arrange
    const largest = Money.minor(minorUnits: 9223372036854775807, currency: Currency.eur);

    // Act
    Money add() => largest + const Money.minor(minorUnits: 1, currency: Currency.eur);

    // Assert
    expect(
      add,
      throwsA(
        isA<MoneyOverflowError>()
            .having((error) => error.currency, 'currency', Currency.eur)
            .having((error) => error.minorUnits, 'minorUnits', BigInt.parse('9223372036854775808'))
            .having(
              (error) => error.message,
              'message',
              '9223372036854775808 minor units of EUR do not fit in an integer.',
            ),
      ),
    );
  });
}
