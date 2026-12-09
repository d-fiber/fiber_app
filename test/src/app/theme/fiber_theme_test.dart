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

const ThemeColors _colors = ThemeColors(
  action: ActionColors(
    primary: ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8)),
  ),
  background: BackgroundColors(
    primary: ThemeColor(light: Color(0xFFF8FAFC), dark: Color(0xFF0B1120)),
  ),
  text: TextColors(
    primary: ThemeColor(light: Color(0xFF0F172A), dark: Color(0xFFF1F5F9)),
  ),
);

void main() {
  test('each theme names its family', () {
    // Act
    const themes = <FiberTheme>[
      MobileTheme(
        colors: _colors,
        fonts: MobileFonts(family: FontFamily.system),
      ),
      DesktopTheme(
        colors: _colors,
        fonts: DesktopFonts(family: FontFamily.system),
      ),
      WebTheme(
        colors: _colors,
        fonts: WebFonts(family: FontFamily.system),
      ),
    ];

    // Assert
    expect([for (final theme in themes) theme.family], FiberPlatformFamily.values);
  });

  test('a desktop theme is quicker, tighter and wider apart than a mobile one unless given', () {
    // Arrange
    const mobile = MobileTheme(
      colors: _colors,
      fonts: MobileFonts(family: FontFamily.system),
    );
    const desktop = DesktopTheme(
      colors: _colors,
      fonts: DesktopFonts(family: FontFamily.system),
    );

    // Act
    final durations = [mobile.durations.normal, desktop.durations.normal];

    // Assert
    expect(durations, [const Duration(milliseconds: 250), const Duration(milliseconds: 200)]);
    expect(desktop.radii.medium, lessThan(mobile.radii.medium));
    expect(desktop.spacing.page, greaterThan(mobile.spacing.page));
  });

  test('resolves the colors, the fonts and the interaction on one system and in one mode', () {
    // Arrange
    const theme = MobileTheme(
      colors: _colors,
      fonts: MobileFonts(family: FontFamily.system),
    );

    // Act
    final resolved = theme.resolve(darkness: 1, platform: FiberPlatform.ios);

    // Assert
    expect(resolved.isDark, isTrue);
    expect(resolved.colors.action.primary, const Color(0xFF818CF8));
    expect(resolved.fonts.body1.fontSize, 17);
    expect(resolved.interaction.minTarget, 44);
    expect(resolved.family, FiberPlatformFamily.mobile);
  });

  test('gives the standard theme of each family', () {
    // Act
    final families = [for (final family in FiberPlatformFamily.values) FiberTheme.standardOf(family).family];

    // Assert
    expect(families, FiberPlatformFamily.values);
  });
}
