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
import 'package:fiber_app/src/app/theme/scales/standard_durations.dart';
import 'package:fiber_app/src/app/theme/shown_theme.dart';
import 'package:fiber_app/src/app/theme/web/standard_fonts.dart';
import 'package:fiber_app/theme/web.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/theme_values.dart';

const ThemeColor _brand = ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8));

final class _Colors extends TestColors {
  const _Colors();

  @override
  FiberActionColors get action => const _ActionColors();

  Color get banner => const ThemeColor(light: Color(0xFFFEF3C7), dark: Color(0xFF78350F)).color;
}

final class _ActionColors extends TestActionColors {
  const _ActionColors();

  @override
  Color get primary => _brand.color;
}

final class _Fonts extends StandardFonts {
  const _Fonts();

  @override
  ThemeFontFamily get family => const GenAssetFont('Inter');
}

final class _Spacing extends TestSpacing {
  const _Spacing();

  @override
  double get pagePadding => 24;

  double get column => 320;
}

final class _Interaction extends FiberInteraction {
  const _Interaction();

  @override
  double get scrollbarThickness => 8;

  @override
  Color get pressed => brandAt(0.16);

  @override
  Color get focused => brandAt(0.12);

  @override
  Color get hovered => const Color(0x14000000);
}

final class _Theme extends FiberTheme {
  static const _Colors colors = _Colors();
  static const _Fonts fonts = _Fonts();
  static const _Spacing spacing = _Spacing();
  static const _Interaction interaction = _Interaction();

  const _Theme()
    : super(
        colors: colors,
        fonts: fonts,
        interaction: interaction,
        spacing: spacing,
        radii: const TestRadii(),
        durations: const StandardDurations(),
      );

  @override
  ThemeChangeAnimation get themeChangeAnimation => const ThemeChangeAnimation.fade();
}

/// Shows [_Theme] in the dark mode when [isDark], on [platform], as `FiberApp` would.
void _show({required bool isDark, required FiberPlatform platform}) {
  ShownTheme.current
    ..isDark = isDark
    ..adaptedPlatform = platform
    ..theme = const _Theme();
  addTearDown(ShownTheme.current.reset);
}

void main() {
  group('FiberTheme', () {
    test('gives the values the app adds, typed and in the mode shown', () {
      // Arrange
      _show(isDark: true, platform: FiberPlatform.macos);

      // Act
      final banner = _Theme.colors.banner;

      // Assert
      expect(banner, const Color(0xFF78350F));
      expect(_Theme.spacing.column, 320);
      expect(_Theme.spacing.pagePadding, 24);
      expect(_Theme.fonts.subtitle1.fontFamily, 'Inter');
    });
  });

  group('FiberFonts', () {
    test('follows its scale from caption 2 to display', () {
      // Arrange
      const fonts = _Fonts();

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
        <double>[10, 10, 12, 12, 12, 16, 14, 14, 16, 16, 20, 24, 28, 32, 40, 56],
      );
      expect(fonts.display.height, 64 / 56);
      expect(fonts.body1Stronger.fontWeight, FontWeight.w700);
    });

    test('gives one style in every browser', () {
      // Act
      final sizes = <double?>[for (final platform in FiberPlatform.values) _bodySizeOn(platform)];

      // Assert
      expect(sizes, <double>[16, 16, 16, 16, 16]);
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

  group('FiberInteraction', () {
    test('works out a control of 40 pixels in every browser, and keeps a color the app overrides', () {
      // Act
      final targets = <double>[for (final platform in FiberPlatform.values) _targetOn(platform)];

      // Assert
      expect(targets, <double>[40, 40, 40, 40, 40]);
      expect(const _Interaction().hovered, const Color(0x14000000));
      expect(const _Interaction().hasPointer, isTrue);
    });
  });
}

double? _bodySizeOn(FiberPlatform platform) {
  _show(isDark: false, platform: platform);
  return _Theme.fonts.body1.fontSize;
}

double _targetOn(FiberPlatform platform) {
  _show(isDark: true, platform: platform);
  return const _Interaction().minTarget;
}
