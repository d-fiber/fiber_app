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
import 'package:fiber_app/src/values/format/cldr/cldr_locale_data.dart';
import 'package:fiber_app/src/values/format/language/format_language.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/normalize.dart';

UnitHelper _helper(String tag) => UnitHelper(FormatLanguage.fixed(tag));

/// The long kilometer form of [category] in [tag], filled with [number].
String _kilometers({
  required String tag,
  required String category,
  required String number,
}) {
  final forms = CldrLocaleData.of(tag).units.kilometer.long;
  final form = switch (category) {
    'zero' => forms.zero,
    'two' => forms.two,
    'many' => forms.many,
    _ => forms.other,
  };
  return (form ?? forms.other).replaceAll('{0}', number);
}

final class _Written {
  final num value;
  final int digits;

  const _Written({required this.value, required this.digits});
}

void main() {
  test('French writes litre for every number under 2, decimals included', () {
    // Arrange
    final helper = _helper('fr');
    const values = [
      _Written(value: 0.5, digits: 1),
      _Written(value: 1, digits: 0),
      _Written(value: 1.5, digits: 1),
      _Written(value: 2, digits: 0),
      _Written(value: 1.99, digits: 2),
    ];

    // Act
    final texts = [
      for (final value in values)
        helper.format(
          value: value.value,
          unit: .liter,
          style: .long,
          digits: value.digits,
        ),
    ].map(normalize);

    // Assert
    expect(texts, [
      '0,5 litre',
      '1 litre',
      '1,5 litre',
      '2 litres',
      '1,99 litre',
    ]);
  });

  test('English writes 1 mile but 1.0 and 1.5 miles', () {
    // Arrange
    final helper = _helper('en');
    const values = [
      _Written(value: 1, digits: 0),
      _Written(value: 1, digits: 1),
      _Written(value: 1.5, digits: 1),
    ];

    // Act
    final texts = [
      for (final value in values)
        helper.format(
          value: value.value,
          unit: .mile,
          style: .long,
          digits: value.digits,
        ),
    ];

    // Assert
    expect(texts, ['1 mile', '1.0 miles', '1.5 miles']);
  });

  test('the form follows the rounded number, not the value', () {
    // Arrange
    final helper = _helper('fr');

    // Act
    final rounded = normalize(
      helper.format(value: 1.96, unit: .liter, style: .long),
    );
    final kept = normalize(
      helper.format(value: 1.96, unit: .liter, style: .long, digits: 1),
    );

    // Assert
    expect(rounded, '2 litres');
    expect(kept, '2,0 litres');
  });

  test('Polish and Russian take the fraction form of a decimal', () {
    // Arrange
    final polish = _helper('pl');
    final russian = _helper('ru');

    // Act
    final texts = [
      polish.format(value: 1, unit: .kilometer, style: .long),
      polish.format(value: 1.5, unit: .kilometer, style: .long, digits: 1),
      polish.format(value: 5, unit: .kilometer, style: .long),
      russian.format(value: 1, unit: .kilometer, style: .long),
      russian.format(value: 1.5, unit: .kilometer, style: .long, digits: 1),
      russian.format(value: 5, unit: .kilometer, style: .long),
    ].map(normalize);

    // Assert
    expect(texts, [
      '1 kilometr',
      '1,5 kilometra',
      '5 kilometrów',
      '1 километр',
      '1,5 километра',
      '5 километров',
    ]);
  });

  test('Arabic reads the value of a decimal for zero, one and two', () {
    // Arrange
    final helper = _helper('ar');

    // Act
    final texts = [
      helper.format(value: 0, unit: .kilometer, style: .long, digits: 1),
      helper.format(value: 2, unit: .kilometer, style: .long, digits: 1),
      helper.format(value: 1.5, unit: .kilometer, style: .long, digits: 1),
    ];

    // Assert
    expect(texts, [
      _kilometers(tag: 'ar', category: 'zero', number: '0.0'),
      _kilometers(tag: 'ar', category: 'two', number: '2.0'),
      _kilometers(tag: 'ar', category: 'other', number: '1.5'),
    ]);
  });

  test('Welsh gives the many form to 6.0 and the other one to 1.5', () {
    // Arrange
    final helper = _helper('cy');

    // Act
    final texts = [
      helper.format(value: 6, unit: .kilometer, style: .long, digits: 1),
      helper.format(value: 1.5, unit: .kilometer, style: .long, digits: 1),
    ];

    // Assert
    expect(texts, [
      _kilometers(tag: 'cy', category: 'many', number: '6.0'),
      _kilometers(tag: 'cy', category: 'other', number: '1.5'),
    ]);
  });

  test('a file size takes the form of its decimals', () {
    // Arrange
    final helper = _helper('fr');

    // Act
    final text = helper.fileSize(size: DataSize.megabytes(1.5), style: .long);

    // Assert
    expect(normalize(text), '1,5 mégaoctet');
  });
}
