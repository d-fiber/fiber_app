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

import 'package:fiber_app/src/tooling/shared/project/entry_library.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('entryLibraryOf', () {
    test('gives the library of the family the pubspec names', () {
      // Arrange
      const pubspecs = <String>[
        'name: shop\nfiber:\n  family: mobile\n',
        'name: shop\nfiber:\n  family: desktop\n',
        'name: shop\nfiber:\n  family: web\n',
      ];

      // Act
      final libraries = pubspecs.map(entryLibraryOf).toList();

      // Assert
      expect(libraries, <String>[
        'package:fiber_app/mobile.dart',
        'package:fiber_app/desktop.dart',
        'package:fiber_app/web.dart',
      ]);
    });

    test('gives the mobile library when the pubspec names no family Fiber knows', () {
      // Arrange
      const pubspecs = <String?>[
        null,
        'name: shop\n',
        'name: shop\nfiber: mobile\n',
        'name: shop\nfiber:\n  family: watch\n',
        'name: shop\nfiber:\n  family: 3\n',
        '- not\n  a: [map',
      ];

      // Act
      final libraries = pubspecs.map(entryLibraryOf).toList();

      // Assert
      expect(libraries, everyElement('package:fiber_app/mobile.dart'));
    });
  });
}
