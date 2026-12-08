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
import 'package:fiber_app/src/values/format/cldr/cldr_locales.g.dart';
import 'package:fiber_app/src/values/format/language/format_language.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';

import '../support/normalize.dart';

CurrencyHelper _helper(String tag) =>
    CurrencyHelper(language: FormatLanguage.fixed(tag));

const int _maxInt = 9223372036854775807;
const int _minInt = -9223372036854775808;

const int _pastDoubles = (1 << 53) + 1;

void main() {
  for (final locale in cldrLocales.keys) {
    test('every currency writes a price, a compact price and a symbol in '
        '$locale', () {
      // Arrange
      final helper = _helper(locale);
      final empty = <String>[];

      // Act
      for (final currency in Currency.values) {
        final texts = [
          helper.price(amount: 1234.5, currency: currency),
          helper.price(amount: -0.004, currency: currency),
          helper.compact(amount: 1234567, currency: currency),
          helper.symbol(currency),
          helper.format(
            money: Money.minor(minorUnits: _maxInt, currency: currency),
          ),
          helper.format(
            money: Money.minor(minorUnits: _minInt, currency: currency),
          ),
        ];
        if (texts.any((text) => text.trim().isEmpty)) {
          empty.add(currency.code);
        }
      }

      // Assert
      expect(empty, isEmpty);
    });
  }

  group('shared symbols', () {
    final englishSymbols = {
      for (final currency in Currency.values)
        currency: NumberFormat.simpleCurrency(
          locale: 'en',
          name: currency.code,
        ).currencySymbol,
    };
    final bySymbol = <String, List<Currency>>{};
    for (final MapEntry(key: currency, value: symbol)
        in englishSymbols.entries) {
      if (symbol != currency.code) {
        (bySymbol[symbol] ??= []).add(currency);
      }
    }
    final shared = {
      for (final MapEntry(key: symbol, value: currencies) in bySymbol.entries)
        if (currencies.length > 1) symbol: currencies,
    };

    test('the shared symbols are the ones the README lists', () {
      // Arrange
      const listed = {
        r'$',
        '£',
        '¥',
        'kr',
        'din',
        'Rial',
        'Riyal',
        'Rs',
        '₩',
        'dh',
      };

      // Act
      final symbols = shared.keys.toSet();

      // Assert
      expect(symbols, listed);
    });

    for (final MapEntry(key: symbol, value: currencies) in shared.entries) {
      test('a currency sharing $symbol is written with its code outside its '
          'region', () {
        // Arrange
        final helper = _helper('fr');

        // Act
        final written = {
          for (final currency in currencies) currency: helper.symbol(currency),
        };

        // Assert
        expect(written, {
          for (final currency in currencies) currency: currency.code,
        });
      });
    }

    test('the currency of the region of the language keeps its shared '
        'symbol', () {
      // Arrange
      const regional = {
        'en_US': Currency.usd,
        'en_CA': Currency.cad,
        'en_AU': Currency.aud,
        'es_MX': Currency.mxn,
        'en_GB': Currency.gbp,
        'ja': Currency.jpy,
        'zh': Currency.cny,
        'sv': Currency.sek,
        'nb': Currency.nok,
        'da': Currency.dkk,
        'is': Currency.isk,
        'ar_KW': Currency.kwd,
        'ar_MA': Currency.mad,
        'ur': Currency.pkr,
        'ko': Currency.krw,
      };

      // Act
      final kept = {
        for (final MapEntry(key: locale, value: currency) in regional.entries)
          locale: _helper(locale).symbol(currency) == englishSymbols[currency],
      };

      // Assert
      expect(kept.values, everyElement(isTrue), reason: '$kept');
    });

    test('a neighbour currency sharing the symbol shows its code', () {
      // Arrange
      final canadian = _helper('en_CA');
      final swedish = _helper('sv');

      // Act
      final dollar = canadian.symbol(.usd);
      final krone = swedish.symbol(.nok);

      // Assert
      expect(dollar, 'USD');
      expect(krone, 'NOK');
    });
  });

  group('Money', () {
    test('an amount past 2^53 minor units is written exactly', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final past = helper.format(
        money: const Money.minor(minorUnits: _pastDoubles, currency: .eur),
      );
      final max = helper.format(
        money: const Money.minor(minorUnits: _maxInt, currency: .eur),
      );
      final min = helper.format(
        money: const Money.minor(minorUnits: _minInt, currency: .eur),
      );
      final yen = helper.format(
        money: const Money.minor(minorUnits: _maxInt, currency: .jpy),
      );
      final dinar = helper.format(
        money: const Money.minor(minorUnits: _maxInt, currency: .kwd),
      );

      // Assert
      expect(normalize(past), '90 071 992 547 409,93 €');
      expect(normalize(max), '92 233 720 368 547 758,07 €');
      expect(normalize(min), '-92 233 720 368 547 758,08 €');
      expect(normalize(yen), '9 223 372 036 854 775 807 JPY');
      expect(normalize(dinar), '9 223 372 036 854 775,807 KWD');
    });

    test('a negative amount keeps its sign, even under one unit', () {
      // Arrange
      final english = _helper('en');

      // Act
      final euros = english.format(
        money: const Money.minor(minorUnits: -1234, currency: .eur),
      );
      final cents = english.format(
        money: const Money.minor(minorUnits: -5, currency: .eur),
      );
      final dollars = _helper('en_US')
          .format(money: const Money.minor(minorUnits: -1234, currency: .usd));

      // Assert
      expect(euros, '-€12.34');
      expect(cents, '-€0.05');
      expect(dollars, r'-$12.34');
    });

    test('zero has no sign', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final zero = helper.format(money: const Money.zero(.eur));
      final rounded = helper.format(
        money: const Money.minor(minorUnits: -49, currency: .eur),
        digits: 0,
      );

      // Assert
      expect(normalize(zero), '0,00 €');
      expect(normalize(rounded), '0 €');
    });

    test('more digits than the currency add zeros', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final euros = helper.format(
        money: const Money.minor(minorUnits: 1234, currency: .eur),
        digits: 4,
      );
      final yen = helper.format(
        money: const Money.minor(minorUnits: 1234, currency: .jpy),
        digits: 2,
      );
      final past = helper.format(
        money: const Money.minor(minorUnits: _pastDoubles, currency: .eur),
        digits: 4,
      );

      // Assert
      expect(normalize(euros), '12,3400 €');
      expect(normalize(yen), '1 234,00 JPY');
      expect(normalize(past), '90 071 992 547 409,9300 €');
    });

    test('fewer digits than the currency round half to even', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final down = helper.format(
        money: const Money.minor(minorUnits: 1250, currency: .eur),
        digits: 0,
      );
      final up = helper.format(
        money: const Money.minor(minorUnits: 1350, currency: .eur),
        digits: 0,
      );
      final dinar = helper.format(
        money: const Money.minor(minorUnits: 1255, currency: .kwd),
        digits: 2,
      );
      final negative = helper.format(
        money: const Money.minor(minorUnits: -150, currency: .eur),
        digits: 0,
      );

      // Assert
      expect(normalize(down), '12 €');
      expect(normalize(up), '14 €');
      expect(normalize(dinar), '1,26 KWD');
      expect(normalize(negative), '-2 €');
    });

    test('the digits of the language are used for the fraction', () {
      // Arrange
      final persian = _helper('fa');
      final egyptian = _helper('ar_EG');

      // Act
      final rial = persian.format(
        money: const Money.minor(minorUnits: 123456, currency: .eur),
      );
      final pound = egyptian.format(
        money: const Money.minor(minorUnits: 123456, currency: .egp),
      );

      // Assert
      expect(rial, contains('۱٬۲۳۴٫۵۶'));
      expect(pound, contains('١٬٢٣٤٫٥٦'));
    });

    test('a count of decimals outside 0 to 15 is refused', () {
      // Arrange
      final helper = _helper('en');

      // Act
      String money() => helper.format(
        money: const Money.minor(minorUnits: 1, currency: .eur),
        digits: -1,
      );
      String price() => helper.price(amount: 1, digits: 16);

      // Assert
      expect(money, throwsA(isA<InvalidDigitsError>()));
      expect(price, throwsA(isA<InvalidDigitsError>()));
    });
  });

  test('a price that rounds to zero has no minus sign', () {
    // Arrange
    final helper = _helper('fr');

    // Act
    final tiny = helper.price(amount: -0.004);
    final negativeZero = helper.price(amount: -0.0);

    // Assert
    expect(normalize(tiny), '0,00 €');
    expect(normalize(negativeZero), '0,00 €');
  });

  test('a price past 2^63 is written in scientific notation', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final price = helper.price(amount: 1.5e25);
    final compact = helper.compact(amount: -1e300);

    // Assert
    expect(price, '€1.5E25');
    expect(compact, '-€1E300');
  });
}
