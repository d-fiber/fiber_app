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

import 'package:fiber_app/src/values/format/cldr/plural_category.dart';
import 'package:fiber_app/src/values/format/cldr/plural_forms.dart';
import 'package:flutter_test/flutter_test.dart';

const PluralForms _years = PluralForms(
  one: '{0} rok',
  few: '{0} lata',
  many: '{0} lat',
  other: '{0} roku',
);

void main() {
  test('writes the form of each category', () {
    // Arrange
    const categories = [
      PluralCategory.one,
      PluralCategory.few,
      PluralCategory.many,
      PluralCategory.other,
    ];

    // Act
    final texts = [
      for (final category in categories)
        _years.format(category: category, number: '2'),
    ];

    // Assert
    expect(texts, ['2 rok', '2 lata', '2 lat', '2 roku']);
  });

  test('falls back to other when a category has no form', () {
    // Arrange
    const forms = PluralForms(other: '{0} h');

    // Act
    final texts = [
      for (final category in PluralCategory.values) forms.select(category),
    ];

    // Assert
    expect(texts, everyElement('{0} h'));
  });

  test('keeps the number when the form of the category has none', () {
    // Arrange
    const forms = PluralForms(one: 'ساعة', other: '{0} ساعة');

    // Act
    final dropped = forms.format(category: .one, number: '-1');
    final kept = forms.format(category: .one, number: '-1', needsNumber: true);

    // Assert
    expect(dropped, 'ساعة');
    expect(kept, '-1 ساعة');
  });
}
