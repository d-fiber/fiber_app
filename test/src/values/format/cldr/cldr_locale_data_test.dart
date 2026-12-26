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
import 'package:fiber_app/src/values/format/cldr/cldr_locales.g.dart';
import 'package:fiber_app/src/values/format/cldr/plural_operands.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

final PluralOperands _five = PluralOperands.parse('5');

void main() {
  setUpAll(initializeDateFormatting);

  test('has data for every locale intl formats dates in', () {
    // Arrange
    final locales = dateTimeSymbolMap().keys;

    // Act
    final missing = [
      for (final locale in locales)
        if (!cldrLocales.containsKey(locale)) locale,
    ];

    // Assert
    expect(missing, isEmpty);
  });

  test('maps intl names to their CLDR folders', () {
    // Arrange
    const tags = ['pt_BR', 'pt_PT', 'zh_TW', 'zh_HK', 'iw', 'sr_Latn'];

    // Act
    final sources = tags.map((tag) => CldrLocaleData.of(tag).source).toList();

    // Assert
    expect(sources, ['pt', 'pt-PT', 'zh-Hant', 'zh-Hant-HK', 'he', 'sr-Latn']);
  });

  test('finds the language of a region intl does not know', () {
    // Arrange
    const tag = 'fr-BE';

    // Act
    final data = CldrLocaleData.of(tag);

    // Assert
    expect(data.locale, 'fr');
  });

  test('falls back to English for a locale missing from CLDR', () {
    // Arrange
    const tag = 'xx_YY';

    // Act
    final data = CldrLocaleData.of(tag);

    // Assert
    expect(data.locale, 'en');
    expect(data.relative.day.long.previous, 'yesterday');
  });

  test('stores the likely region of a language', () {
    // Arrange
    const tags = ['fr', 'en', 'ja', 'es_419'];

    // Act
    final regions = tags.map((tag) => CldrLocaleData.of(tag).region).toList();

    // Assert
    expect(regions, ['FR', 'US', 'JP', null]);
  });

  test('has relative words and plural forms that fill a number', () {
    // Arrange
    final patterns = <String>[];

    // Act
    for (final data in cldrLocales.values) {
      final day = data.relative.day.long;
      patterns
        ..add(day.future.select(data.pluralRule(_five)))
        ..add(day.past.select(data.pluralRule(_five)));
    }

    // Assert
    expect(patterns, everyElement(contains('{0}')));
  });

  test('uses canonical intl names as keys', () {
    // Arrange
    final keys = cldrLocales.keys;

    // Act
    final changed = [
      for (final key in keys)
        if (Intl.canonicalizedLocale(key) != key) key,
    ];

    // Assert
    expect(changed, isEmpty);
  });
}
