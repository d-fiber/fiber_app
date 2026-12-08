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

DurationHelper _helper(String tag) => DurationHelper(FormatLanguage.fixed(tag));

const Duration _hourAndFive = Duration(hours: 1, minutes: 5);

void main() {
  group('clock', () {
    test('shows minutes and seconds under an hour', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final text = helper.clock(const Duration(minutes: 3, seconds: 42));

      // Assert
      expect(text, '03:42');
    });

    test('shows the hours past an hour and a sign when negative', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final text = helper.clock(
        -const Duration(hours: 1, minutes: 5, seconds: 9),
      );

      // Assert
      expect(text, '-1:05:09');
    });
  });

  group('format', () {
    test('joins the long units in French', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final text = helper.long(duration: _hourAndFive);

      // Assert
      expect(normalize(text), '1 heure et 5 minutes');
    });

    test('joins three units with a comma and et in French', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final text = helper.format(
        duration: const Duration(days: 2, hours: 3, minutes: 4),
        maxUnits: 3,
      );

      // Assert
      expect(normalize(text), '2 jours, 3 heures et 4 minutes');
    });

    test('writes the short and narrow styles in French', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final short = helper.short(duration: _hourAndFive);
      final narrow = helper.narrow(duration: _hourAndFive);

      // Assert
      expect(normalize(short), '1 h et 5 min');
      expect(normalize(narrow), '1h 5min');
    });

    test('writes the three styles in English', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final long = helper.long(duration: _hourAndFive);
      final short = helper.short(duration: _hourAndFive);
      final narrow = helper.narrow(duration: _hourAndFive);

      // Assert
      expect(long, '1 hour, 5 minutes');
      expect(short, '1 hr, 5 min');
      expect(narrow, '1h 5m');
    });

    test('joins with und in German', () {
      // Arrange
      final helper = _helper('de');

      // Act
      final text = helper.format(
        duration: const Duration(hours: 2, minutes: 1, seconds: 3),
        maxUnits: 3,
      );

      // Assert
      expect(text, '2 Stunden, 1 Minute und 3 Sekunden');
    });

    test('takes the many form of Russian minutes', () {
      // Arrange
      final helper = _helper('ru');

      // Act
      final text = helper.long(duration: const Duration(minutes: 5));

      // Assert
      expect(text, '5 минут');
    });

    test('writes Japanese', () {
      // Arrange
      final helper = _helper('ja');

      // Act
      final text = helper.long(duration: _hourAndFive);

      // Assert
      expect(normalize(text), '1 時間 5 分');
    });

    test('keeps only the largest units that are not zero', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final text = helper.long(
        duration: const Duration(days: 1, minutes: 5, seconds: 9),
      );

      // Assert
      expect(text, '1 day, 5 minutes');
    });

    test('writes zero seconds for an empty duration', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final text = helper.long(duration: Duration.zero);

      // Assert
      expect(normalize(text), '0 seconde');
    });

    test('puts a minus sign on the first number of a negative duration', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final text = helper.long(duration: -_hourAndFive);

      // Assert
      expect(text, '-1 hour, 5 minutes');
    });

    test('writes in English for a language CLDR does not know', () {
      // Arrange
      final helper = _helper('xx');

      // Act
      final text = helper.long(duration: _hourAndFive);

      // Assert
      expect(text, '1 hour, 5 minutes');
    });
  });
}
