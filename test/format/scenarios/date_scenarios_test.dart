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

final List<DateTime> _moments = [
  DateTime(1),
  DateTime(9999, 12, 31, 23, 59, 59),
  DateTime(2024, 2, 29, 12),
  DateTime.utc(2026, 3, 29, 1, 30),
  DateTime(2026, 11, 27, 14, 5, 9),
  DateTime(275760),
];

void main() {
  for (final locale in cldrLocales.keys) {
    test('every date and time style writes a text in $locale', () {
      // Arrange
      final helper = DateHelper(FormatLanguage.fixed(locale));
      final empty = <String>[];

      // Act
      for (final moment in _moments) {
        for (final date in [null, ...DateStyle.values]) {
          for (final time in [null, ...TimeStyle.values]) {
            final text = helper.format(moment: moment, date: date, time: time);
            if (text.trim().isEmpty) {
              empty.add('$moment $date $time');
            }
          }
        }
      }

      // Assert
      expect(empty, isEmpty);
    });
  }

  test('a leap day is written as the 29th of February', () {
    // Arrange
    final helper = DateHelper(FormatLanguage.fixed('en'));

    // Act
    final text = helper.long(DateTime(2024, 2, 29));

    // Assert
    expect(text, 'Thursday, February 29, 2024');
  });

  test('the first and the last years of four digits are written', () {
    // Arrange
    final helper = DateHelper(FormatLanguage.fixed('fr'));

    // Act
    final first = helper.short(DateTime(1));
    final last = helper.short(DateTime(9999, 12, 31));
    final iso = helper.iso(DateTime(1));

    // Assert
    expect(first, '01/01/1');
    expect(last, '31/12/9999');
    expect(iso, '0001-01-01');
  });

  test('a year before 1 is refused instead of losing its sign', () {
    // Arrange
    final helper = DateHelper(FormatLanguage.fixed('en'));
    final ancient = DateTime(-500);

    // Act
    String short() => helper.short(ancient);
    String iso() => helper.iso(ancient);
    String pattern() => helper.pattern(date: ancient, pattern: 'y');

    // Assert
    expect(short, throwsA(isA<UnsupportedYearError>()));
    expect(iso, throwsA(isA<UnsupportedYearError>()));
    expect(pattern, throwsA(isA<UnsupportedYearError>()));
  });

  test('the farthest date a DateTime holds is written', () {
    // Arrange
    final helper = DateHelper(FormatLanguage.fixed('en'));

    // Act
    final text = helper.short(DateTime(275760));

    // Assert
    expect(text, '1/1/275760');
  });

  test('a UTC date shows its UTC time, not the local one', () {
    // Arrange
    final helper = DateHelper(FormatLanguage.fixed('en'));
    final utc = DateTime.utc(2026, 11, 27, 14, 5);

    // Act
    final text = helper.time(utc);

    // Assert
    expect(normalize(text), '2:05 PM');
  });

  test('a local date shows the same fields as the UTC date of its fields', () {
    // Arrange
    final helper = DateHelper(FormatLanguage.fixed('de'));

    // Act
    final local = helper.dateTime(DateTime(2026, 3, 29, 12, 30));
    final utc = helper.dateTime(DateTime.utc(2026, 3, 29, 12, 30));

    // Assert
    expect(local, utc);
  });

  test('the day of a change to summer time keeps its date', () {
    // Arrange
    final helper = DateHelper(FormatLanguage.fixed('fr'));

    // Act
    final text = helper.long(DateTime(2026, 3, 29));

    // Assert
    expect(text, 'dimanche 29 mars 2026');
  });

  test('a time a DST change skips is the one DateTime moved it to', () {
    // Arrange
    final helper = DateHelper(FormatLanguage.fixed('fr'));
    final skipped = DateTime(2026, 3, 29, 2, 30);

    // Act
    final text = helper.time(skipped);

    // Assert
    expect(text, helper.time(DateTime(2026, 3, 29, skipped.hour, 30)));
  });
}
