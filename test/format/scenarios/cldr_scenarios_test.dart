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
import 'package:fiber_app/src/values/format/cldr/cldr_locales.g.dart';
import 'package:fiber_app/src/values/format/cldr/plural_forms.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

List<PluralForms> _countedForms(CldrLocaleData data) => [
  for (final unit in TimeUnit.values)
    for (final style in FormatStyle.values) ...[
      data.relative.of(unit).of(style).future,
      data.relative.of(unit).of(style).past,
    ],
  for (final unit in MeasureUnit.values)
    for (final style in FormatStyle.values) data.units.of(unit).of(style),
];

void main() {
  test('there is CLDR data for every locale intl formats dates in', () {
    // Arrange
    final dateLocales = dateTimeSymbolMap().keys.toSet();

    // Act
    final locales = cldrLocales.keys.toSet();

    // Assert
    expect(locales, dateLocales);
    expect(locales, hasLength(120));
  });

  test('the other form of every counted phrase holds the number', () {
    // Arrange
    final missing = <String>[];

    // Act
    for (final MapEntry(key: locale, value: data) in cldrLocales.entries) {
      for (final forms in _countedForms(data)) {
        if (!forms.other.contains('{0}')) {
          missing.add('$locale ${forms.other}');
        }
      }
    }

    // Assert
    expect(missing, isEmpty);
  });

  test('every unit list joins two parts with both of them', () {
    // Arrange
    final broken = <String>[];

    // Act
    for (final MapEntry(key: locale, value: data) in cldrLocales.entries) {
      for (final style in FormatStyle.values) {
        final joined = data.unitLists.of(style).join(['A', 'B', 'C', 'D']);
        if (!joined.contains('A') ||
            !joined.contains('B') ||
            !joined.contains('C') ||
            !joined.contains('D')) {
          broken.add('$locale $style: $joined');
        }
      }
    }

    // Assert
    expect(broken, isEmpty);
  });

  test('an unknown locale falls back on English', () {
    // Arrange
    const unknown = ['xx', 'tlh', 'und', ''];

    // Act
    final sources = {for (final tag in unknown) CldrLocaleData.of(tag).source};

    // Assert
    expect(sources, {'en'});
  });

  test('an unknown region falls back on its language', () {
    // Arrange
    const tag = 'de_ZZ';

    // Act
    final data = CldrLocaleData.of(tag);

    // Assert
    expect(data.locale, 'de');
  });
}
