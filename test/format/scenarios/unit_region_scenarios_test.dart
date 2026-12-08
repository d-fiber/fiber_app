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

final class _Region {
  final String tag;

  /// The distance, weight, temperature, volume, area and speed written.
  final List<String> expected;

  const _Region({required this.tag, required this.expected});
}

const List<String> _imperial = [
  '0.8 mi',
  '7.7 lb',
  '2.6 gal',
  '560 sq ft',
  '31 mph',
];

const List<String> _metric = [
  '1.3 km',
  '3.5 kg',
  '21°C',
  '10.0 L',
  '52 m²',
  '50 km/h',
];

const List<_Region> _regions = [
  _Region(
    tag: 'en-US',
    expected: ['0.8 mi', '7.7 lb', '71°F', '2.6 gal', '560 sq ft', '31 mph'],
  ),
  _Region(
    tag: 'en-GB',
    expected: ['0.8 mi', '7.7 lb', '21°C', '2.2 gal', '560 sq ft', '31 mph'],
  ),
  _Region(tag: 'en-LR', expected: _metric),
  _Region(tag: 'en-MM', expected: _metric),
  _Region(tag: 'en-FR', expected: _metric),
  _Region(
    tag: 'en-CA',
    expected: ['1.3 km', '3.5 kg', '21 °C', '10.0 L', '52 m²', '50 km/h'],
  ),
  _Region(
    tag: 'en-BS',
    expected: ['1.3 km', '3.5 kg', '71°F', '10.0 L', '52 m²', '50 km/h'],
  ),
];

void main() {
  for (final region in _regions) {
    test('${region.tag} writes each quantity in the units CLDR 49 prefers', () {
      // Arrange
      final helper = UnitHelper(FormatLanguage.fixed(region.tag));

      // Act
      final texts = [
        helper.distance(length: Length.meters(1250)),
        helper.weight(mass: Mass.grams(3480)),
        helper.temperature(temperature: Temperature.celsius(21.4)),
        helper.volume(volume: Volume.liters(10)),
        helper.area(area: Area.squareMeters(52)),
        helper.speed(speed: Speed.kilometersPerHour(50)),
      ].map(normalize);

      // Assert
      expect(texts, region.expected);
    });
  }

  test('an imperial system asked for outside its regions takes US gallons', () {
    // Arrange
    final helper = UnitHelper(FormatLanguage.fixed('en-FR'));

    // Act
    final texts = [
      helper.distance(length: Length.meters(1250), system: .imperial),
      helper.weight(mass: Mass.grams(3480), system: .imperial),
      helper.volume(volume: Volume.liters(10), system: .imperial),
      helper.area(area: Area.squareMeters(52), system: .imperial),
      helper.speed(speed: Speed.kilometersPerHour(50), system: .imperial),
    ].map(normalize);

    // Assert
    expect(texts, _imperial);
  });
}
