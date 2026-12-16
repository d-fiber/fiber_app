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

import 'package:fiber_app/theme/mobile.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

const Font _ios = Font(size: 17, weight: FontWeight.w400, height: 22 / 17, letterSpacing: -0.43);
const Font _android = Font(size: 14, weight: FontWeight.w400, height: 20 / 14, letterSpacing: 0.25);

ThemeFont _font({required Font android, required Font ios}) => ThemeFont(android: android, ios: ios);

void main() {
  group('ThemeFont of mobile', () {
    test('all gives one style to Android and iOS', () {
      // Arrange
      final font = _ios.strong;

      // Act
      final all = ThemeFont.all(font);

      // Assert
      expect(all.android, font);
      expect(all.ios, font);
    });

    test('equals a font of the same two styles, with the same hash', () {
      // Arrange
      final font = _font(android: _android, ios: _ios);

      // Act
      final same = _font(android: _android, ios: _ios);

      // Assert
      expect(same, font);
      expect(same.hashCode, font.hashCode);
    });

    test('tells apart fonts that differ on one system', () {
      // Arrange
      final font = _font(android: _android, ios: _ios);

      // Act
      final other = _font(android: _ios, ios: _ios);

      // Assert
      expect(other, isNot(font));
    });

    test('names the style of each system in its description', () {
      // Arrange
      final font = _font(android: _android, ios: _ios);

      // Act
      final description = font.toString();

      // Assert
      expect(description, allOf(contains('android:'), contains('ios:')));
    });
  });
}
