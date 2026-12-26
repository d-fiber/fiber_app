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
  group('capitalized', () {
    test('puts the first character in upper case, the rest as it is', () {
      // Arrange
      const texts = ['ada', 'e\u0301cole', '', ' ada', 'istanbul', 'ǆemal', '👩‍👩‍👧 family'];

      // Act
      final capitalized = texts.map((text) => text.capitalized).toList();

      // Assert
      expect(capitalized, ['Ada', 'E\u0301cole', '', ' ada', 'Istanbul', 'Ǆemal', '👩‍👩‍👧 family']);
    });
  });

  group('truncated', () {
    test('keeps a text that is short enough', () {
      // Act
      final texts = ['Hello'.truncated(max: 5), ''.truncated(max: 0)];

      // Assert
      expect(texts, ['Hello', '']);
    });

    test('cuts a long text with the ellipsis inside the max, without the space before it', () {
      // Act
      final cut = 'Hello world'.truncated(max: 7);

      // Assert
      expect(cut, 'Hello…');
    });

    test('never cuts a character in two', () {
      // Arrange
      const text = '👩‍👩‍👧👩‍👩‍👧👩‍👩‍👧🇫🇷🇫🇷';

      // Act
      final cut = text.truncated(max: 3);

      // Assert
      expect(cut, '👩‍👩‍👧👩‍👩‍👧…');
    });

    test('takes another ellipsis', () {
      // Act
      final cut = 'Hello world'.truncated(max: 8, ellipsis: '...');

      // Assert
      expect(cut, 'Hello...');
    });

    test('cuts without the ellipsis when it leaves no room', () {
      // Act
      final cut = 'Hello'.truncated(max: 2, ellipsis: '...');

      // Assert
      expect(cut, 'He');
    });

    test('throws an InvalidMaxError on a negative max', () {
      // Act
      String cut() => 'Hello'.truncated(max: -1);

      // Assert
      expect(cut, throwsA(isA<InvalidMaxError>().having((error) => error.minimum, 'minimum', 0)));
    });
  });

  group('initials', () {
    test('takes the first character of the first words, in upper case', () {
      // Arrange
      const names = ['Ada King Lovelace', 'ada', '  grace \t hopper ', 'Jean-Luc Picard', 'élise Ödegaard', '', ' '];

      // Act
      final initials = names.map((name) => name.initials()).toList();

      // Assert
      expect(initials, ['AK', 'A', 'GH', 'JP', 'ÉÖ', '', '']);
    });

    test('takes as many words as asked', () {
      // Act
      final initials = 'Ada King Lovelace'.initials(max: 3);

      // Assert
      expect(initials, 'AKL');
    });

    test('keeps an emoji whole', () {
      // Act
      final initials = '👩‍👩‍👧 Family'.initials();

      // Assert
      expect(initials, '👩‍👩‍👧F');
    });

    test('throws an InvalidMaxError below 1', () {
      // Act
      String initials() => 'Ada'.initials(max: 0);

      // Assert
      expect(initials, throwsA(isA<InvalidMaxError>().having((error) => error.minimum, 'minimum', 1)));
    });
  });
}
