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

DateHelper _helper(String tag) => DateHelper(FormatLanguage.fixed(tag));

final DateTime _date = DateTime(2026, 11, 27, 14, 5, 9);

void main() {
  test('writes the shortcuts in French', () {
    // Arrange
    final helper = _helper('fr');

    // Act
    final short = helper.short(_date);
    final medium = helper.medium(_date);
    final long = helper.long(_date);
    final time = helper.time(_date);
    final dateTime = helper.dateTime(_date);
    final dayMonth = helper.dayMonth(_date);
    final monthYear = helper.monthYear(_date);
    final weekday = helper.weekday(_date);

    // Assert
    expect(short, '27/11/2026');
    expect(medium, '27 nov. 2026');
    expect(long, 'vendredi 27 novembre 2026');
    expect(time, '14:05');
    expect(dateTime, '27/11/2026 14:05');
    expect(dayMonth, '27 novembre');
    expect(monthYear, 'novembre 2026');
    expect(weekday, 'vendredi');
  });

  test('writes the time on a 12 hour clock in English', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final time = helper.time(_date);

    // Assert
    expect(normalize(time), '2:05 PM');
  });

  test('writes a pattern and the ISO date', () {
    // Arrange
    final helper = _helper('de');

    // Act
    final pattern = helper.pattern(date: _date, pattern: 'EEE d MMM');
    final iso = helper.iso(_date);

    // Assert
    expect(pattern, 'Fr. 27 Nov.');
    expect(iso, '2026-11-27');
  });

  test('combines a date style and a time style', () {
    // Arrange
    final helper = _helper('fr');

    // Act
    final text = helper.format(
      moment: _date,
      date: .abbrMonthWeekdayDay,
      time: .hourMinute,
    );

    // Assert
    expect(text, 'ven. 27 nov. 14:05');
  });

  test('writes the date in figures when no style is given', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final text = helper.format(moment: _date);

    // Assert
    expect(text, '11/27/2026');
  });

  test('writes the quarter styles', () {
    // Arrange
    final helper = _helper('fr');

    // Act
    final abbr = helper.format(moment: _date, date: .abbrQuarter);
    final full = helper.format(moment: _date, date: .yearQuarter);

    // Assert
    expect(abbr, 'T4');
    expect(full, '4e trimestre 2026');
  });

  test('writes the 24 hour time styles', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final text = helper.format(moment: _date, time: .hour24MinuteSecond);

    // Assert
    expect(text, '14:05:09');
  });

  test('writes every date style in several languages', () {
    // Arrange
    const tags = ['fr', 'en', 'de', 'ja', 'ar', 'pl'];
    final texts = <String>[];

    // Act
    for (final tag in tags) {
      final helper = _helper(tag);
      for (final style in DateStyle.values) {
        texts.add(helper.format(moment: _date, date: style));
      }
    }

    // Assert
    expect(texts, hasLength(tags.length * DateStyle.values.length));
    expect(texts, everyElement(isNotEmpty));
  });

  test('writes every time style in several languages', () {
    // Arrange
    const tags = ['fr', 'en', 'de', 'ja', 'ar', 'pl'];
    final texts = <String>[];

    // Act
    for (final tag in tags) {
      final helper = _helper(tag);
      for (final style in TimeStyle.values) {
        texts.add(helper.format(moment: _date, time: style));
      }
    }

    // Assert
    expect(texts, hasLength(tags.length * TimeStyle.values.length));
    expect(texts, everyElement(isNotEmpty));
  });

  test('a helper that follows the language writes each one in turn', () {
    // Arrange
    var tag = 'fr';
    final helper = DateHelper(FormatLanguage(() => tag));

    // Act
    final french = helper.long(_date);
    tag = 'de';
    final german = helper.long(_date);
    tag = 'fr';
    final frenchAgain = helper.long(_date);

    // Assert
    expect(french, 'vendredi 27 novembre 2026');
    expect(german, 'Freitag, 27. November 2026');
    expect(frenchAgain, french);
  });
}
