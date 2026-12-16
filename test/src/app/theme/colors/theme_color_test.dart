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
import 'package:fiber_app/src/app/theme/shown_theme.dart';
import 'package:fiber_app/theme/mobile.dart';
import 'package:flutter_test/flutter_test.dart';

const Color _white = Color(0xFFFFFFFF);
const Color _black = Color(0xFF000000);

void _showDark(bool isDark) {
  ShownTheme.current.isDark = isDark;
  addTearDown(ShownTheme.current.reset);
}

void main() {
  test('gives the light color in the light mode and the dark one in the dark mode', () {
    // Arrange
    const color = ThemeColor(light: _white, dark: _black);

    // Act
    final light = color.color;
    _showDark(true);
    final dark = color.color;

    // Assert
    expect(light, _white);
    expect(dark, _black);
  });

  test('both gives one color in the two modes', () {
    // Arrange
    _showDark(true);

    // Act
    const color = ThemeColor.both(_white);

    // Assert
    expect(color.color, _white);
    expect(color, const ThemeColor(light: _white, dark: _white));
  });

  test('withOpacity fades both modes', () {
    // Arrange
    const color = ThemeColor(light: _white, dark: _black);

    // Act
    final faded = color.withOpacity(0.5);

    // Assert
    expect(faded.light.a, closeTo(0.5, 0.01));
    expect(faded.dark.a, closeTo(0.5, 0.01));
    expect(faded.dark.r, _black.r);
  });

  test('both gives its color to the light and the dark mode', () {
    // Arrange
    final color = _white.withValues(alpha: 0.5);

    // Act
    final both = ThemeColor.both(color);

    // Assert
    expect(both.light, color);
    expect(both.dark, color);
  });

  test('equals a color of the same two modes, with the same hash, and tells apart another', () {
    // Arrange
    final color = ThemeColor(light: _white.withValues(alpha: 0.5), dark: _black);

    // Act
    final same = ThemeColor(light: _white.withValues(alpha: 0.5), dark: _black);
    final other = ThemeColor(light: _white, dark: _black.withValues(alpha: 0.5));

    // Assert
    expect(same, color);
    expect(same.hashCode, color.hashCode);
    expect(other, isNot(color));
    expect(color.toString(), allOf(contains('light:'), contains('dark:')));
  });
}
