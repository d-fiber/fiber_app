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

import 'package:fiber_app/theme/desktop.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

const Font _body = Font(size: 13, weight: FontWeight.w400, height: 16 / 13, letterSpacing: 0);
const Font _wide = Font(size: 14, weight: FontWeight.w400, height: 20 / 14, letterSpacing: 0);

ThemeFont _font({required Font macos, required Font windows, required Font linux}) =>
    ThemeFont(macos: macos, windows: windows, linux: linux);

void main() {
  group('ThemeFont of desktop', () {
    test('all gives one style to macOS, Windows and Linux', () {
      // Arrange
      final font = _wide.strong;

      // Act
      final all = ThemeFont.all(font);

      // Assert
      expect(all.macos, font);
      expect(all.windows, font);
      expect(all.linux, font);
    });

    test('equals a font of the same three styles, with the same hash', () {
      // Arrange
      final font = _font(macos: _body, windows: _wide, linux: _wide);

      // Act
      final same = _font(macos: _body, windows: _wide, linux: _wide);

      // Assert
      expect(same, font);
      expect(same.hashCode, font.hashCode);
    });

    test('tells apart fonts that differ on one system', () {
      // Arrange
      final font = _font(macos: _body, windows: _wide, linux: _wide);

      // Act
      final other = _font(macos: _body, windows: _wide, linux: _body);

      // Assert
      expect(other, isNot(font));
    });

    test('names the style of each system in its description', () {
      // Arrange
      final font = _font(macos: _body, windows: _wide, linux: _wide);

      // Act
      final description = font.toString();

      // Assert
      expect(description, allOf(contains('macos:'), contains('windows:'), contains('linux:')));
    });
  });
}
