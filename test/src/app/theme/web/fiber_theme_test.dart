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
import 'package:fiber_app/theme/web.dart';
import 'package:flutter_test/flutter_test.dart';

const ThemeColor _brand = ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8));

final class _Colors extends ThemeColors {
  const _Colors(super.screen)
    : super(
        action: const ActionColors(primary: _brand),
        background: const BackgroundColors(primary: ThemeColor.both(Color(0xFFFFFFFF))),
        text: const TextColors(primary: ThemeColor.both(Color(0xFF000000))),
      );

  Color get banner => resolve(const ThemeColor(light: Color(0xFFFEF3C7), dark: Color(0xFF78350F)));
}

final class _Spacing extends ThemeSpacing {
  const _Spacing() : super(pagePadding: 24);

  double get column => 320;
}

final class _Theme extends FiberTheme<_Colors, ThemeInteraction, _Spacing, ThemeRadii, ThemeDurations> {
  const _Theme()
    : super(
        colors: _Colors.new,
        fonts: const ThemeFonts(family: GenAssetFont('Inter')),
        interaction: ThemeInteraction.new,
        spacing: const _Spacing(),
        radii: const ThemeRadii(),
        durations: const ThemeDurations(),
      );
}

void main() {
  group('FiberTheme', () {
    test('gives the values the app adds, typed and in the mode of the screen', () {
      // Act
      final shown = const _Theme().resolve(darkness: 1, platform: FiberPlatform.macos);

      // Assert
      expect(shown.colors.banner, const Color(0xFF78350F));
      expect(shown.spacing.column, 320);
      expect(shown.spacing.pagePadding, 24);
      expect(shown.fonts.subtitle1.fontFamily, 'Inter');
    });
  });

  group('ThemeFonts', () {
    test('follows its scale from caption 2 to display', () {
      // Arrange
      final fonts = const ThemeFonts(family: FontFamily.system).resolve(FiberPlatform.macos);

      // Act
      final scale = <TextStyle>[
        fonts.caption2,
        fonts.caption2Strong,
        fonts.caption1,
        fonts.caption1Strong,
        fonts.caption1Stronger,
        fonts.body1,
        fonts.body1Strong,
        fonts.body1Stronger,
        fonts.subtitle2,
        fonts.subtitle2Stronger,
        fonts.subtitle1,
        fonts.title3,
        fonts.title2,
        fonts.title1,
        fonts.largeTitle,
        fonts.display,
      ];

      // Assert
      expect(
        [for (final style in scale) style.fontSize],
        <double>[10, 10, 12, 12, 12, 14, 14, 14, 16, 16, 20, 24, 28, 32, 40, 68],
      );
      expect(fonts.display.height, 92 / 68);
      expect(fonts.body1Stronger.fontWeight, FontWeight.w700);
    });

    test('gives one style in every browser', () {
      // Arrange
      const fonts = ThemeFonts(family: GenAssetFont('Inter'));

      // Act
      final sizes = [for (final platform in FiberPlatform.values) fonts.resolve(platform).body1.fontSize];

      // Assert
      expect(sizes, <double>[14, 14, 14, 14, 14]);
    });

    test('a strong font stops at the heaviest weight', () {
      // Arrange
      const font = ThemeFont(size: 12, weight: FontWeight.w800);

      // Act
      final strong = font.strong;

      // Assert
      expect(strong.weight, FontWeight.w900);
    });
  });

  group('ThemeInteraction', () {
    test('a control is 40 pixels in every browser, and keeps a color that is given', () {
      // Arrange
      final screens = <ThemeScreen>[
        for (final platform in FiberPlatform.values) ThemeScreen(darkness: 1, platform: platform, brand: _brand),
      ];

      // Act
      final interactions = <ThemeInteraction>[
        for (final screen in screens) ThemeInteraction(screen, hovered: const ThemeColor.both(Color(0x14000000))),
      ];

      // Assert
      expect([for (final interaction in interactions) interaction.minTarget], <double>[40, 40, 40, 40, 40]);
      expect(interactions.first.hovered, const Color(0x14000000));
      expect(interactions.first.hasPointer, isTrue);
    });
  });
}
