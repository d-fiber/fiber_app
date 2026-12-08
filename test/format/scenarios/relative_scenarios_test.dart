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

import '../support/normalize.dart';

const List<int> _values = [
  0,
  1,
  2,
  3,
  5,
  11,
  21,
  22,
  25,
  101,
  1001,
  -1,
  -2,
  -5,
  -101,
  1000000,
];

RelativeTimeHelper _helper(String tag) =>
    RelativeTimeHelper(FormatLanguage.fixed(tag));

void main() {
  for (final locale in cldrLocales.keys) {
    test('every unit, style and numeric option writes a phrase in $locale', () {
      // Arrange
      final helper = _helper(locale);
      final wrong = <String>[];

      // Act
      for (final unit in TimeUnit.values) {
        for (final style in FormatStyle.values) {
          for (final numeric in RelativeNumeric.values) {
            for (final value in _values) {
              final text = helper.format(
                value: value,
                unit: unit,
                style: style,
                numeric: numeric,
              );
              if (text.trim().isEmpty || text.contains('{')) {
                wrong.add('$unit $style $numeric $value: $text');
              }
            }
          }
        }
      }

      // Assert
      expect(wrong, isEmpty);
    });
  }

  const plurals = {
    'pl': ['za 1 dzień', 'za 2 dni', 'za 5 dni', 'za 22 dni', '5 dni temu'],
    'ru': [
      'через 1 день',
      'через 2 дня',
      'через 5 дней',
      'через 22 дня',
      '5 дней назад',
    ],
    'lt': [
      'po 1 dienos',
      'po 2 dienų',
      'po 5 dienų',
      'po 22 dienų',
      'prieš 5 dienas',
    ],
    'sl': [
      'čez 1 dan',
      'čez 2 dneva',
      'čez 5 dni',
      'čez 22 dni',
      'pred 5 dnevi',
    ],
    'ar': [
      'خلال يوم واحد',
      'خلال يومين',
      'خلال 5 أيام',
      'خلال 22 يومًا',
      'قبل 5 أيام',
    ],
    'cy': [
      'ymhen diwrnod',
      'ymhen deuddydd',
      'ymhen 5 diwrnod',
      'ymhen 22 diwrnod',
      '5 diwrnod yn ôl',
    ],
    'ga': [
      'i gceann 1 lá',
      'i gceann 2 lá',
      'i gceann 5 lá',
      'i gceann 22 lá',
      '5 lá ó shin',
    ],
  };

  for (final MapEntry(key: locale, value: expected) in plurals.entries) {
    test('the plural forms of $locale follow its rules', () {
      // Arrange
      final helper = _helper(locale);

      // Act
      final texts = [
        for (final value in [1, 2, 5, 22, -5])
          normalize(helper.format(value: value, unit: .day)),
      ];

      // Assert
      expect(texts, expected);
    });
  }

  test('a negative zero and zero are both in the future', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final zero = helper.format(value: 0, unit: .day);
    final negativeZero = helper.format(value: -0, unit: .day);

    // Assert
    expect(zero, 'in 0 days');
    expect(negativeZero, 'in 0 days');
  });

  group('from', () {
    final now = DateTime(2026, 11, 27, 12);
    final english = _helper('en');

    test('59 seconds is now, 60 seconds is a minute', () {
      // Arrange
      final almost = now.subtract(const Duration(seconds: 59));
      final minute = now.subtract(const Duration(seconds: 60));

      // Act
      final nowText = english.from(time: almost, now: now);
      final always = english.from(time: almost, now: now, numeric: .always);
      final minuteText = english.from(time: minute, now: now);

      // Assert
      expect(nowText, 'now');
      expect(always, '59 seconds ago');
      expect(minuteText, '1 minute ago');
    });

    test('59 minutes 59 seconds stays in minutes', () {
      // Arrange
      final time = now.add(const Duration(minutes: 59, seconds: 59));

      // Act
      final text = english.from(time: time, now: now);

      // Assert
      expect(text, 'in 59 minutes');
    });

    test('23 hours 59 minutes ago on the day before is yesterday', () {
      // Arrange
      final time = now.subtract(const Duration(hours: 23, minutes: 59));

      // Act
      final text = english.from(time: time, now: now);

      // Assert
      expect(text, 'yesterday');
    });

    test('a midnight crossing within the hour counts minutes', () {
      // Arrange
      final time = DateTime(2026, 11, 27, 23, 59);
      final later = DateTime(2026, 11, 28, 0, 1);

      // Act
      final text = english.from(time: time, now: later);

      // Assert
      expect(text, '2 minutes ago');
    });

    test('a midnight crossing past the hour is yesterday', () {
      // Arrange
      final time = DateTime(2026, 11, 26, 23);
      final later = DateTime(2026, 11, 27, 1);

      // Act
      final text = english.from(time: time, now: later);

      // Assert
      expect(text, 'yesterday');
    });

    test('the end of a month and the start of the next are a day apart', () {
      // Arrange
      final time = DateTime(2026, 1, 31);
      final later = DateTime(2026, 2, 1, 9);

      // Act
      final text = english.from(time: time, now: later);

      // Assert
      expect(text, 'yesterday');
    });

    test('a leap day a year later is last year', () {
      // Arrange
      final time = DateTime(2024, 2, 29);
      final later = DateTime(2025, 2, 28);

      // Act
      final text = english.from(time: time, now: later);

      // Assert
      expect(text, 'last year');
    });

    test('New Year night is yesterday, not last year', () {
      // Arrange
      final time = DateTime(2025, 12, 31, 23);
      final later = DateTime(2026, 1, 1, 1);

      // Act
      final text = english.from(time: time, now: later);

      // Assert
      expect(text, 'yesterday');
    });

    test('any day of last year is last year', () {
      // Arrange
      final time = DateTime(2025);
      final later = DateTime(2026, 12, 31);

      // Act
      final text = english.from(time: time, now: later);

      // Assert
      expect(text, 'last year');
    });

    test('a UTC time is compared in the time zone of now', () {
      // Arrange
      final local = DateTime(2026, 11, 28, 0, 30);
      final later = DateTime(2026, 11, 28, 3);

      // Act
      final text = english.from(time: local.toUtc(), now: later);

      // Assert
      expect(text, '2 hours ago');
    });

    test('a local time is compared in UTC when now is UTC', () {
      // Arrange
      final utc = DateTime.utc(2026, 11, 28, 0, 30);
      final later = DateTime.utc(2026, 11, 28, 3);

      // Act
      final text = english.from(time: utc.toLocal(), now: later);

      // Assert
      expect(text, '2 hours ago');
    });

    test('the same instant in UTC and in local time is now', () {
      // Arrange
      final instant = now.toUtc();

      // Act
      final text = english.from(time: instant, now: now);

      // Assert
      expect(text, 'now');
    });

    test('the years 1 and 9999 are years apart', () {
      // Arrange
      final first = DateTime(1);
      final last = DateTime(9999);

      // Act
      final text = english.from(time: first, now: last);

      // Assert
      expect(text, '9,998 years ago');
    });
  });
}
