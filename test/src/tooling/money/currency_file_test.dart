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

import 'package:fiber_app/src/tooling/money/currency_file.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  CurrencyFile file({required Map<String, String> likely}) => CurrencyFile(
    currencyData: {
      'fractions': {
        'DEFAULT': {'_digits': '2'},
      },
      'region': {
        'FR': [
          {
            'EUR': {'_from': '1999-01-01'},
          },
        ],
        'BR': [
          {
            'BRL': {'_from': '1994-07-01'},
          },
        ],
      },
    },
    names: {
      'EUR': {'displayName': 'Euro'},
      'BRL': {'displayName': 'Brazilian Real'},
    },
    likely: likely,
    available: {'fr', 'pt', 'pt-PT'},
  );

  test('writes the likely country of the languages of CLDR', () {
    // Arrange
    final currencies = file(likely: {'fr': 'fr-Latn-FR', 'pt': 'pt-Latn-BR'});

    // Act
    final source = currencies.render();

    // Assert
    expect(source, contains("'fr': 'FR',"));
    expect(source, contains("'pt': 'BR',"));
  });

  test('leaves out regions, areas, unknown languages and countries '
      'without a currency', () {
    // Arrange
    final currencies = file(
      likely: {
        'und': 'en-Latn-US',
        'und-FR': 'fr-Latn-FR',
        'fr-CA': 'fr-Latn-CA',
        'es': 'es-Latn-ES',
        'pt-Latn': 'pt-Latn-419',
        'fr-Latn': 'fr-Latn-AQ',
      },
    );

    // Act
    final source = currencies.render();
    final regions = source.substring(source.indexOf('_languageRegions = {'));

    // Assert
    expect(regions, isNot(contains("'und")));
    expect(regions, isNot(contains("'fr-CA'")));
    expect(regions, isNot(contains("'es'")));
    expect(regions, isNot(contains("'pt-Latn'")));
    expect(regions, isNot(contains("'fr-Latn'")));
  });

  test('gives the enum the members of the currency of the user', () {
    // Arrange
    final currencies = file(likely: const {});

    // Act
    final source = currencies.render();

    // Assert
    expect(source, contains('static Currency get current'));
    expect(source, contains('static Currency languageOf(TaggedLanguage'));
    expect(source, contains('static void useLocale('));
    expect(
      source,
      contains(
        "import 'package:fiber_app/src/values/money/currency/currency_locale.dart';",
      ),
    );
  });
}
