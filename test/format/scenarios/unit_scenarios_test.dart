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

UnitHelper _helper(String tag) => UnitHelper(FormatLanguage.fixed(tag));

const List<num> _values = [0, 1, 1.5, 2, -3, -0.4, 1e9, double.nan, 1e25];

void main() {
  for (final locale in cldrLocales.keys) {
    test('every unit and style writes a measure in $locale', () {
      // Arrange
      final helper = _helper(locale);
      final wrong = <String>[];

      // Act
      for (final unit in MeasureUnit.values) {
        for (final style in FormatStyle.values) {
          for (final value in _values) {
            final digits = value is double ? 1 : 0;
            final text = helper.format(
              value: value,
              unit: unit,
              style: style,
              digits: digits,
            );
            if (text.trim().isEmpty || text.contains('{')) {
              wrong.add('$unit $style $value: $text');
            }
          }
        }
      }

      // Assert
      expect(wrong, isEmpty);
    });
  }

  group('file sizes', () {
    final english = _helper('en');

    test('the unit changes at 1000', () {
      // Arrange
      const sizes = [999, 1000, 1001];

      // Act
      final texts = [
        for (final size in sizes) english.fileSize(size: DataSize.bytes(size)),
      ];

      // Assert
      expect(texts, ['999 byte', '1.0 kB', '1.0 kB']);
    });

    test('a size that rounds to 1000 of a unit is written in the next one', () {
      // Arrange
      const almostMegabyte = 999999;

      // Act
      final text = english.fileSize(size: const DataSize.bytes(almostMegabyte));

      // Assert
      expect(text, '1.0 MB');
    });

    test('a petabyte and past it stay in petabytes', () {
      // Arrange
      const petabyte = 1000000000000000;

      // Act
      final one = english.fileSize(size: const DataSize.bytes(petabyte));
      final many = english.fileSize(
        size: const DataSize.bytes(petabyte * 1000),
      );

      // Assert
      expect(one, '1.0 PB');
      expect(many, '1,000.0 PB');
    });

    test('decimals take the plural form CLDR gives them', () {
      // Arrange
      final french = _helper('fr');

      // Act
      final englishKilobyte = english.fileSize(
        size: const DataSize.bytes(1000),
        style: .long,
      );
      final frenchKilobyte = french.fileSize(
        size: const DataSize.bytes(1000),
        style: .long,
      );
      final englishByte = english.fileSize(
        size: const DataSize.bytes(1),
        style: .long,
      );

      // Assert
      expect(englishKilobyte, '1.0 kilobytes');
      expect(normalize(frenchKilobyte), '1,0 kilooctet');
      expect(englishByte, '1 byte');
    });
  });

  group('thresholds', () {
    final english = _helper('en');

    test('meters that round to a kilometer are written in kilometers', () {
      // Arrange
      const meters = 999.6;

      // Act
      final text = english.distance(
        length: Length.meters(meters),
        system: .metric,
      );

      // Assert
      expect(text, '1.0 km');
    });

    test('grams that round to a kilogram are written in kilograms', () {
      // Arrange
      const grams = 999.6;

      // Act
      final text = english.weight(mass: Mass.grams(grams), system: .metric);

      // Assert
      expect(text, '1.0 kg');
    });

    test('ounces that round to a pound are written in pounds', () {
      // Arrange
      const grams = 453.59;

      // Act
      final text = english.weight(mass: Mass.grams(grams), system: .imperial);

      // Assert
      expect(text, '1.0 lb');
    });

    test('feet turn into miles at a tenth of a mile', () {
      // Arrange
      const under = 160.9;
      const over = 161;

      // Act
      final feet = english.distance(
        length: Length.meters(under),
        system: .imperial,
      );
      final miles = english.distance(
        length: Length.meters(over),
        system: .imperial,
      );

      // Assert
      expect(feet, '528 ft');
      expect(miles, '0.1 mi');
    });
  });

  group('temperatures', () {
    final english = _helper('en');

    test('below zero keeps the sign, and a rounded zero drops it', () {
      // Arrange
      const temperatures = [-40, -0.4, -17.8];

      // Act
      final celsius = [
        for (final value in temperatures)
          english.temperature(
            temperature: Temperature.celsius(value),
            scale: .celsius,
          ),
      ];
      final fahrenheit = [
        for (final value in temperatures)
          english.temperature(
            temperature: Temperature.celsius(value),
            scale: .fahrenheit,
          ),
      ];

      // Assert
      expect(celsius, ['-40°C', '0°C', '-18°C']);
      expect(fahrenheit, ['-40°F', '31°F', '0°F']);
    });

    test('a missing reading is written NaN by format', () {
      // Arrange
      const reading = double.nan;

      // Act
      final text = english.format(value: reading, unit: .celsius);

      // Assert
      expect(text, 'NaN°C');
      expect(
        () => Temperature.celsius(reading),
        throwsA(isA<NonFiniteMeasureError>()),
      );
    });
  });

  test('an Arabic negative measure keeps its number', () {
    // Arrange
    final arabic = _helper('ar');

    // Act
    final text = arabic.format(value: -1, unit: .hour, style: .long);

    // Assert
    expect(text, '‎-1 ساعة');
  });

  test('a measure past 2^63 is written in scientific notation', () {
    // Arrange
    final english = _helper('en');

    // Act
    final text = english.format(value: 1e25, unit: .hour);

    // Assert
    expect(text, '1E25 hr');
  });

  test('a count of decimals outside 0 to 15 is refused', () {
    // Arrange
    final english = _helper('en');

    // Act
    String format() => english.format(value: 1, unit: .hour, digits: -1);
    String size() =>
        english.fileSize(size: const DataSize.bytes(1), digits: 16);
    String weight() =>
        english.weight(mass: Mass.grams(1), system: .imperial, digits: -1);

    // Assert
    expect(format, throwsA(isA<InvalidDigitsError>()));
    expect(size, throwsA(isA<InvalidDigitsError>()));
    expect(weight, throwsA(isA<InvalidDigitsError>()));
  });
}
