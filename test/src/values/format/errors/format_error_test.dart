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

FormatLanguage get _english => FormatLanguage.fixed('en');

void main() {
  test('a count of decimals out of range names the count and the range', () {
    // Arrange
    final helper = NumberHelper(_english);

    // Act
    String decimal() => helper.decimal(value: 1, digits: 16);

    // Assert
    expect(
      decimal,
      throwsA(
        isA<InvalidDigitsError>()
            .having((error) => error.digits, 'digits', 16)
            .having((error) => error.message, 'message', 'Cannot write 16 decimals: digits must be between 0 and 15.'),
      ),
    );
  });

  test('a duration in less than one unit names the count of units asked', () {
    // Arrange
    final helper = DurationHelper(_english);

    // Act
    String format() => helper.format(duration: const Duration(hours: 1), maxUnits: 0);

    // Assert
    expect(
      format,
      throwsA(
        isA<InvalidMaxUnitsError>()
            .having((error) => error.maxUnits, 'maxUnits', 0)
            .having(
              (error) => error.toString(),
              'text',
              'Cannot write a duration in 0 units: maxUnits must be at least 1.',
            ),
      ),
    );
  });

  test('a year before 1 names the year and why it is refused', () {
    // Arrange
    final helper = DateHelper(_english);
    final ancient = DateTime(-500);

    // Act
    String short() => helper.short(ancient);

    // Assert
    expect(
      short,
      throwsA(
        isA<UnsupportedYearError>()
            .having((error) => error.date, 'date', ancient)
            .having((error) => error.message, 'message', startsWith('Cannot write the year -500: dates are written')),
      ),
    );
  });
}
