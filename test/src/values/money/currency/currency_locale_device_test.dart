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

import 'dart:io';

import 'package:fiber_app/src/values/money/currency/currency_locale.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('reads the language and the region of the device until the app gives its own', () {
    // Act
    final language = CurrencyLocale.language();
    final region = CurrencyLocale.region();

    // Assert
    expect(language, Platform.localeName);
    expect(region, CurrencyLocale.explicitRegionOf(Platform.localeName));
  });

  test('takes the region a locale names, and none from a locale that names none', () {
    // Act
    final french = CurrencyLocale.explicitRegionOf('fr_FR.UTF-8');
    final swiss = CurrencyLocale.explicitRegionOf('de-CH');
    final none = CurrencyLocale.explicitRegionOf('fr');

    // Assert
    expect(french, 'FR');
    expect(swiss, 'CH');
    expect(none, isNull);
  });
}
