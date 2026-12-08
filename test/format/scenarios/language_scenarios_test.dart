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

void main() {
  tearDown(() => Format.set(() => 'en'));

  const spellings = {
    'pt-BR': 'pt_BR',
    'pt_BR': 'pt_BR',
    'PT_br': 'pt_BR',
    'PT-BR': 'pt_BR',
    ' pt-BR ': 'pt_BR',
    'pt_BR.UTF-8': 'pt_BR',
    'pt-BR-u-ca-gregory': 'pt_BR',
    'EN': 'en',
    'zh-Hant-TW': 'zh_Hant_TW',
    'sr-latn': 'sr_Latn',
    'es-419': 'es_419',
  };

  for (final MapEntry(key: text, value: tag) in spellings.entries) {
    test("the tag '$text' reads as $tag", () {
      // Arrange
      final language = FormatLanguage.fixed(text);

      // Act
      final read = language.tag;

      // Assert
      expect(read, tag);
    });
  }

  test('every spelling of Brazilian Portuguese formats alike', () {
    // Arrange
    final texts = [
      'pt-BR',
      'PT_br',
      ' pt-BR ',
      'pt_BR.UTF-8',
      'pt-BR-u-nu-latn',
    ];

    // Act
    final days = {
      for (final text in texts)
        RelativeTimeHelper(FormatLanguage.fixed(text))
            .format(value: -1, unit: .day, numeric: .auto),
    };
    final numbers = {
      for (final text in texts)
        NumberHelper(FormatLanguage.fixed(text)).decimal(value: 1234.5),
    };

    // Assert
    expect(days, {'ontem'});
    expect(numbers, {'1.234,5'});
  });

  test('Traditional Chinese without a region writes Traditional Chinese', () {
    // Arrange
    final traditional = DurationHelper(FormatLanguage.fixed('zh-Hant'));
    final taiwanese = DurationHelper(FormatLanguage.fixed('zh_TW'));
    const hour = Duration(hours: 1, minutes: 5);

    // Act
    final text = traditional.long(duration: hour);

    // Assert
    expect(text, taiwanese.long(duration: hour));
  });

  test('a garbage tag formats in English', () {
    // Arrange
    final texts = ['', 'xx', 'C', '_', '-', '123', 'und'];

    // Act
    final days = {
      for (final text in texts)
        RelativeTimeHelper(FormatLanguage.fixed(text))
            .format(value: -1, unit: .day, numeric: .auto),
    };

    // Assert
    expect(days, {'yesterday'});
  });

  test('a tag that names no language reads as und', () {
    // Arrange
    final language = FormatLanguage.fixed('');

    // Act
    final tag = language.tag;

    // Assert
    expect(tag, 'und');
  });

  test('an unknown region falls back to the language', () {
    // Arrange
    final language = FormatLanguage.fixed('fr_ZZ');

    // Act
    final day = RelativeTimeHelper(language)
        .format(value: -1, unit: .day, numeric: .auto);

    // Assert
    expect(day, 'hier');
    expect(language.region, 'ZZ');
  });

  test('an area has no region, so its prices keep the default currency', () {
    // Arrange
    final language = FormatLanguage.fixed('es_419');

    // Act
    final region = language.region;
    final currency = CurrencyHelper(language: language).regional;

    // Assert
    expect(region, isNull);
    expect(currency, Currency.eur);
  });

  test('a change of source applies to the very next call', () {
    // Arrange
    var tag = 'fr';
    Format.set(() => tag);

    // Act
    final french = Format.relative.format(
      value: -1,
      unit: .day,
      numeric: .auto,
    );
    tag = 'de';
    final german = Format.relative.format(
      value: -1,
      unit: .day,
      numeric: .auto,
    );
    Format.set(() => 'it');
    final italian = Format.relative.format(
      value: -1,
      unit: .day,
      numeric: .auto,
    );

    // Assert
    expect(french, 'hier');
    expect(german, 'gestern');
    expect(italian, 'ieri');
  });

  test('a source that alternates languages is followed at each call', () {
    // Arrange
    var calls = 0;
    Format.set(() => (calls++).isEven ? 'fr' : 'en');

    // Act
    final texts = [
      for (var index = 0; index < 4; index++)
        Format.relative.format(value: -1, unit: .day, numeric: .auto),
    ];

    // Assert
    expect(texts, ['hier', 'yesterday', 'hier', 'yesterday']);
  });
}
