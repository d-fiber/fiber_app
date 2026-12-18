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
import 'package:fiber_app/src/app/theme/desktop/standard_fonts.dart';
import 'package:fiber_app/src/app/theme/scales/standard_durations.dart';
import 'package:fiber_app/testing.dart';
import 'package:fiber_app/theme/desktop.dart';
import 'package:flutter/foundation.dart' show TargetPlatform;
import 'package:flutter/widgets.dart' show Builder, DefaultTextStyle, Text;

import '../../../../support/theme_values.dart';

const ThemeColor _brand = ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8));

final class _Colors extends TestColors {
  const _Colors();

  @override
  BaseActionColors get action => const _ActionColors();

  Color get sidebar => const ThemeColor(light: Color(0xFFF1F5F9), dark: Color(0xFF111827)).color;
}

final class _ActionColors extends TestActionColors {
  const _ActionColors();

  @override
  Color get primary => _brand.color;
}

final class _Fonts extends StandardFonts {
  const _Fonts();

  @override
  ThemeFontFamily get family => FontFamily.system;

  TextStyle get title1Strong =>
      const ThemeFont.all(Font(size: 22, weight: FontWeight.w700, height: null, letterSpacing: 0)).style;

  TextStyle get body2 => const ThemeFont(
    macos: Font(size: 13, weight: FontWeight.w400, height: null, letterSpacing: 0),
    windows: Font(size: 14, weight: FontWeight.w400, height: null, letterSpacing: 0),
    linux: Font(size: 15, weight: FontWeight.w400, height: null, letterSpacing: 0),
  ).style;
}

base class _StandardInteraction extends BaseInteraction {
  const _StandardInteraction();

  @override
  double get scrollbarThickness => 8;

  @override
  Color get pressed => brandAt(0.16);

  @override
  Color get hovered => brandAt(0.08);

  @override
  Color get focused => brandAt(0.12);
}

final class _Interaction extends _StandardInteraction {
  const _Interaction();

  double get dragThreshold => 4;
}

final class _Theme extends BaseTheme {
  static const _Colors colors = _Colors();
  static const _Fonts fonts = _Fonts();
  static const _Interaction interaction = _Interaction();

  const _Theme()
    : super(
        colors: colors,
        fonts: fonts,
        interaction: interaction,
        spacing: const TestSpacing(),
        radii: const TestRadii(),
        borders: const TestBorders(),
        shadows: const TestShadows(),
        opacities: const TestOpacities(),
        sizes: const TestSizes(),
        durations: const StandardDurations(),
        easings: const TestEasings(),
        layout: const TestLayout(),
        transitions: const TestTransitions(),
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
      _show(isDark: true, platform: DevicePlatform.windows);

      // Act
      final sidebar = _Theme.colors.sidebar;

      // Assert
      expect(sidebar, const Color(0xFF111827));
      expect(_Theme.interaction.dragThreshold, 4);
      expect(_Theme.interaction.minTarget, 32);
      expect(_Theme.fonts.title1Strong.fontWeight, FontWeight.w700);
    });

    testWidgets('AppRoot shows the standard desktop theme when it is given none on a computer', (tester) async {
      // Arrange
      TextStyle? style;
      double? target;
      Color? pressed;
      final router = AppRouter(
        initialLocation: '/home',
        routes: [
          ViewRoute(
            path: '/home',
            view: Text,
            build: (_) => Builder(
              builder: (context) {
                style = DefaultTextStyle.of(context).style;
                target = const _StandardInteraction().minTarget;
                pressed = const _StandardInteraction().pressed;
                return const Text('home');
              },
            ),
          ),
        ],
      );
      addTearDown(router.dispose);

      // Act
      await tester.pumpAppRoot(AppRoot(router: router, title: () => 'Home'));
      await tester.pumpAndSettle();

      // Assert
      expect(style?.fontSize, 13);
      expect(target, 28);
      expect(pressed, const Color(0xFFFA062B).withValues(alpha: 0.16));
    }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));
  });

  group('BaseFonts', () {
    test('writes a text with no style in the body of each computer, in the family and the main text color', () {
      // Act
      final styles = <TextStyle>[
        for (final platform in <DevicePlatform>[DevicePlatform.macos, DevicePlatform.windows, DevicePlatform.linux])
          _defaultStyleOn(platform),
      ];

      // Assert
      expect(<double?>[for (final style in styles) style.fontSize], <double>[13, 14, 44 / 3]);
      expect(<double?>[for (final style in styles) style.height], <double?>[16 / 13, 20 / 14, null]);
      expect(<double?>[for (final style in styles) style.letterSpacing], <double>[0, 0, 0]);
      expect(styles.map((style) => style.fontFamily), everyElement(isNull));
      expect(styles.map((style) => style.color), everyElement(const Color(0xFF1C1D27)));
    });

    test('writes a text with no style in the family of the theme', () {
      // Arrange
      _show(isDark: true, platform: DevicePlatform.macos);
      ShownTheme.current.theme = const _InterTheme();

      // Act
      final style = const _InterTheme().textStyle;

      // Assert
      expect(style.fontFamily, 'Inter');
      expect(style.color, const Color(0xFFF1F2F4));
    });

    test('gives the same style on every computer', () {
      // Act
      final sizes = <double?>[
        for (final platform in <DevicePlatform>[DevicePlatform.macos, DevicePlatform.windows, DevicePlatform.linux])
          _titleSizeOn(platform),
      ];

      // Assert
      expect(sizes, <double>[22, 22, 22]);
    });

    test('gives the font of each computer, and the one of the closest computer elsewhere', () {
      // Act
      final sizes = <double?>[for (final platform in DevicePlatform.values) _bodySizeOn(platform)];

      // Assert
      expect(sizes, <double>[14, 13, 13, 14, 15]);
    });
  });

  group('BaseInteraction', () {
    test('works out a control of 28 pixels on Apple systems and 32 elsewhere, and answers the pointer', () {
      // Act
      final targets = <double>[for (final platform in DevicePlatform.values) _targetOn(platform)];

      // Assert
      expect(targets, <double>[32, 28, 28, 32, 32]);
      expect(const _StandardInteraction().isPointerUsed, isTrue);
      expect(const _StandardInteraction().scrollbarThickness, 8);
    });

    test('gives transparent colors and the scroll bars of each computer to an app that writes no value', () {
      // Arrange
      _show(isDark: false, platform: DevicePlatform.windows);
      const interaction = _EmptyInteraction();

      // Act
      final thicknesses = <double>[
        for (final platform in <DevicePlatform>[DevicePlatform.macos, DevicePlatform.windows, DevicePlatform.linux])
          _scrollbarOn(platform),
      ];

      // Assert
      expect(thicknesses, <double>[7, 8, 8]);
      expect(interaction.pressed, const Color(0x00000000));
      expect(interaction.hovered, const Color(0x00000000));
      expect(interaction.focused, const Color(0x00000000));
    });

    test('fades the color of the brand over a pressed, hovered or focused control', () {
      // Arrange
      _show(isDark: true, platform: DevicePlatform.linux);

      // Act
      const interaction = _StandardInteraction();

      // Assert
      expect(interaction.pressed, _brand.withOpacity(0.16).dark);
      expect(interaction.hovered, _brand.withOpacity(0.08).dark);
      expect(interaction.focused, _brand.withOpacity(0.12).dark);
    });
  });
}

final class _EmptyInteraction extends BaseInteraction {
  const _EmptyInteraction();
}

final class _InterFonts extends StandardFonts {
  const _InterFonts();

  @override
  ThemeFontFamily get family => const GenAssetFont('Inter');
}

final class _InterTheme extends BaseTheme {
  const _InterTheme()
    : super(
        colors: const _Colors(),
        fonts: const _InterFonts(),
        interaction: const _EmptyInteraction(),
        spacing: const TestSpacing(),
        radii: const TestRadii(),
        borders: const TestBorders(),
        shadows: const TestShadows(),
        opacities: const TestOpacities(),
        sizes: const TestSizes(),
        durations: const StandardDurations(),
        easings: const TestEasings(),
        layout: const TestLayout(),
        transitions: const TestTransitions(),
      );
}

TextStyle _defaultStyleOn(DevicePlatform platform) {
  _show(isDark: false, platform: platform);
  return const _Theme().textStyle;
}

double _scrollbarOn(DevicePlatform platform) {
  _show(isDark: false, platform: platform);
  return const _EmptyInteraction().scrollbarThickness;
}

double? _titleSizeOn(DevicePlatform platform) {
  _show(isDark: false, platform: platform);
  return _Theme.fonts.title1Strong.fontSize;
}

double? _bodySizeOn(DevicePlatform platform) {
  _show(isDark: false, platform: platform);
  return _Theme.fonts.body2.fontSize;
}

double _targetOn(DevicePlatform platform) {
  _show(isDark: false, platform: platform);
  return const _StandardInteraction().minTarget;
}
