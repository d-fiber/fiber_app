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

import '../support/normalize.dart';

UnitHelper _helper(String tag) => UnitHelper(FormatLanguage.fixed(tag));

final class _Case {
  final String tag;
  final String distance;
  final String weight;
  final String temperature;
  final String speed;

  const _Case({
    required this.tag,
    required this.distance,
    required this.weight,
    required this.temperature,
    required this.speed,
  });
}

const List<_Case> _cases = [
  _Case(
    tag: 'fr',
    distance: '1,3 km',
    weight: '3,5 kg',
    temperature: '21 °C',
    speed: '50 km/h',
  ),
  _Case(
    tag: 'en',
    distance: '0.8 mi',
    weight: '7.7 lb',
    temperature: '70°F',
    speed: '31 mph',
  ),
  _Case(
    tag: 'en_GB',
    distance: '0.8 mi',
    weight: '7.7 lb',
    temperature: '21°C',
    speed: '31 mph',
  ),
  _Case(
    tag: 'de',
    distance: '1,3 km',
    weight: '3,5 kg',
    temperature: '21 °C',
    speed: '50 km/h',
  ),
  _Case(
    tag: 'es_US',
    distance: '0.8 mi',
    weight: '7.7 lb',
    temperature: '70 °F',
    speed: '31 mi/h',
  ),
  _Case(
    tag: 'ja',
    distance: '1.3 km',
    weight: '3.5 kg',
    temperature: '21°C',
    speed: '50 km/h',
  ),
];

void main() {
  for (final example in _cases) {
    test('measures follow the system of ${example.tag}', () {
      // Arrange
      final helper = _helper(example.tag);

      // Act
      final texts = [
        helper.distance(length: Length.meters(1250)),
        helper.weight(mass: Mass.grams(3480)),
        helper.temperature(temperature: Temperature.celsius(21)),
        helper.speed(speed: Speed.kilometersPerHour(50)),
      ].map(normalize);

      // Assert
      expect(texts, [
        example.distance,
        example.weight,
        example.temperature,
        example.speed,
      ]);
    });
  }

  test('an explicit system or scale wins over the region', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final texts = [
      helper.distance(length: Length.meters(1250), system: .metric),
      helper.temperature(temperature: Temperature.celsius(21), scale: .celsius),
    ];

    // Assert
    expect(texts, ['1.3 km', '21°C']);
  });

  test('a measure given in another unit is converted first', () {
    // Arrange
    final helper = _helper('fr');

    // Act
    final texts = [
      helper.distance(length: Length.miles(1)),
      helper.weight(mass: Mass.pounds(1)),
      helper.temperature(temperature: Temperature.fahrenheit(212)),
      helper.speed(speed: Speed.metersPerSecond(10)),
      helper.fileSize(size: DataSize.mebibytes(1.5)),
      helper.volume(volume: Volume.of(value: 1, unit: .gallonUs)),
      helper.area(area: Area.of(value: 1, unit: .acre)),
    ].map(normalize);

    // Assert
    expect(texts, [
      '1,6 km',
      '454 g',
      '100 °C',
      '36 km/h',
      '1,6 Mo',
      '3,8 l',
      '4 047 m²',
    ]);
  });

  test('each quantity is imperial in the regions CLDR 49 prefers it', () {
    // Arrange
    const regions = ['US', 'GB', 'LR', 'MM', 'FR', 'CA', 'BS', null];

    // Act
    final systems = {
      for (final quantity in UnitQuantity.values)
        quantity: [for (final region in regions) quantity.systemOf(region)],
    };

    // Assert
    expect(systems, {
      for (final quantity in UnitQuantity.values)
        quantity: [
          UnitSystem.imperial,
          UnitSystem.imperial,
          ...List.filled(6, UnitSystem.metric),
        ],
    });
  });

  test('TemperatureScale.ofRegion is Fahrenheit where CLDR says so', () {
    // Arrange
    const regions = [
      'US',
      'BS',
      'BZ',
      'KY',
      'PR',
      'PW',
      'LR',
      'MM',
      'GB',
      'CA',
      'FR',
      null,
    ];

    // Act
    final scales = [
      for (final region in regions) TemperatureScale.ofRegion(region),
    ];

    // Assert
    expect(scales, [
      ...List.filled(6, TemperatureScale.fahrenheit),
      ...List.filled(6, TemperatureScale.celsius),
    ]);
  });

  test('Format.unit writes a typed measure in the language of the app', () {
    // Arrange
    Format.set(() => 'fr');

    // Act
    final text = Format.unit.distance(length: Length.meters(1500));

    // Assert
    expect(normalize(text), '1,5 km');
  });
}
