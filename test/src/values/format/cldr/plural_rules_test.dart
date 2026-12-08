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

import 'package:fiber_app/src/values/format/cldr/cldr_locale_data.dart';
import 'package:fiber_app/src/values/format/cldr/plural_category.dart';
import 'package:fiber_app/src/values/format/cldr/plural_operands.dart';
import 'package:flutter_test/flutter_test.dart';

List<PluralCategory> _categories({
  required String tag,
  required List<String> numbers,
}) => [
  for (final number in numbers)
    CldrLocaleData.of(tag).pluralRule(PluralOperands.parse(number)),
];

void main() {
  test('French gives one to every number under 2, decimals included', () {
    // Arrange
    const numbers = ['0', '0.5', '1', '1.5', '1.99', '2', '2.0', '1000000'];

    // Act
    final categories = _categories(tag: 'fr', numbers: numbers);

    // Assert
    expect(categories, [
      ...List.filled(5, PluralCategory.one),
      PluralCategory.other,
      PluralCategory.other,
      PluralCategory.many,
    ]);
  });

  test('English gives one to 1 written without decimals only', () {
    // Arrange
    const numbers = ['1', '1.0', '1.5', '0', '2'];

    // Act
    final categories = _categories(tag: 'en', numbers: numbers);

    // Assert
    expect(categories, [
      PluralCategory.one,
      ...List.filled(4, PluralCategory.other),
    ]);
  });

  test('Portuguese of Portugal and of Brazil differ on 0 and 1.5', () {
    // Arrange
    const numbers = ['0', '1.5'];

    // Act
    final brazil = _categories(tag: 'pt_BR', numbers: numbers);
    final portugal = _categories(tag: 'pt_PT', numbers: numbers);

    // Assert
    expect(brazil, [PluralCategory.one, PluralCategory.one]);
    expect(portugal, [PluralCategory.other, PluralCategory.other]);
  });

  test('Polish and Russian give other to any decimal', () {
    // Arrange
    const numbers = ['1', '2', '5', '22', '1.5', '2.0', '5.5'];

    // Act
    final polish = _categories(tag: 'pl', numbers: numbers);
    final russian = _categories(tag: 'ru', numbers: numbers);

    // Assert
    const expected = [
      PluralCategory.one,
      PluralCategory.few,
      PluralCategory.many,
      PluralCategory.few,
      PluralCategory.other,
      PluralCategory.other,
      PluralCategory.other,
    ];
    expect(polish, expected);
    expect(russian, expected);
  });

  test('Arabic reads the value, so 1.0 is one and 1.5 other', () {
    // Arrange
    const numbers = ['0', '0.0', '1.0', '2.0', '3.0', '11.0', '1.5', '100'];

    // Act
    final categories = _categories(tag: 'ar', numbers: numbers);

    // Assert
    expect(categories, [
      PluralCategory.zero,
      PluralCategory.zero,
      PluralCategory.one,
      PluralCategory.two,
      PluralCategory.few,
      PluralCategory.many,
      PluralCategory.other,
      PluralCategory.other,
    ]);
  });

  test('Welsh has six categories and gives other to 1.5', () {
    // Arrange
    const numbers = ['0', '1', '2', '3', '6', '1.5', '6.0', '4'];

    // Act
    final categories = _categories(tag: 'cy', numbers: numbers);

    // Assert
    expect(categories, [
      PluralCategory.zero,
      PluralCategory.one,
      PluralCategory.two,
      PluralCategory.few,
      PluralCategory.many,
      PluralCategory.other,
      PluralCategory.many,
      PluralCategory.other,
    ]);
  });

  test('Latvian and Icelandic read the visible decimals', () {
    // Arrange
    const latvian = ['0.1', '0.2', '10.0', '1.11'];
    const icelandic = ['1.1', '11.0', '2.1', '1.2'];

    // Act
    final latvianCategories = _categories(tag: 'lv', numbers: latvian);
    final icelandicCategories = _categories(tag: 'is', numbers: icelandic);

    // Assert
    expect(latvianCategories, [
      PluralCategory.one,
      PluralCategory.other,
      PluralCategory.zero,
      PluralCategory.zero,
    ]);
    expect(icelandicCategories, [
      PluralCategory.one,
      PluralCategory.other,
      PluralCategory.one,
      PluralCategory.other,
    ]);
  });
}
