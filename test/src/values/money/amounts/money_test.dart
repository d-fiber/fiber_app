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

import 'package:fiber_app/mobile.dart';
import 'package:flutter_test/flutter_test.dart';

List<int> _units(List<Money> amounts) => amounts.map((amount) => amount.minorUnits).toList();

void main() {
  group('creating', () {
    test('0.1 plus 0.2 is exactly 0.3', () {
      // Arrange
      final first = Money.of(amount: 0.1, currency: .eur);
      final second = Money.of(amount: 0.2, currency: .eur);

      // Act
      final total = first + second;

      // Assert
      expect(total, Money.of(amount: 0.3, currency: .eur));
      expect(total.minorUnits, 30);
    });

    test('counts the minor units of each currency', () {
      // Arrange
      const amount = 12.5;

      // Act
      final euros = Money.of(amount: amount, currency: .eur);
      final yens = Money.of(amount: amount, currency: .jpy);
      final dinars = Money.of(amount: amount, currency: .kwd);

      // Assert
      expect(euros.minorUnits, 1250);
      expect(yens.minorUnits, 12, reason: 'a half rounded to even');
      expect(dinars.minorUnits, 12500);
    });

    test('takes minor units as they are', () {
      // Arrange
      const units = 1999;

      // Act
      const money = Money.minor(minorUnits: units, currency: Currency.eur);

      // Assert
      expect(money.amount, 19.99);
      expect(money.currency, Currency.eur);
    });

    test('zero is zero in its currency', () {
      // Arrange
      const currency = Currency.jpy;

      // Act
      const zero = Money.zero(currency);

      // Assert
      expect(zero.isZero, isTrue);
      expect(zero.isNegative, isFalse);
      expect(zero.isPositive, isFalse);
      expect(zero, isNot(const Money.zero(Currency.eur)));
    });

    test('reads integers and large doubles exactly', () {
      // Arrange
      const integer = 42;
      const large = 1.5e10;

      // Act
      final fromInteger = Money.of(amount: integer, currency: .bhd);
      final fromLarge = Money.of(amount: large, currency: .eur);

      // Assert
      expect(fromInteger.minorUnits, 42000);
      expect(fromLarge.minorUnits, 1500000000000);
    });
  });

  group('parsing', () {
    test('reads a plain decimal text', () {
      // Arrange
      const texts = ['19.99', '-0.5', '.5', '+3', '3.', '1.5e3', '007.10'];

      // Act
      final units = texts.map((text) => Money.parse(text: text, currency: .eur)).toList();

      // Assert
      expect(_units(units), [1999, -50, 50, 300, 300, 150000, 710]);
    });

    test('rounds the decimals beyond the currency', () {
      // Arrange
      const text = '1.0005';

      // Act
      final even = Money.parse(text: text, currency: .kwd);
      final up = Money.parse(text: text, currency: .kwd, rounding: .up);

      // Assert
      expect(even.minorUnits, 1000);
      expect(up.minorUnits, 1001);
    });

    test('refuses a text that is not a plain decimal', () {
      // Arrange
      const texts = ['', '12,50', '1.2.3', 'abc', '.', '- 1', '1 000', '€5'];

      // Act
      final parsed = texts.map((text) => Money.tryParse(text: text, currency: .eur)).toList();

      // Assert
      expect(parsed, everyElement(isNull));
      expect(
        () => Money.parse(text: '12,50', currency: .eur),
        throwsA(isA<InvalidAmountError>().having((error) => error.text, 'text', '12,50')),
      );
    });

    test('refuses an exponent large enough to exhaust memory', () {
      // Arrange
      const text = '1e999999999';

      // Act
      final parsed = Money.tryParse(text: text, currency: .eur);

      // Assert
      expect(parsed, isNull);
    });
  });

  group('arithmetic', () {
    test('adds, subtracts and negates', () {
      // Arrange
      final price = Money.parse(text: '19.99', currency: .eur);
      final coupon = Money.parse(text: '5', currency: .eur);

      // Act
      final sum = price + coupon;
      final difference = coupon - price;
      final opposite = -price;

      // Assert
      expect(sum.minorUnits, 2499);
      expect(difference.minorUnits, -1499);
      expect(difference.isNegative, isTrue);
      expect(opposite.minorUnits, -1999);
      expect(opposite.abs(), price);
    });

    test('multiplies by a decimal factor', () {
      // Arrange
      final price = Money.of(amount: 1.25, currency: .eur);

      // Act
      final half = price * 0.5;
      final halfUp = price.multiply(factor: 0.5, rounding: .halfUp);
      final triple = price * 3;

      // Assert
      expect(half.minorUnits, 62);
      expect(halfUp.minorUnits, 63);
      expect(triple.minorUnits, 375);
    });

    test('divides by a number', () {
      // Arrange
      final bill = Money.of(amount: 1, currency: .eur);

      // Act
      final third = bill / 3;
      final thirdUp = bill.divide(divisor: 3, rounding: .up);
      final byDecimal = bill / 0.4;

      // Assert
      expect(third.minorUnits, 33);
      expect(thirdUp.minorUnits, 34);
      expect(byDecimal.minorUnits, 250);
    });

    test('takes a percentage', () {
      // Arrange
      final subtotal = Money.of(amount: 37.4, currency: .eur);
      final price = Money.of(amount: 19.99, currency: .eur);

      // Act
      final tenth = subtotal.percent(percent: 10);
      final vat = price.percent(percent: 20);
      final quarterDown = Money.of(amount: 0.1, currency: .eur).percent(percent: 25, rounding: .down);
      final decimalRate = Money.of(amount: 200, currency: .eur).percent(percent: 5.5);

      // Assert
      expect(tenth.minorUnits, 374);
      expect(vat.minorUnits, 400);
      expect(quarterDown.minorUnits, 2);
      expect(decimalRate.minorUnits, 1100);
    });

    test('sums amounts of one currency', () {
      // Arrange
      final lines = [
        Money.of(amount: 4.2, currency: .eur),
        Money.of(amount: 7.4, currency: .eur),
        Money.of(amount: 25.8, currency: .eur),
      ];

      // Act
      final total = Money.sum(amounts: lines, currency: .eur);
      final empty = Money.sum(amounts: const [], currency: .jpy);

      // Assert
      expect(total.minorUnits, 3740);
      expect(empty, const Money.zero(Currency.jpy));
    });

    test('adds and sums exactly past the doubles of the web', () {
      // Arrange
      const large = Money.minor(minorUnits: 4503599627370497, currency: Currency.eur);
      const one = Money.minor(minorUnits: 1, currency: Currency.eur);

      // Act
      final sum = large + one;
      final difference = large - one;
      final total = Money.sum(amounts: const [large, large, one], currency: .eur);

      // Assert
      expect(sum.minorUnits, 4503599627370498);
      expect(difference.minorUnits, 4503599627370496);
      expect(total.minorUnits - 2 * large.minorUnits, 1);
    });
  });

  group('sharing', () {
    test('splits 10 euros in 3 with the remainder first', () {
      // Arrange
      final bill = Money.of(amount: 10, currency: .eur);

      // Act
      final shares = bill.split(3);

      // Assert
      expect(_units(shares), [334, 333, 333]);
    });

    test('allocates by ratios', () {
      // Arrange
      final bill = Money.of(amount: 10, currency: .eur);

      // Act
      final weighted = bill.allocate([2, 1, 1]);
      final withZero = const Money.minor(minorUnits: 5, currency: Currency.eur).allocate([0, 1, 1]);
      final negative = Money.of(amount: -1, currency: .eur).split(3);

      // Assert
      expect(_units(weighted), [500, 250, 250]);
      expect(_units(withZero), [0, 3, 2]);
      expect(_units(negative), [-34, -33, -33]);
    });

    test('never loses or creates a minor unit', () {
      // Arrange
      const ratioSets = [
        [1],
        [1, 1],
        [1, 2, 3],
        [7, 0, 3],
        [70, 30],
        [1, 1, 1, 1, 1, 1, 1],
        [5, 3, 9, 1, 2],
      ];
      final failures = <String>[];

      // Act
      for (var units = -1000; units <= 1000; units += 7) {
        final amount = Money.minor(minorUnits: units, currency: .eur);
        for (final ratios in ratioSets) {
          final shares = amount.allocate(ratios);
          final total = Money.sum(amounts: shares, currency: .eur);
          if (total != amount || shares.length != ratios.length) {
            failures.add('$amount by $ratios');
          }
        }
        for (var parts = 1; parts <= 12; parts++) {
          final shares = amount.split(parts);
          final total = Money.sum(amounts: shares, currency: .eur);
          final spread = shares.first.minorUnits.abs() - shares.last.minorUnits.abs();
          if (total != amount || spread < 0 || spread > 1) {
            failures.add('$amount in $parts');
          }
        }
      }

      // Assert
      expect(failures, isEmpty);
    });

    test('refuses ratios that share nothing', () {
      // Arrange
      final bill = Money.of(amount: 10, currency: .eur);

      // Act
      List<Money> empty() => bill.allocate(const []);
      List<Money> zeros() => bill.allocate(const [0, 0]);
      List<Money> negative() => bill.allocate(const [2, -1]);
      List<Money> noPart() => bill.split(0);

      // Assert
      expect(empty, throwsA(isA<InvalidRatiosError>()));
      expect(zeros, throwsA(isA<InvalidRatiosError>()));
      expect(negative, throwsA(isA<InvalidRatiosError>()));
      expect(noPart, throwsA(isA<InvalidPartsError>()));
    });
  });

  group('comparing', () {
    test('orders amounts of one currency', () {
      // Arrange
      final small = Money.of(amount: 1, currency: .eur);
      final large = Money.of(amount: 2, currency: .eur);

      // Act
      final sorted = [large, small]..sort();

      // Assert
      expect(small < large, isTrue);
      expect(small <= small, isTrue);
      expect(large > small, isTrue);
      expect(large >= large, isTrue);
      expect(large < small, isFalse);
      expect(sorted, [small, large]);
      expect(small.min(large), small);
      expect(small.max(large), large);
    });

    test('clamp keeps an amount between two bounds', () {
      // Arrange
      final low = Money.of(amount: 5, currency: .eur);
      final high = Money.of(amount: 10, currency: .eur);
      final middle = Money.of(amount: 7, currency: .eur);

      // Act
      final clamped = [
        middle.clamp(lower: low, upper: high),
        Money.of(amount: 1, currency: .eur).clamp(lower: low, upper: high),
        Money.of(amount: 20, currency: .eur).clamp(lower: low, upper: high),
        middle.clamp(lower: high, upper: low),
      ];

      // Assert
      expect(clamped, [same(middle), same(low), same(high), same(low)]);
    });

    test('clamp throws for a bound in another currency', () {
      // Arrange
      final amount = Money.of(amount: 7, currency: .eur);
      final dollars = Money.of(amount: 5, currency: .usd);

      // Act
      void clamp() => amount.clamp(
        lower: dollars,
        upper: Money.of(amount: 10, currency: .eur),
      );

      // Assert
      expect(clamp, throwsA(isA<CurrencyMismatchError>()));
    });

    test('equal amounts share a hash code', () {
      // Arrange
      final first = Money.parse(text: '12.50', currency: .eur);
      final second = Money.of(amount: 12.5, currency: .eur);

      // Act
      final set = {first, second};

      // Assert
      expect(first, second);
      expect(set, hasLength(1));
      expect(Money.of(amount: 12.5, currency: .usd), isNot(first));
    });
  });

  group('debugging', () {
    test('writes the code and every decimal of the currency', () {
      // Arrange
      final amounts = [
        Money.of(amount: 12.5, currency: .eur),
        Money.of(amount: 1234, currency: .jpy),
        Money.parse(text: '-0.005', currency: .kwd),
        Money.parse(text: '-0.05', currency: .eur),
      ];

      // Act
      final texts = amounts.map((amount) => '$amount').toList();

      // Assert
      expect(texts, ['EUR 12.50', 'JPY 1234', 'KWD -0.005', 'EUR -0.05']);
    });
  });
}
