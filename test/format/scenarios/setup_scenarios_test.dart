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
import 'package:intl/date_symbol_data_custom.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/date_time_patterns.dart';

import '../support/normalize.dart';

void main() {
  test('a date needs no setup, even after Flutter loaded its languages', () {
    // Arrange
    initializeDateFormattingCustom(
      locale: 'de',
      symbols: dateTimeSymbolMap()['de'],
      patterns: dateTimePatternMap()['de'],
    );
    final french = DateHelper(FormatLanguage.fixed('fr'));

    // Act
    final text = french.long(DateTime(2026, 11, 27));

    // Assert
    expect(text, 'vendredi 27 novembre 2026');
  });

  test('the languages loaded before keep formatting their dates', () {
    // Arrange
    final german = DateHelper(FormatLanguage.fixed('de'));

    // Act
    final text = german.long(DateTime(2026, 11, 27));

    // Assert
    expect(text, 'Freitag, 27. November 2026');
  });

  test('American English formats a date with no setup too', () {
    // Arrange
    final american = DateHelper(FormatLanguage.fixed('en_US'));

    // Act
    final text = american.short(DateTime(2026, 11, 27));

    // Assert
    expect(text, '11/27/2026');
  });

  test('numbers, prices, durations and units need no setup', () {
    // Arrange
    final language = FormatLanguage.fixed('fr');

    // Act
    final number = NumberHelper(language).decimal(value: 1.5);
    final price = CurrencyHelper(language: language).price(amount: 1);
    final duration = DurationHelper(language)
        .long(duration: const Duration(hours: 1));
    final relative = RelativeTimeHelper(language).format(value: -1, unit: .day);

    // Assert
    expect(number, '1,5');
    expect(price, isNotEmpty);
    expect(normalize(duration), '1 heure');
    expect(relative, 'il y a 1 jour');
  });
}
