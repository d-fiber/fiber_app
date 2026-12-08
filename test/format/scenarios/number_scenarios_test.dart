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

NumberHelper _helper(String tag) => NumberHelper(FormatLanguage.fixed(tag));

const List<num> _roundTrips = [
  0,
  1,
  -1,
  0.5,
  1234.5,
  -1234.567,
  1234567.125,
  0.001,
  999999999.999,
  123456789012,
];

void main() {
  for (final locale in cldrLocales.keys) {
    test('a number written in $locale reads back as itself', () {
      // Arrange
      final helper = _helper(locale);
      final lost = <String>[];

      // Act
      for (final value in _roundTrips) {
        final text = helper.decimal(value: value);
        final back = helper.parse(text);
        if (back != value) {
          lost.add('$value as "$text" read $back');
        }
      }

      // Assert
      expect(lost, isEmpty);
    });

    test('NaN, infinity and extreme values write a text in $locale', () {
      // Arrange
      final helper = _helper(locale);
      const values = [
        double.nan,
        double.infinity,
        double.negativeInfinity,
        -0.0,
        1e300,
        -1e300,
        1e-300,
        9223372036854775807,
        -9223372036854775808,
      ];

      // Act
      final texts = [
        for (final value in values) ...[
          helper.decimal(value: value),
          helper.decimal(value: value, digits: 2),
          helper.integer(value),
          helper.percent(ratio: value),
          helper.compact(value),
        ],
      ];

      // Assert
      expect(texts.where((text) => text.trim().isEmpty), isEmpty);
    });
  }

  test('a negative number that rounds to zero has no minus sign', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final negativeZero = helper.decimal(value: -0.0);
    final tiny = helper.decimal(value: -0.0004);
    final twoDigits = helper.decimal(value: -0.004, digits: 2);
    final percent = helper.percent(ratio: -0.001);

    // Assert
    expect(negativeZero, '0');
    expect(tiny, '0');
    expect(twoDigits, '0.00');
    expect(percent, '0%');
  });

  test('a negative number that rounds away from zero keeps its sign', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final text = helper.decimal(value: -0.0006);

    // Assert
    expect(text, '-0.001');
  });

  test('integer rounds a half away from zero', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final texts = [
      for (final value in [0.5, 1.5, 2.5, -2.5]) helper.integer(value),
    ];

    // Assert
    expect(texts, ['1', '2', '3', '-3']);
  });

  test('a double is rounded as it is stored, not as it is written', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final text = helper.decimal(value: 1.005, digits: 2);

    // Assert
    expect(text, '1.00');
  });

  test('NaN and infinity use the symbols of the language', () {
    // Arrange
    final english = _helper('en');
    final arabic = _helper('ar');

    // Act
    final nan = english.integer(double.nan);
    final infinity = english.compact(double.infinity);
    final arabicNan = arabic.decimal(value: double.nan);

    // Assert
    expect(nan, 'NaN');
    expect(infinity, '∞');
    expect(arabicNan, NumberFormat.decimalPattern('ar').symbols.NAN);
  });

  test('a number past 2^63 is written in scientific notation', () {
    // Arrange
    final english = _helper('en');
    final french = _helper('fr');

    // Act
    final big = english.decimal(value: 1.5e25);
    final negative = english.integer(-1e25);
    final frenchBig = french.decimal(value: 1.5e25);
    final percent = english.percent(ratio: 1e25);

    // Assert
    expect(big, '1.5E25');
    expect(negative, '-1E25');
    expect(frenchBig, '1,5E25');
    expect(percent, '1E27%');
  });

  test('a number just under 2^63 is written in full', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final text = helper.decimal(value: 9.2e18);

    // Assert
    expect(text, '9,200,000,000,000,000,000');
  });

  test('a tiny number is shortened to its decimals', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final tiny = helper.compact(1e-300);
    final half = helper.compact(0.5);

    // Assert
    expect(tiny, '0');
    expect(half, '0.5');
  });

  test('a count of decimals outside 0 to 15 is refused', () {
    // Arrange
    final helper = _helper('en');

    // Act
    String negative() => helper.decimal(value: 1.5, digits: -1);
    String tooMany() => helper.decimal(value: 1.5, digits: 16);
    String percent() => helper.percent(ratio: 0.5, digits: 30);

    // Assert
    expect(negative, throwsA(isA<InvalidDigitsError>()));
    expect(tooMany, throwsA(isA<InvalidDigitsError>()));
    expect(percent, throwsA(isA<InvalidDigitsError>()));
  });

  test('15 decimals are written exactly as stored', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final text = helper.decimal(value: 1.5, digits: 15);

    // Assert
    expect(text, '1.500000000000000');
  });

  test('each language groups and separates as it writes', () {
    // Arrange
    const expected = {
      'en': '1,234,567.5',
      'fr': '1 234 567,5',
      'de': '1.234.567,5',
      'de_CH': "1'234'567.5",
      'hi': '12,34,567.5',
      'fa': '۱٬۲۳۴٬۵۶۷٫۵',
      'ar_EG': '١٬٢٣٤٬٥٦٧٫٥',
    };

    // Act
    final texts = {
      for (final locale in expected.keys)
        locale: normalize(_helper(locale).decimal(value: 1234567.5)),
    };

    // Assert
    expect(texts, expected);
  });

  group('parse', () {
    test('a misplaced separator is refused instead of guessed', () {
      // Arrange
      final english = _helper('en');
      final german = _helper('de');

      // Act
      final french = english.parse('1 234,5');
      final groups = english.parse('1,2,3');
      final decimal = german.parse('1.5');

      // Assert
      expect(french, isNull);
      expect(groups, isNull);
      expect(decimal, isNull);
    });

    test('the grouping of the language is read', () {
      // Arrange
      final hindi = _helper('hi');
      final swiss = _helper('de_CH');
      final french = _helper('fr');

      // Act
      final lakh = hindi.parse('12,34,567.5');
      final apostrophe = swiss.parse('1’234.5');
      final space = french.parse('1 234,5');
      final noBreak = french.parse('1 234,5');

      // Assert
      expect(lakh, 1234567.5);
      expect(apostrophe, 1234.5);
      expect(space, 1234.5);
      expect(noBreak, 1234.5);
    });

    test('Arabic and Persian digits are read in every language', () {
      // Arrange
      final persian = _helper('fa');
      final arabic = _helper('ar');
      final english = _helper('en');

      // Act
      final persianDigits = persian.parse('۱۲٫۵');
      final latinInPersian = persian.parse('12.5');
      final arabicDigits = arabic.parse('١٬٢٣٤٫٥');
      final arabicInEnglish = english.parse('١٢');

      // Assert
      expect(persianDigits, 12.5);
      expect(latinInPersian, 12.5);
      expect(arabicDigits, 1234.5);
      expect(arabicInEnglish, 12);
    });

    test('signs, spaces and direction marks around a number are read', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final texts = [
        helper.parse(' 12 '),
        helper.parse('+5'),
        helper.parse('-5'),
        helper.parse('−5'),
        helper.parse('‎-5'),
        helper.parse('.5'),
        helper.parse('5.'),
      ];

      // Assert
      expect(texts, [12, 5, -5, -5, -5, 0.5, 5]);
    });

    test('a text with no finite number is null', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final texts = [
        for (final text in ['', '-', '.', '12abc', '1e5', 'NaN', '∞', '50%'])
          helper.parse(text),
      ];

      // Assert
      expect(texts, everyElement(isNull));
    });
  });
}
