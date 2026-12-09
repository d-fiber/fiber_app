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
import 'package:flutter_test/flutter_test.dart';

const ThemeColor _brand = ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8));
const ThemeColor _page = ThemeColor(light: Color(0xFFF8FAFC), dark: Color(0xFF0B1120));
const ThemeColor _ink = ThemeColor(light: Color(0xFF0F172A), dark: Color(0xFFF1F5F9));

const ThemeColors _colors = ThemeColors(
  action: ActionColors(primary: _brand),
  background: BackgroundColors(primary: _page),
  text: TextColors(primary: _ink),
);

void main() {
  test('reads the required colors in the light mode before any resolution', () {
    // Act
    final primary = _colors.action.primary;

    // Assert
    expect(primary, _brand.light);
    expect(_colors.background.primary, _page.light);
    expect(_colors.text.primary, _ink.light);
  });

  test('resolves every family in the dark mode', () {
    // Act
    final dark = _colors.resolve(1);

    // Assert
    expect(dark.action.primary, _brand.dark);
    expect(dark.background.primary, _page.dark);
    expect(dark.text.primary, _ink.dark);
    expect(dark.feedback.info, const Color(0xFF5AC8FA));
    expect(dark.surface.section, const Color(0xFF1C1C1E));
  });

  test('derives the softer texts from the main text color', () {
    // Act
    final dark = _colors.resolve(1).text;

    // Assert
    expect(dark.secondary, _ink.withOpacity(0.6).dark);
    expect(dark.placeholder, _ink.withOpacity(0.45).dark);
    expect(dark.tertiary, _ink.withOpacity(0.3).dark);
  });

  test('keeps a softer text that is given', () {
    // Arrange
    const colors = TextColors(primary: _ink, secondary: ThemeColor.both(Color(0xFF64748B)));

    // Act
    final secondary = colors.secondary;

    // Assert
    expect(secondary, const Color(0xFF64748B));
  });

  test('derives the link and the highlight from the color of the brand', () {
    // Act
    final action = _colors.resolve(1).action;

    // Assert
    expect(action.link, _brand.dark);
    expect(action.highlight, _brand.withOpacity(0.5).dark);
    expect(action.onPrimary, const Color(0xFFFFFFFF));
  });

  test('gives the bars the raised background unless given', () {
    // Arrange
    const raised = ThemeColor(light: Color(0xFFFFFFFF), dark: Color(0xFF111827));
    const colors = ThemeColors(
      action: ActionColors(primary: _brand),
      background: BackgroundColors(primary: _page, secondary: raised),
      text: TextColors(primary: _ink),
    );

    // Act
    final navigation = colors.resolve(1).navigation;

    // Assert
    expect(navigation.topBar, raised.dark);
    expect(navigation.bottomBar, raised.dark);
  });

  test('keeps the bars that are given', () {
    // Arrange
    const bar = ThemeColor.both(Color(0xFF123456));
    const colors = ThemeColors(
      action: ActionColors(primary: _brand),
      background: BackgroundColors(primary: _page),
      text: TextColors(primary: _ink),
      navigation: NavigationColors(topBar: bar, bottomBar: bar),
    );

    // Act
    final navigation = colors.resolve(1).navigation;

    // Assert
    expect(navigation.topBar, const Color(0xFF123456));
  });
}
