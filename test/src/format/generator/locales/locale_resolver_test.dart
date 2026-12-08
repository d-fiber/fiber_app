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

import 'package:fiber_app/src/format/generator/locales/locale_resolver.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const resolver = LocaleResolver(
    available: {'en', 'pt', 'pt-PT', 'sr-Latn', 'he'},
    likely: {
      'en': 'en-Latn-US',
      'pt': 'pt-Latn-BR',
      'sr': 'sr-Cyrl-RS',
      'he': 'he-Hebr-IL',
    },
  );

  test('takes the exact folder of a locale', () {
    // Arrange
    const locale = 'pt_PT';

    // Act
    final resolution = resolver.resolve(locale);

    // Assert
    expect(resolution.folder, 'pt-PT');
    expect(resolution.region, 'PT');
    expect(resolution.isApproximate, isFalse);
  });

  test('takes the language for its likely region', () {
    // Arrange
    const locale = 'pt_BR';

    // Act
    final resolution = resolver.resolve(locale);

    // Assert
    expect(resolution.folder, 'pt');
    expect(resolution.isApproximate, isFalse);
  });

  test('reads the legacy code intl uses for a language', () {
    // Arrange
    const locale = 'iw';

    // Act
    final resolution = resolver.resolve(locale);

    // Assert
    expect(resolution.folder, 'he');
    expect(resolution.region, 'IL');
  });

  test('flags a language standing in for a region it does not cover', () {
    // Arrange
    const locale = 'en_ISO';

    // Act
    final resolution = resolver.resolve(locale);

    // Assert
    expect(resolution.folder, 'en');
    expect(resolution.isApproximate, isTrue);
  });

  test('leaves a locale without a folder when CLDR has none', () {
    // Arrange
    const locale = 'xx';

    // Act
    final resolution = resolver.resolve(locale);

    // Assert
    expect(resolution.folder, isNull);
    expect(resolution.isApproximate, isTrue);
  });
}
