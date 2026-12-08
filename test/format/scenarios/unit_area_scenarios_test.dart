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

final class _AreaCase {
  final String tag;
  final List<String> metric;
  final List<String> imperial;

  const _AreaCase({
    required this.tag,
    required this.metric,
    required this.imperial,
  });
}

const List<_AreaCase> _cases = [
  _AreaCase(
    tag: 'en_US',
    metric: ['52 m²', '2.5 ha', '3.0 km²'],
    imperial: ['560 sq ft', '4.9 ac', '1.9 sq mi'],
  ),
  _AreaCase(
    tag: 'en_GB',
    metric: ['52 m²', '2.5 ha', '3.0 km²'],
    imperial: ['560 sq ft', '4.9 ac', '1.9 sq mi'],
  ),
  _AreaCase(
    tag: 'fr',
    metric: ['52 m²', '2,5 ha', '3,0 km²'],
    imperial: ['560 pi²', '4,9 ac', '1,9 mi²'],
  ),
  _AreaCase(
    tag: 'de',
    metric: ['52 m²', '2,5 ha', '3,0 km²'],
    imperial: ['560 ft²', '4,9 ac', '1,9 mi²'],
  ),
  _AreaCase(
    tag: 'ar',
    metric: ['52 م²', '2.5 هكتار', '3.0 كم²'],
    imperial: ['560 قدم²', '4.9 فدان', '1.9 ميل²'],
  ),
  _AreaCase(
    tag: 'ja',
    metric: ['52 m²', '2.5 ha', '3.0 km²'],
    imperial: ['560 ft²', '4.9 ac', '1.9 mi²'],
  ),
];

void main() {
  for (final example in _cases) {
    test('writes square meters, hectares and square kilometers in '
        '${example.tag}', () {
      // Arrange
      final helper = _helper(example.tag);

      // Act
      final texts = [
        helper.area(area: Area.squareMeters(52), system: .metric),
        helper.area(area: Area.hectares(2.5), system: .metric),
        helper.area(area: Area.squareKilometers(3), system: .metric),
      ].map(normalize);

      // Assert
      expect(texts, example.metric);
    });

    test('writes square feet, acres and square miles in ${example.tag}', () {
      // Arrange
      final helper = _helper(example.tag);

      // Act
      final texts = [
        helper.area(area: Area.squareMeters(52), system: .imperial),
        helper.area(area: Area.hectares(2), system: .imperial),
        helper.area(area: Area.squareKilometers(5), system: .imperial),
      ].map(normalize);

      // Assert
      expect(texts, example.imperial);
    });
  }

  test('follows the system of the region without one', () {
    // Arrange
    final american = _helper('en_US');
    final british = _helper('en_GB');
    final canadian = _helper('en_CA');

    // Act
    final us = american.area(area: Area.squareMeters(52));
    final gb = british.area(area: Area.squareMeters(52));
    final ca = canadian.area(area: Area.squareMeters(52));

    // Assert
    expect(us, '560 sq ft');
    expect(gb, '560 sq ft');
    expect(ca, '52 m²');
  });

  test('chooses the unit after rounding', () {
    // Arrange
    final helper = _helper('en_US');

    // Act
    final hectare = helper.area(
      area: Area.squareMeters(9999.6),
      system: .metric,
    );
    final squareKilometer = helper.area(
      area: Area.hectares(99.96),
      system: .metric,
    );
    final acre = helper.area(
      area: Area.of(value: 43559.6, unit: .squareFoot),
      system: .imperial,
    );

    // Assert
    expect(hectare, '1.0 ha');
    expect(squareKilometer, '1.0 km²');
    expect(acre, '1.0 ac');
  });

  test('takes the plural form of the language in the long style', () {
    // Arrange
    final english = _helper('en_US');
    final french = _helper('fr');
    final arabic = _helper('ar');

    // Act
    final texts = [
      english.area(area: Area.squareMeters(1), system: .metric, style: .long),
      english.area(area: Area.squareMeters(2), system: .metric, style: .long),
      french.area(area: Area.hectares(1.2), system: .metric, style: .long),
      french.area(area: Area.hectares(2.5), system: .metric, style: .long),
      arabic.area(
        area: Area.of(value: 1, unit: .acre),
        system: .imperial,
        style: .long,
        digits: 0,
      ),
      arabic.area(
        area: Area.of(value: 3, unit: .acre),
        system: .imperial,
        style: .long,
        digits: 0,
      ),
    ].map(normalize);

    // Assert
    expect(texts, [
      '1 square meter',
      '2 square meters',
      '1,2 hectare',
      '2,5 hectares',
      'فدان',
      '3 فدان',
    ]);
  });

  test('refuses a count of digits out of range', () {
    // Arrange
    final helper = _helper('en_US');

    // Act
    String area() => helper.area(area: Area.squareMeters(1), digits: -1);

    // Assert
    expect(area, throwsA(isA<InvalidDigitsError>()));
  });
}
