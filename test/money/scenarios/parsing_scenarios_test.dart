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
  test('the text of toString parses back to the same amount', () {
    // Arrange
    final random = Random(50);
    final lost = <String>[];

    // Act
    for (var round = 0; round < 10000; round++) {
      final currency = Currency.values[random.nextInt(Currency.values.length)];
      final amount = Money.minor(
        minorUnits: randomMinorUnits(random),
        currency: currency,
      );
      final text = amount.toString().split(' ').last;
      if (Money.parse(text: text, currency: currency) != amount) {
        lost.add('$amount');
      }
    }

    // Assert
    expect(lost, isEmpty);
  });

  test('the smallest int is written with one minus sign and parses back', () {
    // Arrange
    const smallest = Money.minor(
      minorUnits: -9223372036854775807 - 1,
      currency: Currency.eur,
    );

    // Act
    final text = smallest.toString();
    final back = Money.parse(text: text.split(' ').last, currency: .eur);

    // Assert
    expect(text, 'EUR -92233720368547758.08');
    expect(back, smallest);
  });

  test('a double reads as the shortest decimal that gives it back', () {
    // Arrange
    final random = Random(51);
    final wrong = <String>[];

    // Act
    for (var round = 0; round < 10000; round++) {
      final cents = random.nextInt(1 << 32) - (1 << 31);
      final amount = Money.of(amount: cents / 100, currency: .eur);
      if (amount.minorUnits != cents) {
        wrong.add('$cents');
      }
    }

    // Assert
    expect(wrong, isEmpty);
  });

  test('texts that hold no plain decimal are refused', () {
    // Arrange
    const texts = [
      '',
      '.',
      '-',
      '+',
      ' 1',
      '1 ',
      '1_000',
      '1,000',
      '12,50',
      '١',
      '1e',
      'e5',
      '0x10',
      'NaN',
      'Infinity',
      '1e401',
    ];

    // Act
    final parsed = [
      for (final text in texts) Money.tryParse(text: text, currency: .eur),
    ];

    // Assert
    expect(parsed, everyElement(isNull));
  });

  test('the forms of a plain decimal are read', () {
    // Arrange
    const texts = {
      '19.99': 1999,
      '-0.5': -50,
      '.5': 50,
      '3.': 300,
      '+3': 300,
      '1.5e3': 150000,
      '1.5E-1': 15,
      '-0': 0,
      '0.000': 0,
    };

    // Act
    final parsed = {
      for (final text in texts.keys)
        text: Money.parse(text: text, currency: .eur).minorUnits,
    };

    // Assert
    expect(parsed, texts);
  });

  test('an exponent of 400 is read, a tiny one rounds by the mode', () {
    // Arrange
    const tiny = '1e-400';

    // Act
    final even = Money.parse(text: tiny, currency: .eur);
    final up = Money.parse(text: tiny, currency: .eur, rounding: .up);
    Money huge() => Money.parse(text: '1e400', currency: .eur);

    // Assert
    expect(even, const Money.zero(Currency.eur));
    expect(up, const Money.minor(minorUnits: 1, currency: Currency.eur));
    expect(huge, throwsA(isA<MoneyOverflowError>()));
  });

  test('a decimal of five hundred digits is read without error', () {
    // Arrange
    final text = '0.${'0' * 500}1';

    // Act
    final amount = Money.parse(text: text, currency: .eur, rounding: .ceiling);

    // Assert
    expect(amount, const Money.minor(minorUnits: 1, currency: Currency.eur));
  });

  test('a currency is found by code and by region in any case', () {
    // Arrange
    const codes = ['eur', 'EUR', 'Eur'];

    // Act
    final byCode = {for (final code in codes) Currency.ofCode(code)};
    final byRegion = Currency.ofRegion('fr');
    final unknown = [
      Currency.ofCode('xxx'),
      Currency.ofCode(' eur'),
      Currency.ofRegion(''),
      Currency.ofRegion('ZZ'),
    ];

    // Assert
    expect(byCode, {Currency.eur});
    expect(byRegion, Currency.eur);
    expect(unknown, everyElement(isNull));
  });
}
