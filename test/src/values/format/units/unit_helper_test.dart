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

UnitHelper _helper(String tag) => UnitHelper(FormatLanguage.fixed(tag));

void main() {
  group('fileSize', () {
    test('writes octets in French', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final megabytes = helper.fileSize(size: const DataSize.bytes(1500000));
      final bytes = helper.fileSize(size: const DataSize.bytes(512));

      // Assert
      expect(normalize(megabytes), '1,5 Mo');
      expect(normalize(bytes), '512 o');
    });

    test('writes bytes in English', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final short = helper.fileSize(size: const DataSize.bytes(1500000));
      final long = helper.fileSize(
        size: const DataSize.bytes(1500000),
        style: .long,
      );

      // Assert
      expect(short, '1.5 MB');
      expect(long, '1.5 megabytes');
    });

    test('stops at the petabyte', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final text = helper.fileSize(
        size: const DataSize.bytes(1 << 62),
        digits: 0,
      );

      // Assert
      expect(text, '4,612 PB');
    });
  });

  group('distance', () {
    test('writes meters then kilometers', () {
      // Arrange
      final helper = _helper('fr');

      // Act
      final meters = helper.distance(
        length: Length.meters(850),
        system: .metric,
      );
      final kilometers = helper.distance(
        length: Length.meters(1250),
        system: .metric,
      );

      // Assert
      expect(normalize(meters), '850 m');
      expect(normalize(kilometers), '1,3 km');
    });

    test('writes feet then miles in the imperial system', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final feet = helper.distance(
        length: Length.meters(30),
        system: .imperial,
      );
      final miles = helper.distance(
        length: Length.meters(5000),
        system: .imperial,
      );

      // Assert
      expect(feet, '98 ft');
      expect(miles, '3.1 mi');
    });

    test('spells kilometers in the long style', () {
      // Arrange
      final helper = _helper('de');

      // Act
      final text = helper.distance(
        length: Length.meters(2500),
        style: .long,
        system: .metric,
      );

      // Assert
      expect(text, '2,5 Kilometer');
    });
  });

  group('weight', () {
    test('writes grams then kilograms', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final grams = helper.weight(mass: Mass.grams(500), system: .metric);
      final kilograms = helper.weight(mass: Mass.grams(2500), system: .metric);

      // Assert
      expect(grams, '500 g');
      expect(kilograms, '2.5 kg');
    });

    test('writes ounces then pounds in the imperial system', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final ounces = helper.weight(mass: Mass.grams(100), system: .imperial);
      final pounds = helper.weight(mass: Mass.grams(1000), system: .imperial);

      // Assert
      expect(ounces, '3.5 oz');
      expect(pounds, '2.2 lb');
    });
  });

  group('temperature', () {
    test('writes Celsius as the language does', () {
      // Arrange
      final french = _helper('fr');
      final english = _helper('en');

      // Act
      final frenchText = french.temperature(
        temperature: Temperature.celsius(21.4),
        scale: .celsius,
      );
      final englishText = english.temperature(
        temperature: Temperature.celsius(21.4),
        scale: .celsius,
      );

      // Assert
      expect(normalize(frenchText), '21 °C');
      expect(englishText, '21°C');
    });

    test('converts to Fahrenheit', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final text = helper.temperature(
        temperature: Temperature.celsius(21),
        scale: .fahrenheit,
        style: .long,
      );

      // Assert
      expect(text, '70 degrees Fahrenheit');
    });
  });

  group('speed', () {
    test('writes kilometers per hour and miles per hour', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final metric = helper.speed(
        speed: Speed.kilometersPerHour(50),
        system: .metric,
      );
      final imperial = helper.speed(
        speed: Speed.kilometersPerHour(50),
        system: .imperial,
      );

      // Assert
      expect(metric, '50 km/h');
      expect(imperial, '31 mph');
    });
  });

  group('format', () {
    test('takes the plural form of the language', () {
      // Arrange
      final helper = _helper('pl');

      // Act
      final few = helper.format(value: 3, unit: .hour, style: .long);
      final many = helper.format(value: 5, unit: .hour, style: .long);

      // Assert
      expect(few, '3 godziny');
      expect(many, '5 godzin');
    });

    test('takes the other form for a decimal in English', () {
      // Arrange
      final helper = _helper('en');

      // Act
      final text = helper.format(
        value: 1,
        unit: .mile,
        style: .long,
        digits: 1,
      );

      // Assert
      expect(text, '1.0 miles');
    });

    test('writes every unit in every style in every locale', () {
      // Arrange
      const tags = ['fr', 'en', 'de', 'pl', 'ar', 'ja', 'ru', 'xx'];
      final texts = <String>[];

      // Act
      for (final tag in tags) {
        final helper = _helper(tag);
        for (final unit in MeasureUnit.values) {
          for (final style in FormatStyle.values) {
            texts.add(helper.format(value: 2, unit: unit, style: style));
          }
        }
      }

      // Assert
      expect(texts, everyElement(isNotEmpty));
      expect(texts.where((text) => text.contains('{0}')), isEmpty);
    });

    test('writes in English for a language CLDR does not know', () {
      // Arrange
      final helper = _helper('xx');

      // Act
      final text = helper.format(value: 3, unit: .hour, style: .long);

      // Assert
      expect(text, '3 hours');
    });
  });
}
