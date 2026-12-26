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

import 'package:fiber_app/mobile.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('text that may be null', () {
    test('orEmpty gives the text or an empty one', () {
      // Arrange
      const String? none = null;

      // Act
      final values = [none.orEmpty, 'Ada'.orEmpty];

      // Assert
      expect(values, ['', 'Ada']);
    });

    test('isNullOrEmpty and isNotNullOrEmpty', () {
      // Arrange
      const texts = <String?>[null, '', ' ', 'a'];

      // Act
      final empty = texts.map((text) => text.isNullOrEmpty).toList();
      final notEmpty = texts.map((text) => text.isNotNullOrEmpty).toList();

      // Assert
      expect(empty, [true, true, false, false]);
      expect(notEmpty, [false, false, true, true]);
    });

    test('isNullOrBlank and isNotNullOrBlank', () {
      // Arrange
      const texts = <String?>[null, '', ' \t\n', 'a', ' a '];

      // Act
      final blank = texts.map((text) => text.isNullOrBlank).toList();
      final notBlank = texts.map((text) => text.isNotNullOrBlank).toList();

      // Assert
      expect(blank, [true, true, true, false, false]);
      expect(notBlank, [false, false, false, true, true]);
    });

    test('counts the spaces of every script as blank', () {
      // Arrange
      const spaces = ['\u00A0', '\u1680', '\u2003', '\u202F', '\u205F', '\u3000', '\uFEFF', '\u2028'];

      // Act
      final blank = spaces.map((space) => space.isNullOrBlank).toList();

      // Assert
      expect(blank, everyElement(isTrue));
    });

    test('does not count invisible characters as blank', () {
      // Arrange
      const invisibles = ['\u200B', '\u200C', '\u200D', '\u2060'];

      // Act
      final blank = invisibles.map((invisible) => invisible.isNullOrBlank).toList();

      // Assert
      expect(blank, everyElement(isFalse));
    });

    test('orIfBlank keeps the text as it is or gives the fallback', () {
      // Arrange
      const String? none = null;

      // Act
      final values = [none.orIfBlank('Unknown'), '  '.orIfBlank('Unknown'), ' Ada '.orIfBlank('Unknown')];

      // Assert
      expect(values, ['Unknown', 'Unknown', ' Ada ']);
    });

    test('nullIfBlank keeps the text as it is or gives null', () {
      // Arrange
      const String? none = null;

      // Act
      final values = [none.nullIfBlank, ' '.nullIfBlank, ' Ada '.nullIfBlank];

      // Assert
      expect(values, [null, null, ' Ada ']);
    });

    test('isBlank and isNotBlank on a text', () {
      // Act
      final blank = [''.isBlank, ' '.isBlank, 'a'.isBlank];
      final notBlank = [''.isNotBlank, ' '.isNotBlank, 'a'.isNotBlank];

      // Assert
      expect(blank, [true, true, false]);
      expect(notBlank, [false, false, true]);
    });
  });

  group('list that may be null', () {
    test('orEmpty gives the same list, or an empty one that cannot change', () {
      // Arrange
      const List<int>? none = null;
      final items = [1, 2];

      // Act
      final empty = none.orEmpty;
      final same = items.orEmpty;

      // Assert
      expect(empty, isEmpty);
      expect(() => empty.add(1), throwsA(anything));
      expect(identical(same, items), isTrue);
    });

    test('isNullOrEmpty and isNotNullOrEmpty', () {
      // Arrange
      const lists = <List<int>?>[
        null,
        [],
        [1],
      ];

      // Act
      final empty = lists.map((list) => list.isNullOrEmpty).toList();
      final notEmpty = lists.map((list) => list.isNotNullOrEmpty).toList();

      // Assert
      expect(empty, [true, true, false]);
      expect(notEmpty, [false, false, true]);
    });
  });

  group('numbers that may be null', () {
    test('orZero gives 0 for a whole number', () {
      // Arrange
      const int? none = null;

      // Act
      final values = [none.orZero, 4.orZero];

      // Assert
      expect(values, [0, 4]);
    });

    test('orZero gives 0.0 for a decimal number', () {
      // Arrange
      const double? none = null;

      // Act
      final zero = none.orZero;

      // Assert
      expect(zero, isA<double>());
      expect(zero, 0.0);
    });
  });
}
