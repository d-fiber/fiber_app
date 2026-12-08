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

DurationHelper _helper(String tag) => DurationHelper(FormatLanguage.fixed(tag));

const List<Duration> _durations = [
  Duration.zero,
  Duration(milliseconds: 500),
  Duration(milliseconds: -500),
  Duration(hours: -1, minutes: -5),
  Duration(days: 100000, hours: 5, minutes: 6, seconds: 7),
  Duration(microseconds: 9223372036854775807),
  Duration(microseconds: -9223372036854775808),
];

void main() {
  for (final locale in cldrLocales.keys) {
    test('every duration and style writes a text in $locale', () {
      // Arrange
      final helper = _helper(locale);
      final wrong = <String>[];

      // Act
      for (final duration in _durations) {
        for (final style in FormatStyle.values) {
          final text = helper.format(
            duration: duration,
            style: style,
            maxUnits: 4,
          );
          if (text.trim().isEmpty || text.contains('{')) {
            wrong.add('$duration $style: $text');
          }
        }
      }

      // Assert
      expect(wrong, isEmpty);
    });

    test('a negative duration shows its minus sign in $locale', () {
      // Arrange
      final helper = _helper(locale);
      final minus = FormatLanguage.fixed(locale)
          .decimalFormat
          .symbols
          .MINUS_SIGN;

      // Act
      final texts = [
        for (final style in FormatStyle.values)
          helper.format(
            duration: const Duration(hours: -1, minutes: -5),
            style: style,
          ),
      ];

      // Assert
      expect(texts, everyElement(contains(minus)));
    });
  }

  test('a duration under a second is zero seconds, without a sign', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final zero = helper.long(duration: Duration.zero);
    final positive = helper.long(duration: const Duration(milliseconds: 999));
    final negative = helper.long(duration: const Duration(milliseconds: -999));
    final clock = helper.clock(const Duration(milliseconds: -999));

    // Assert
    expect(zero, '0 seconds');
    expect(positive, '0 seconds');
    expect(negative, '0 seconds');
    expect(clock, '00:00');
  });

  test('an Arabic hour keeps its number once negative', () {
    // Arrange
    final helper = _helper('ar');

    // Act
    final positive = helper.long(duration: const Duration(hours: 1));
    final negative = helper.long(duration: const Duration(hours: -1));

    // Assert
    expect(positive, 'ساعة');
    expect(negative, '‎-1 ساعة');
  });

  test('the longest negative Duration is written, not wrapped around', () {
    // Arrange
    final helper = _helper('en');
    const longest = Duration(microseconds: -9223372036854775808);

    // Act
    final text = helper.short(duration: longest);
    final clock = helper.clock(longest);

    // Assert
    expect(text, '-106,751,991 days, 4 hr');
    expect(clock, '-2562047788:00:54');
  });

  test('a huge duration counts its days', () {
    // Arrange
    final helper = _helper('fr');

    // Act
    final text = helper.long(duration: const Duration(days: 1000000));

    // Assert
    expect(normalize(text), '1 000 000 jours');
  });

  test('a clock counts the hours on past a day', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final text = helper.clock(const Duration(days: 2, minutes: 3));

    // Assert
    expect(text, '48:03:00');
  });

  test('fewer than one unit is refused', () {
    // Arrange
    final helper = _helper('en');

    // Act
    String none() =>
        helper.long(duration: const Duration(hours: 1), maxUnits: 0);
    String negative() =>
        helper.short(duration: const Duration(hours: 1), maxUnits: -1);

    // Assert
    expect(none, throwsA(isA<InvalidMaxUnitsError>()));
    expect(negative, throwsA(isA<InvalidMaxUnitsError>()));
  });
}
