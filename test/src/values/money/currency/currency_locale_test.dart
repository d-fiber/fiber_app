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
import 'package:flutter_test/flutter_test.dart';

/// A language of the app, as the `Language` enum of strings gives it.
final class _Language implements TaggedLanguage {
  @override
  final String tag;

  const _Language(this.tag);
}

void main() {
  tearDown(() => Currency.useLocale(region: () => null, language: () => ''));

  group('Currency.current', () {
    test('takes the currency of the region of the device first', () {
      // Arrange
      Currency.useLocale(region: () => 'FR', language: () => 'en');

      // Act
      final currency = Currency.current;

      // Assert
      expect(currency, Currency.eur);
    });

    test('takes the country of the language without a region', () {
      // Arrange
      Currency.useLocale(region: () => null, language: () => 'fr-CH');

      // Act
      final currency = Currency.current;

      // Assert
      expect(currency, Currency.chf);
    });

    test('takes the likely country of a language that names none', () {
      // Arrange
      Currency.useLocale(region: () => null, language: () => 'ja');

      // Act
      final currency = Currency.current;

      // Assert
      expect(currency, Currency.jpy);
    });

    test('skips a region with no currency of its own', () {
      // Arrange
      Currency.useLocale(region: () => 'ZZ', language: () => 'pt-BR');

      // Act
      final currency = Currency.current;

      // Assert
      expect(currency, Currency.brl);
    });

    test('follows a new region at the next read', () {
      // Arrange
      var region = 'FR';
      Currency.useLocale(region: () => region, language: () => 'fr');
      final before = Currency.current;

      // Act
      region = 'CH';
      final after = Currency.current;

      // Assert
      expect(before, Currency.eur);
      expect(after, Currency.chf);
    });

    test('falls back to the euro when nothing names a country', () {
      // Arrange
      Currency.useLocale(region: () => null, language: () => '');

      // Act
      final currency = Currency.current;

      // Assert
      expect(currency, Currency.eur);
    });
  });

  group('Currency.languageOf', () {
    test('gives the currency of the country of each language', () {
      // Arrange
      const languages = [
        _Language('fr'),
        _Language('fr-CH'),
        _Language('en'),
        _Language('en-GB'),
        _Language('pt-BR'),
        _Language('pt'),
        _Language('ja'),
        _Language('de-AT'),
      ];

      // Act
      final currencies = [
        for (final language in languages) Currency.languageOf(language),
      ];

      // Assert
      expect(currencies, [
        Currency.eur,
        Currency.chf,
        Currency.usd,
        Currency.gbp,
        Currency.brl,
        Currency.brl,
        Currency.jpy,
        Currency.eur,
      ]);
    });

    test('reads the script of a language without a country', () {
      // Arrange
      const traditional = _Language('zh-Hant');
      const simplified = _Language('zh-Hans');

      // Act
      final taiwan = Currency.languageOf(traditional);
      final china = Currency.languageOf(simplified);

      // Assert
      expect(taiwan, Currency.twd);
      expect(china, Currency.cny);
    });

    test('reads every spelling a device or a settings screen uses', () {
      // Arrange
      const spellings = [
        _Language('pt_BR'),
        _Language('PT_br'),
        _Language(' pt-BR '),
        _Language('pt_BR.UTF-8'),
        _Language('pt-BR-u-ca-gregory'),
        _Language('pt-Latn-BR'),
      ];

      // Act
      final currencies = {
        for (final spelling in spellings) Currency.languageOf(spelling),
      };

      // Assert
      expect(currencies, {Currency.brl});
    });

    test('ignores the region of the device', () {
      // Arrange
      Currency.useLocale(region: () => 'JP', language: () => 'ja');

      // Act
      final currency = Currency.languageOf(const _Language('fr'));

      // Assert
      expect(currency, Currency.eur);
    });

    test('gives the euro for an area or an unknown language', () {
      // Arrange
      const tags = [_Language('es-419'), _Language('und'), _Language('')];

      // Act
      final currencies = {for (final tag in tags) Currency.languageOf(tag)};

      // Assert
      expect(currencies, {Currency.eur});
    });
  });
}
