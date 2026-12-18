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
import 'package:fiber_app/src/app/theme/core/shown_theme.dart';
import 'package:fiber_app/src/app/theme/scales/standard_durations.dart';
import 'package:fiber_app/src/app/theme/web/standard_fonts.dart';
import 'package:fiber_app/theme/web.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/theme_values.dart';

const ThemeColor _brand = ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8));

final class _Colors extends TestColors {
  const _Colors();

  @override
  BaseActionColors get action => const _ActionColors();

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

  TextStyle get lead =>
      const ThemeFont.all(Font(size: 18, weight: FontWeight.w400, height: null, letterSpacing: 0)).style;
}

final class _Spacing extends TestSpacing {
  const _Spacing();

  double get column => 320;
}

final class _Layout extends TestLayout {
  const _Layout();

  @override
  EdgeInsets get page => const EdgeInsets.symmetric(horizontal: 24);
}

final class _Interaction extends BaseInteraction {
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

final class _Theme extends BaseTheme {
  static const _Colors colors = _Colors();
  static const _Fonts fonts = _Fonts();
  static const _Spacing spacing = _Spacing();
  static const _Interaction interaction = _Interaction();
  static const _Layout layout = _Layout();

  const _Theme()
    : super(
        colors: colors,
        fonts: fonts,
        interaction: interaction,
        spacing: spacing,
        radii: const TestRadii(),
        borders: const TestBorders(),
        shadows: const TestShadows(),
        opacities: const TestOpacities(),
        sizes: const TestSizes(),
        durations: const StandardDurations(),
        easings: const TestEasings(),
        layout: layout,
        transitions: const TestTransitions(
          themeChange: ThemeChangeAnimation.fade(duration: Duration(milliseconds: 300)),
        ),
      );
}

/// Shows [_Theme] in the dark mode when [isDark], on [platform], as `AppRoot` would.
void _show({required bool isDark, required DevicePlatform platform}) {
  ShownTheme.current
    ..isDark = isDark
    ..adaptedPlatform = platform
    ..theme = const _Theme();
  addTearDown(ShownTheme.current.reset);
}

void main() {
  group('BaseTheme', () {
    test('gives the values the app adds, typed and in the mode shown', () {
      // Arrange
      _show(isDark: true, platform: DevicePlatform.macos);

      // Act
      final banner = _Theme.colors.banner;

      // Assert
      expect(banner, const Color(0xFF78350F));
      expect(_Theme.spacing.column, 320);
      expect(_Theme.layout.page, const EdgeInsets.symmetric(horizontal: 24));
      expect(_Theme.fonts.lead.fontFamily, 'Inter');
    });
  });

  group('BaseFonts', () {
    test('writes a text with no style in the medium size of a browser, in the family and the main text color', () {
      // Act
      final styles = <TextStyle>[for (final platform in DevicePlatform.values) _defaultStyleOn(platform)];

      // Assert
      expect(styles.map((style) => style.fontSize), everyElement(16));
      expect(styles.map((style) => style.height), everyElement(24 / 16));
      expect(styles.map((style) => style.fontFamily), everyElement('Inter'));
      expect(styles.map((style) => style.color), everyElement(const Color(0xFF1C1D27)));
    });

    test('gives one style in every browser', () {
      // Act
      final sizes = <double?>[for (final platform in DevicePlatform.values) _leadSizeOn(platform)];

      // Assert
      expect(sizes, <double>[18, 18, 18, 18, 18]);
    });

    test('writes a style in the family of the theme shown, unless it names its own', () {
      // Arrange
      _show(isDark: false, platform: DevicePlatform.windows);

      // Act
      final body = const ThemeFont.all(Font(size: 14, weight: FontWeight.w400, height: null, letterSpacing: 0)).style;
      final title = const ThemeFont.all(
        Font(size: 32, weight: FontWeight.w400, height: null, letterSpacing: 0, family: GenAssetFont('Lora')),
      ).style;

      // Assert
      expect(body.fontFamily, 'Inter');
      expect(body.fontSize, 14);
      expect(title.fontFamily, 'Lora');
    });

    test('writes a style in the font of the system outside a AppRoot', () {
      // Act
      final body = const ThemeFont.all(Font(size: 14, weight: FontWeight.w400, height: null, letterSpacing: 0)).style;

      // Assert
      expect(body.fontFamily, isNull);
    });

    test('a strong font stops at the heaviest weight', () {
      // Arrange
      const font = Font(size: 12, weight: FontWeight.w800, height: null, letterSpacing: 0);

      // Act
      final strong = font.strong;

      // Assert
      expect(strong.weight, FontWeight.w900);
    });
  });

  group('BaseInteraction', () {
    test('works out a control of 40 pixels in every browser, and keeps a color the app overrides', () {
      // Act
      final targets = <double>[for (final platform in DevicePlatform.values) _targetOn(platform)];

      // Assert
      expect(targets, <double>[40, 40, 40, 40, 40]);
      expect(const _Interaction().hovered, const Color(0x14000000));
      expect(const _Interaction().isPointerUsed, isTrue);
    });

    test(
      'gives transparent colors and the scroll bars of the system under the browser to an app that writes no value',
      () {
        // Arrange
        _show(isDark: false, platform: DevicePlatform.android);
        const interaction = _EmptyInteraction();

        // Act
        final thicknesses = <double>[for (final platform in DevicePlatform.values) _scrollbarOn(platform)];

        // Assert
        expect(thicknesses, <double>[4, 4, 7, 8, 8]);
        expect(interaction.pressed, const Color(0x00000000));
        expect(interaction.hovered, const Color(0x00000000));
        expect(interaction.focused, const Color(0x00000000));
      },
    );
  });
}

final class _EmptyInteraction extends BaseInteraction {
  const _EmptyInteraction();
}

TextStyle _defaultStyleOn(DevicePlatform platform) {
  _show(isDark: false, platform: platform);
  return const _Theme().textStyle;
}

double? _leadSizeOn(DevicePlatform platform) {
  _show(isDark: false, platform: platform);
  return _Theme.fonts.lead.fontSize;
}

double _scrollbarOn(DevicePlatform platform) {
  _show(isDark: false, platform: platform);
  return const _EmptyInteraction().scrollbarThickness;
}

double _targetOn(DevicePlatform platform) {
  _show(isDark: true, platform: platform);
  return const _Interaction().minTarget;
}
