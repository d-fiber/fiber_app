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
import 'package:fiber_app/src/app/theme/mobile/standard_fonts.dart';
import 'package:fiber_app/src/app/theme/scales/standard_durations.dart';
import 'package:fiber_app/src/app/theme/shown_theme.dart';
import 'package:fiber_app/testing.dart';
import 'package:fiber_app/theme/mobile.dart';
import 'package:flutter/foundation.dart' show TargetPlatform;
import 'package:flutter/widgets.dart' show Brightness, Builder, DefaultTextStyle;

import '../../../../support/theme_values.dart';

const ThemeColor _brand = ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8));
const ThemeColor _accent = ThemeColor(light: Color(0xFF7C3AED), dark: Color(0xFFA78BFA));

final class _Colors extends TestColors {
  const _Colors();

  @override
  _ActionColors get action => const _ActionColors();

  Color get accent => _accent.color;
}

final class _ActionColors extends TestActionColors {
  const _ActionColors();

  @override
  Color get primary => _brand.color;

  Color get danger => const ThemeColor(light: Color(0xFFB91C1C), dark: Color(0xFFFCA5A5)).color;
}

final class _Fonts extends StandardFonts {
  const _Fonts();

  @override
  ThemeFontFamily get family => const GenAssetFont('Inter');

  TextStyle get price => styleOf(const ThemeFont(size: 20, weight: FontWeight.w700, android: FontOverride(size: 19)));
}

base class _StandardInteraction extends FiberInteraction {
  const _StandardInteraction();

  @override
  double get androidTarget => 48;

  @override
  double get iosTarget => 44;

  @override
  double get scrollbarThickness => 4;

  @override
  Color get pressed => brandAt(0.16);

  @override
  Color get hovered => brandAt(0.08);

  @override
  Color get focused => brandAt(0.12);
}

final class _Interaction extends _StandardInteraction {
  const _Interaction();

  @override
  double get iosTarget => 46;

  double get swipeThreshold => 64;
}

final class _Durations extends StandardDurations {
  const _Durations();

  Duration get splash => const Duration(milliseconds: 1200);
}

final class _Theme extends FiberTheme {
  static const _Colors colors = _Colors();
  static const _Fonts fonts = _Fonts();
  static const _Interaction interaction = _Interaction();
  static const _Durations durations = _Durations();

  const _Theme() : super(colors: colors, fonts: fonts, durations: durations);

  @override
  ThemeChangeAnimation get themeChangeAnimation => ThemeChangeAnimation.circle;
}

/// Shows [_Theme] in the dark mode when [isDark], on [platform], as `FiberApp` would.
void _show({required bool isDark, required FiberPlatform platform}) {
  ShownTheme.current
    ..isDark = isDark
    ..adaptedPlatform = platform
    ..theme = const _Theme();
  addTearDown(ShownTheme.current.reset);
}

AppRouter _router({required void Function(BuildContext context) read}) {
  final router = AppRouter(
    initialLocation: '/home',
    routes: [
      ViewRoute(
        path: '/home',
        view: Text,
        build: (_) => Builder(
          builder: (context) {
            read(context);
            return const Text('home');
          },
        ),
      ),
    ],
  );
  addTearDown(router.dispose);
  return router;
}

void main() {
  group('FiberTheme', () {
    test('gives the values the app adds, typed and in the mode shown', () {
      // Arrange
      _show(isDark: true, platform: FiberPlatform.ios);

      // Act
      const colors = _Theme.colors;

      // Assert
      expect(colors.isDark, isTrue);
      expect(colors.brightness, Brightness.dark);
      expect(colors.accent, _accent.dark);
      expect(colors.action.primary, _brand.dark);
      expect(colors.action.danger, const Color(0xFFFCA5A5));
      expect(_Theme.interaction.swipeThreshold, 64);
      expect(_Theme.interaction.minTarget, 46);
      expect(_Theme.durations.splash, const Duration(milliseconds: 1200));
      expect(_Theme.fonts.body1.fontFamily, 'Inter');
      expect(_Theme.fonts.price.fontSize, 20);
    });

    test('reads the theme in the light mode outside a FiberApp', () {
      // Act
      const colors = _Theme.colors;

      // Assert
      expect(colors.isDark, isFalse);
      expect(colors.accent, _accent.light);
    });

    testWidgets('FiberApp shows a red brand on a light grey background when the app gives no theme', (tester) async {
      // Arrange
      TextStyle? style;

      // Act
      await tester.pumpFiberApp(
        FiberApp(
          router: _router(read: (context) => style = DefaultTextStyle.of(context).style),
          title: () => 'Home',
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(style?.color, const Color(0xFF1C1D27));
      expect(style?.fontFamily, isNull);
    });

    testWidgets('FiberApp adapts the values read without a context to the system', (tester) async {
      // Arrange
      double? target;
      double? price;

      // Act
      await tester.pumpFiberApp(
        FiberApp(
          router: _router(
            read: (_) {
              target = _Theme.interaction.minTarget;
              price = _Theme.fonts.price.fontSize;
            },
          ),
          title: () => 'Home',
          theme: const _Theme(),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(target, 48);
      expect(price, 19);
    }, variant: TargetPlatformVariant.only(TargetPlatform.android));
  });

  group('FiberFonts', () {
    test('writes every style in the family of the theme', () {
      // Arrange
      _show(isDark: false, platform: FiberPlatform.android);

      // Act
      final body = _Theme.fonts.body1;

      // Assert
      expect(body.fontFamily, 'Inter');
      expect(body.fontSize, 18);
      expect(body.fontWeight, FontWeight.w500);
    });

    test('leaves the family to the system with FontFamily.system', () {
      // Act
      final title = const StandardFonts().title1;

      // Assert
      expect(title.fontFamily, isNull);
      expect(title.fontSize, 28);
    });

    testWidgets('writes the styles in a font of Google Fonts', (tester) async {
      // Act
      final body = const _InterFonts().body1;

      // Assert
      expect(body.fontFamily, 'Inter_500');
      expect(body.fontFamilyFallback, <String>['Inter']);
    });

    test('keeps the family of a style that names its own', () {
      // Act
      final display = const _LoraDisplayFonts().display;

      // Assert
      expect(display.fontFamily, 'Lora');
      expect(display.fontSize, 40);
    });

    test('fiber create writes the scale from caption 2 to display', () {
      // Arrange
      _show(isDark: false, platform: FiberPlatform.ios);
      const fonts = StandardFonts();

      // Act
      final scale = <TextStyle>[
        fonts.caption2,
        fonts.caption2Strong,
        fonts.caption1,
        fonts.caption1Strong,
        fonts.body2,
        fonts.body2Strong,
        fonts.body1,
        fonts.body1Strong,
        fonts.title3,
        fonts.title2,
        fonts.title1,
        fonts.largeTitle,
        fonts.display,
      ];

      // Assert
      expect([for (final style in scale) style.fontSize], <double>[11, 11, 13, 13, 16, 16, 18, 18, 21, 24, 28, 34, 48]);
      expect(
        [for (final style in scale) style.fontWeight?.value],
        <int>[500, 600, 500, 600, 500, 700, 500, 700, 700, 700, 700, 700, 800],
      );
      expect(fonts.largeTitle.height, 40 / 34);
      expect(fonts.title1.letterSpacing, -1.75);
    });

    test('changes a style on Android only, and keeps the rest of it', () {
      // Act
      final sizes = <double?>[
        for (final platform in FiberPlatform.values) _sizeOn(platform: platform, read: () => _Theme.fonts.price),
      ];

      // Assert
      expect(sizes, <double>[19, 20, 20, 19, 19]);
    });

    test('a strong font is two weights heavier on both systems', () {
      // Arrange
      const font = ThemeFont(
        size: 12,
        weight: FontWeight.w800,
        ios: FontOverride(weight: FontWeight.w500),
      );

      // Act
      final strong = font.strong;

      // Assert
      expect(strong.weight, FontWeight.w900);
      expect(strong.ios?.weight, FontWeight.w700);
      expect(strong.size, 12);
    });
  });

  group('FiberInteraction', () {
    test('a control is 48 pixels on Android and 44 on iOS, with no pointer', () {
      // Act
      final targets = <double>[
        for (final platform in <FiberPlatform>[FiberPlatform.android, FiberPlatform.ios]) _targetOn(platform: platform),
      ];

      // Assert
      expect(targets, <double>[48, 44]);
      expect(const _StandardInteraction().hasPointer, isFalse);
      expect(const _StandardInteraction().scrollbarThickness, 4);
    });

    test('fades the color of the brand over a pressed control, and keeps a color of its own', () {
      // Arrange
      _show(isDark: true, platform: FiberPlatform.android);

      // Act
      const interaction = _FocusedInteraction();

      // Assert
      expect(interaction.pressed, _brand.withOpacity(0.16).dark);
      expect(interaction.focused, const Color(0x14000000));
    });
  });
}

final class _InterFonts extends StandardFonts {
  const _InterFonts();

  @override
  ThemeFontFamily get family => FontFamily.inter;
}

final class _LoraDisplayFonts extends StandardFonts {
  const _LoraDisplayFonts();

  @override
  ThemeFontFamily get family => const GenAssetFont('Inter');

  @override
  TextStyle get display => styleOf(const ThemeFont(size: 40, weight: FontWeight.w800, family: GenAssetFont('Lora')));
}

final class _FocusedInteraction extends _StandardInteraction {
  const _FocusedInteraction();

  @override
  Color get focused => const Color(0x14000000);
}

double? _sizeOn({required FiberPlatform platform, required TextStyle Function() read}) {
  ShownTheme.current.adaptedPlatform = platform;
  addTearDown(ShownTheme.current.reset);
  return read().fontSize;
}

double _targetOn({required FiberPlatform platform}) {
  ShownTheme.current.adaptedPlatform = platform;
  addTearDown(ShownTheme.current.reset);
  return const _StandardInteraction().minTarget;
}
