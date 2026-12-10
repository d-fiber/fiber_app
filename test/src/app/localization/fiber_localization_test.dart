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
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FiberLocalization', () {
    test('speaks American English with no delegate by default', () {
      // Arrange
      const localization = FiberLocalization();

      // Act
      final supportedLocales = localization.supportedLocales;

      // Assert
      expect(localization.locale, isNull);
      expect(supportedLocales, const <Locale>[Locale('en', 'US')]);
      expect(localization.delegates, isEmpty);
    });

    test('equals another of the same languages and delegates', () {
      // Arrange
      final first = FiberLocalization(
        locale: const Locale('fr'),
        supportedLocales: List.of(const [Locale('en'), Locale('fr')]),
        delegates: GlobalMaterialLocalizations.delegates,
      );

      // Act
      final second = FiberLocalization(
        locale: const Locale('fr'),
        supportedLocales: List.of(const [Locale('en'), Locale('fr')]),
        delegates: GlobalMaterialLocalizations.delegates,
      );

      // Assert
      expect(first, second);
      expect(first.hashCode, second.hashCode);
      expect(first, isNot(const FiberLocalization(locale: Locale('fr'))));
    });

    group('resolve', () {
      const localization = FiberLocalization(
        supportedLocales: <Locale>[Locale('en'), Locale('fr'), Locale('pt', 'BR')],
      );

      test('picks the favorite language of the device the app is written in', () {
        // Act
        final locale = localization.resolve(const <Locale>[Locale('de'), Locale('fr')]);

        // Assert
        expect(locale, const Locale('fr'));
      });

      test('picks a language of the app with the same language code', () {
        // Act
        final locale = localization.resolve(const <Locale>[Locale('pt', 'PT')]);

        // Assert
        expect(locale, const Locale('pt', 'BR'));
      });

      test('falls back to the first language of the app', () {
        // Act
        final locale = localization.resolve(const <Locale>[Locale('ja'), Locale('de')]);

        // Assert
        expect(locale, const Locale('en'));
      });

      test('keeps the language the app gives, whatever the device speaks', () {
        // Arrange
        const fixed = FiberLocalization(locale: Locale('fr'), supportedLocales: <Locale>[Locale('en'), Locale('fr')]);

        // Act
        final locale = fixed.resolve(const <Locale>[Locale('en')]);

        // Assert
        expect(locale, const Locale('fr'));
      });
    });
  });
}
