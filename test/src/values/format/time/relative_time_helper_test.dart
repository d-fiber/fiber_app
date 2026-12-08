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
import 'package:fiber_app/src/values/format/language/format_language.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../format/support/normalize.dart';

RelativeTimeHelper _helper(String tag) =>
    RelativeTimeHelper(FormatLanguage.fixed(tag));

void main() {
  group('format', () {
    test('writes a past day in French with the number', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final text = helper.format(value: -3, unit: .day);

      // Assert
      expect(normalize(text), 'il y a 3 jours');
    });

    test('writes a future day in English', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final text = helper.format(value: 3, unit: .day);

      // Assert
      expect(text, 'in 3 days');
    });

    test('writes the German dative after vor', () {
      // Arrange
      final helper = _helper('de');

      // Act
      final text = helper.format(value: -2, unit: .day);

      // Assert
      expect(text, 'vor 2 Tagen');
    });

    test('takes the few and many forms of Polish years', () {
      // Arrange
      final helper = _helper('pl');

      // Act
      final few = helper.format(value: -2, unit: .year);
      final many = helper.format(value: -5, unit: .year);
      final one = helper.format(value: -1, unit: .year);

      // Assert
      expect(few, '2 lata temu');
      expect(many, '5 lat temu');
      expect(one, '1 rok temu');
    });

    test('takes the one, few and many forms of Russian days', () {
      // Arrange
      final helper = _helper('ru');

      // Act
      final one = helper.format(value: 21, unit: .day);
      final few = helper.format(value: 2, unit: .day);
      final many = helper.format(value: 5, unit: .day);

      // Assert
      expect(one, 'через 21 день');
      expect(few, 'через 2 дня');
      expect(many, 'через 5 дней');
    });

    test('takes the two form of Arabic', () {
      // Arrange
      final helper = _helper('ar');

      // Act
      final text = helper.format(value: -2, unit: .day);

      // Assert
      expect(text, 'قبل يومين');
    });

    test('writes Japanese', () {
      // Arrange
      final helper = _helper('ja');

      // Act
      final text = helper.format(value: -3, unit: .day);

      // Assert
      expect(normalize(text), '3 日前');
    });

    test('auto uses the word of the language for close offsets', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final yesterday = helper.format(value: -1, unit: .day, numeric: .auto);
      final dayAfter = helper.format(value: 2, unit: .day, numeric: .auto);
      final now = helper.format(value: 0, unit: .second, numeric: .auto);
      final lastMonth = helper.format(value: -1, unit: .month, numeric: .auto);

      // Assert
      expect(yesterday, 'hier');
      expect(dayAfter, 'après-demain');
      expect(now, 'maintenant');
      expect(lastMonth, 'le mois dernier');
    });

    test('always writes the number even for close offsets', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final yesterday = helper.format(value: -1, unit: .day);
      final zero = helper.format(value: 0, unit: .day);

      // Assert
      expect(normalize(yesterday), 'il y a 1 jour');
      expect(normalize(zero), 'dans 0 jour');
    });

    test('auto falls back to the number when no word exists', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final text = helper.format(value: -3, unit: .day, numeric: .auto);

      // Assert
      expect(text, '3 days ago');
    });

    test('writes each style in English', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final long = helper.format(value: -3, unit: .month);
      final short = helper.format(value: -3, unit: .month, style: .short);
      final narrow = helper.format(value: -3, unit: .month, style: .narrow);

      // Assert
      expect(long, '3 months ago');
      expect(short, '3 mo. ago');
      expect(narrow, '3mo ago');
    });

    test('writes each style in French', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final long = helper.format(value: 3, unit: .week);
      final short = helper.format(value: 3, unit: .week, style: .short);
      final narrow = helper.format(value: -3, unit: .day, style: .narrow);

      // Assert
      expect(normalize(long), 'dans 3 semaines');
      expect(normalize(short), 'dans 3 sem.');
      expect(normalize(narrow), '-3 j');
    });

    test('writes every unit in every style in every locale', () {
      // Arrange
      const tags = ['fr', 'en', 'de', 'pl', 'ar', 'ja', 'ru', 'zh_TW'];
      final texts = <String>[];

      // Act
      for (final tag in tags) {
        final helper = _helper(tag);
        for (final unit in TimeUnit.values) {
          for (final style in FormatStyle.values) {
            texts
              ..add(helper.format(value: -7, unit: unit, style: style))
              ..add(
                helper.format(
                  value: 1,
                  unit: unit,
                  style: style,
                  numeric: .auto,
                ),
              );
          }
        }
      }

      // Assert
      expect(texts, everyElement(isNotEmpty));
      expect(texts.where((text) => text.contains('{0}')), isEmpty);
    });

    test('groups the thousands of the count', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final text = helper.format(value: 1500, unit: .day);

      // Assert
      expect(normalize(text), 'dans 1 500 jours');
    });

    test('writes in English for a language CLDR does not know', () {
      // Arrange
      final helper = _helper('xx');

      // Act
      final text = helper.format(value: -1, unit: .day, numeric: .auto);

      // Assert
      expect(text, 'yesterday');
    });
  });

  group('from', () {
    final now = DateTime(2026, 11, 27, 12);

    test('says now under a minute with auto', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final text = helper.from(
        time: now.subtract(const Duration(seconds: 30)),
        now: now,
      );

      // Assert
      expect(text, 'maintenant');
    });

    test('counts seconds under a minute with always', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final text = helper.from(
        time: now.subtract(const Duration(seconds: 30)),
        now: now,
        numeric: .always,
      );

      // Assert
      expect(text, '30 seconds ago');
    });

    test('counts minutes under an hour', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final text = helper.from(
        time: now.subtract(const Duration(minutes: 5)),
        now: now,
      );

      // Assert
      expect(normalize(text), 'il y a 5 minutes');
    });

    test('counts hours on the same day', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final text = helper.from(
        time: now.add(const Duration(hours: 3)),
        now: now,
      );

      // Assert
      expect(text, 'in 3 hours');
    });

    test('says yesterday for the day before with auto', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final text = helper.from(time: DateTime(2026, 11, 26, 9), now: now);

      // Assert
      expect(text, 'hier');
    });

    test('counts one day for the day before with always', () {
      // Arrange
      final helper = _helper('de');

      // Act
      final text = helper.from(
        time: DateTime(2026, 11, 26, 9),
        now: now,
        numeric: .always,
      );

      // Assert
      expect(text, 'vor 1 Tag');
    });

    test('counts weeks under four weeks', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final text = helper.from(time: DateTime(2026, 12, 11), now: now);

      // Assert
      expect(normalize(text), 'dans 2 semaines');
    });

    test('counts calendar months under a year', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final text = helper.from(time: DateTime(2026, 7, 2), now: now);

      // Assert
      expect(text, '4 months ago');
    });

    test('says last year for any day of the year before with auto', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final text = helper.from(time: DateTime(2025, 1, 3), now: now);

      // Assert
      expect(text, 'last year');
    });

    test('counts years in the narrow style', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final text = helper.from(
        time: DateTime(2029, 3, 3),
        now: now,
        style: .narrow,
      );

      // Assert
      expect(text, 'in 3y');
    });
  });
}
