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

import 'package:fiber_app/src/values/format/language/format_language.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('canonicalizes a fixed tag', () {
    // Arrange
    final language = FormatLanguage.fixed('pt-BR');

    // Act
    final tag = language.tag;
    final short = language.short;

    // Assert
    expect(tag, 'pt_BR');
    expect(short, 'pt');
  });

  test('reads the source again at each call', () {
    // Arrange
    var current = 'fr';
    final language = FormatLanguage(() => current);

    // Act
    final before = language.tag;
    current = 'de';
    final after = language.tag;

    // Assert
    expect(before, 'fr');
    expect(after, 'de');
  });

  test('follows a new source once it is set', () {
    // Arrange
    final language = FormatLanguage.fixed('fr');

    // Act
    language.source = () => 'ja';

    // Assert
    expect(language.tag, 'ja');
  });

  test('gives the region of the tag or the likely one', () {
    // Arrange
    final tags = ['pt_BR', 'fr', 'de_CH', 'es_419'];

    // Act
    final regions = tags.map((tag) => FormatLanguage.fixed(tag).region).toList();

    // Assert
    expect(regions, ['BR', 'FR', 'CH', null]);
  });

  test('falls back to English for an unknown language', () {
    // Arrange
    final language = FormatLanguage.fixed('xx');

    // Act
    final dateLocale = language.dateLocale;
    final numberLocale = language.numberLocale;

    // Assert
    expect(dateLocale, 'en');
    expect(numberLocale, 'en');
  });
}
