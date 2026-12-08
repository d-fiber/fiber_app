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

final class _VolumeCase {
  final String tag;
  final List<String> metric;
  final List<String> imperial;

  const _VolumeCase({
    required this.tag,
    required this.metric,
    required this.imperial,
  });
}

const List<_VolumeCase> _cases = [
  _VolumeCase(
    tag: 'en_US',
    metric: ['330 mL', '1.5 L', '2.5 m³'],
    imperial: ['11.2 fl oz', '2.6 gal'],
  ),
  _VolumeCase(
    tag: 'en_GB',
    metric: ['330 ml', '1.5 l', '2.5 m³'],
    imperial: ['11.6 fl oz', '2.2 gal'],
  ),
  _VolumeCase(
    tag: 'fr',
    metric: ['330 ml', '1,5 l', '2,5 m³'],
    imperial: ['11,2 fl oz', '2,6 gal'],
  ),
  _VolumeCase(
    tag: 'de',
    metric: ['330 ml', '1,5 l', '2,5 m³'],
    imperial: ['11,2 fl oz', '2,6 gal'],
  ),
  _VolumeCase(
    tag: 'ar',
    metric: ['330 ملتر', '1.5 لتر', '2.5 م³'],
    imperial: ['11.2 أونصة سائلة', '2.6 غالون'],
  ),
  _VolumeCase(
    tag: 'ja',
    metric: ['330 ml', '1.5 L', '2.5 m³'],
    imperial: ['11.2 fl oz', '2.6 gal'],
  ),
];

void main() {
  for (final example in _cases) {
    test('writes milliliters, liters and cubic meters in ${example.tag}', () {
      // Arrange
      final helper = _helper(example.tag);

      // Act
      final texts = [
        helper.volume(volume: Volume.milliliters(330), system: .metric),
        helper.volume(volume: Volume.liters(1.5), system: .metric),
        helper.volume(volume: Volume.liters(2500), system: .metric),
      ].map(normalize);

      // Assert
      expect(texts, example.metric);
    });

    test('writes fluid ounces then gallons in ${example.tag}', () {
      // Arrange
      final helper = _helper(example.tag);

      // Act
      final texts = [
        helper.volume(volume: Volume.milliliters(330), system: .imperial),
        helper.volume(volume: Volume.liters(10), system: .imperial),
      ].map(normalize);

      // Assert
      expect(texts, example.imperial);
    });
  }

  test('follows the system of the region without one', () {
    // Arrange
    final american = _helper('en_US');
    final french = _helper('fr');

    // Act
    final us = american.volume(volume: Volume.liters(1.5));
    final fr = normalize(french.volume(volume: Volume.liters(1.5)));

    // Assert
    expect(us, '50.7 fl oz');
    expect(fr, '1,5 l');
  });

  test('takes the imperial gallon in British English only', () {
    // Arrange
    final british = _helper('en_GB');
    final american = _helper('en_US');
    final gallon = Volume.of(value: 1, unit: .gallonImperial);

    // Act
    final gb = british.volume(volume: gallon, system: .imperial, style: .long);
    final us = american.volume(volume: gallon, system: .imperial, style: .long);

    // Assert
    expect(gb, '1.0 gallons');
    expect(us, '1.2 gallons');
  });

  test('chooses the unit after rounding', () {
    // Arrange
    final helper = _helper('en_US');

    // Act
    final liter = helper.volume(
      volume: Volume.milliliters(999.6),
      system: .metric,
    );
    final cubicMeter = helper.volume(
      volume: Volume.liters(999.96),
      system: .metric,
    );
    final gallon = helper.volume(
      volume: Volume.of(value: 127.99, unit: .fluidOunceUs),
      system: .imperial,
    );

    // Assert
    expect(liter, '1.0 L');
    expect(cubicMeter, '1.0 m³');
    expect(gallon, '1.0 gal');
  });

  test('takes the plural form of the language in the long style', () {
    // Arrange
    final english = _helper('en_US');
    final french = _helper('fr');
    final arabic = _helper('ar');

    // Act
    final texts = [
      english.volume(
        volume: Volume.liters(1),
        system: .metric,
        style: .long,
        digits: 0,
      ),
      english.volume(
        volume: Volume.liters(2),
        system: .metric,
        style: .long,
        digits: 0,
      ),
      french.volume(volume: Volume.liters(1.2), system: .metric, style: .long),
      french.volume(volume: Volume.liters(2.5), system: .metric, style: .long),
      arabic.volume(
        volume: Volume.liters(1),
        system: .metric,
        style: .long,
        digits: 0,
      ),
      arabic.volume(
        volume: Volume.liters(3),
        system: .metric,
        style: .long,
        digits: 0,
      ),
    ].map(normalize);

    // Assert
    expect(texts, [
      '1 liter',
      '2 liters',
      '1,2 litre',
      '2,5 litres',
      'لتر',
      '3 لتر',
    ]);
  });

  test('refuses a count of digits out of range', () {
    // Arrange
    final helper = _helper('en_US');

    // Act
    String volume() => helper.volume(volume: Volume.liters(1), digits: 16);

    // Assert
    expect(volume, throwsA(isA<InvalidDigitsError>()));
  });
}
