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

import 'package:fiber_app/mobile.dart';
import 'package:fiber_app/src/app/theme/core/shown_theme.dart';
import 'package:fiber_app/src/app/theme/mobile/standard_fonts.dart';
import 'package:fiber_app/src/app/theme/scales/standard_durations.dart';
import 'package:fiber_app/src/app/theme/springs/standard_springs.dart';
import 'package:fiber_app/testing.dart';
import 'package:flutter/foundation.dart' show TargetPlatform, debugDefaultTargetPlatformOverride;
import 'package:flutter/widgets.dart' show Brightness, Builder, DefaultTextStyle, Text;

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

  TextStyle get price =>
      const ThemeFont.all(Font(size: 20, weight: FontWeight.w700, height: null, letterSpacing: 0)).style;

  TextStyle get title1 => const ThemeFont(
    android: Font(size: 28, weight: FontWeight.w700, height: 33 / 28, letterSpacing: 0),
    ios: Font(size: 34, weight: FontWeight.w700, height: 41 / 34, letterSpacing: 0),
  ).style;
}

base class _StandardInteraction extends BaseInteraction {
  const _StandardInteraction();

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

  double get swipeThreshold => 64;
}

final class _Durations extends StandardDurations {
  const _Durations();

  Duration get splash => const Duration(milliseconds: 1200);
}

final class _Theme extends BaseTheme {
  static const _Colors colors = _Colors();
  static const _Fonts fonts = _Fonts();
  static const _Interaction interaction = _Interaction();
  static const _Durations durations = _Durations();
  static const _Springs springs = _Springs();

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
        durations: durations,
        easings: const TestEasings(),
        layout: const TestLayout(),
        transitions: const TestTransitions(),
        springs: springs,
      );
}

final class _Springs extends StandardSprings {
  const _Springs();

  @override
  SpringMotion get slowEffects => const SpringMotion(duration: Duration(seconds: 2));
}

/// Shows [_Theme] in the dark mode when [isDark], on [platform], as `App` would.
void _show({required bool isDark, required DevicePlatform platform}) {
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
  group('BaseTheme', () {
    test('moves with the springs the app names springs, as fiber forge writes them', () {
      // Arrange
      _show(isDark: false, platform: DevicePlatform.ios);

      // Act
      final slowEffects = ShownTheme.current.springs.of(SpringToken.slowEffects);

      // Assert
      expect(slowEffects.duration, const Duration(seconds: 2));
    });

    test('gives the values the app adds, typed and in the mode shown', () {
      // Arrange
      _show(isDark: true, platform: DevicePlatform.ios);

      // Act
      const colors = _Theme.colors;

      // Assert
      expect(colors.isDark, isTrue);
      expect(colors.brightness, Brightness.dark);
      expect(colors.accent, _accent.dark);
      expect(colors.action.primary, _brand.dark);
      expect(colors.action.danger, const Color(0xFFFCA5A5));
      expect(_Theme.interaction.swipeThreshold, 64);
      expect(_Theme.interaction.minTarget, 44);
      expect(_Theme.durations.splash, const Duration(milliseconds: 1200));
      expect(_Theme.fonts.price.fontFamily, 'Inter');
      expect(_Theme.fonts.price.fontSize, 20);
    });

    test('reads the theme in the light mode outside a App', () {
      // Act
      const colors = _Theme.colors;

      // Assert
      expect(colors.isDark, isFalse);
      expect(colors.accent, _accent.light);
    });

    testWidgets('App shows a red brand on a light grey background when the app gives no theme', (tester) async {
      // Arrange
      TextStyle? style;

      // Act
      await tester.pumpApp(
        App(
          router: _router(read: (context) => style = DefaultTextStyle.of(context).style),
          title: () => 'Home',
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(style?.color, const Color(0xFF1C1D27));
      expect(style?.fontFamily, isNull);
    });

    testWidgets('App adapts the values read without a context to the system', (tester) async {
      // Arrange
      double? target;
      double? price;

      // Act
      await tester.pumpApp(
        App(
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
      expect(price, 20);
    }, variant: TargetPlatformVariant.only(TargetPlatform.android));
  });

  group('BaseFonts', () {
    test('writes every style in the family of the theme', () {
      // Arrange
      _show(isDark: false, platform: DevicePlatform.android);

      // Act
      final price = _Theme.fonts.price;

      // Assert
      expect(price.fontFamily, 'Inter');
      expect(price.fontSize, 20);
      expect(price.fontWeight, FontWeight.w700);
    });

    test('leaves the family to the system with FontFamily.system', () {
      // Act
      final body = const ThemeFont.all(Font(size: 18, weight: FontWeight.w400, height: null, letterSpacing: 0)).style;

      // Assert
      expect(body.fontFamily, isNull);
      expect(body.fontSize, 18);
    });

    testWidgets('writes the styles in a font of Google Fonts', (tester) async {
      // Act
      final body = const ThemeFont.all(
        Font(size: 18, weight: FontWeight.w500, height: null, letterSpacing: 0, family: FontFamily.inter),
      ).style;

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

    test('writes a text with no style in the body of iOS, in the family and the main text color', () {
      // Arrange
      _show(isDark: true, platform: DevicePlatform.ios);

      // Act
      final style = const _Theme().textStyle;

      // Assert
      expect(style.fontFamily, 'Inter');
      expect(style.color, const Color(0xFFF1F2F4));
      expect(style.fontSize, 17);
      expect(style.height, 22 / 17);
      expect(style.letterSpacing, -0.43);
      expect(style.fontWeight, FontWeight.w400);
    });

    test('writes a text with no style in the bodyMedium of Material on Android', () {
      // Arrange
      _show(isDark: false, platform: DevicePlatform.android);

      // Act
      final style = const _Theme().textStyle;

      // Assert
      expect(style.fontFamily, 'Inter');
      expect(style.color, const Color(0xFF1C1D27));
      expect(style.fontSize, 14);
      expect(style.height, 20 / 14);
      expect(style.letterSpacing, 0.25);
    });

    test('gives the same style on every system', () {
      // Act
      final sizes = <double?>[
        for (final platform in DevicePlatform.values) _sizeOn(platform: platform, read: () => _Theme.fonts.price),
      ];

      // Assert
      expect(sizes, everyElement(20));
    });

    test('gives the Android font on Android and the iOS font on Apple systems', () {
      // Act
      final sizes = <double?>[
        for (final platform in DevicePlatform.values) _sizeOn(platform: platform, read: () => _Theme.fonts.title1),
      ];

      // Assert
      expect(sizes, <double>[28, 34, 34, 28, 28]);
    });

    test('follows the system the app runs on outside a App', () {
      // Arrange
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);

      // Act
      final title = _Theme.fonts.title1;

      // Assert
      expect(title.fontSize, 34);
      expect(title.height, 41 / 34);
      expect(title.fontFamily, isNull);
    });

    testWidgets('App shows the font of the system it runs on', (tester) async {
      // Arrange
      double? size;

      // Act
      await tester.pumpApp(
        App(
          router: _router(read: (_) => size = _Theme.fonts.title1.fontSize),
          title: () => 'Home',
          theme: const _Theme(),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(size, debugDefaultTargetPlatformOverride == TargetPlatform.iOS ? 34 : 28);
    }, variant: const TargetPlatformVariant(<TargetPlatform>{TargetPlatform.android, TargetPlatform.iOS}));

    testWidgets('App writes the styles again in the family of a new theme', (tester) async {
      // Arrange
      final families = <String?>[];
      final router = _router(read: (_) => families.add(_Theme.fonts.price.fontFamily));
      await tester.pumpApp(App(router: router, title: () => 'Home', theme: const _Theme()));
      await tester.pumpAndSettle();

      // Act
      await tester.pumpWidget(App(router: router, title: () => 'Home', theme: const _LoraTheme()));
      await tester.pumpAndSettle();

      // Assert
      expect(families.first, 'Inter');
      expect(families.last, 'Lora');
    });

    test('a strong font is two weights heavier', () {
      // Arrange
      const font = Font(size: 12, weight: FontWeight.w500, height: null, letterSpacing: 0);

      // Act
      final strong = font.strong;

      // Assert
      expect(strong.weight, FontWeight.w700);
      expect(strong.size, 12);
    });
  });

  group('BaseInteraction', () {
    test('works out a control of 48 pixels on Android and 44 on Apple systems, with no pointer', () {
      // Act
      final targets = <double>[for (final platform in DevicePlatform.values) _targetOn(platform: platform)];

      // Assert
      expect(DevicePlatform.values, <DevicePlatform>[
        DevicePlatform.android,
        DevicePlatform.ios,
        DevicePlatform.macos,
        DevicePlatform.windows,
        DevicePlatform.linux,
      ]);
      expect(targets, <double>[48, 44, 44, 48, 48]);
      expect(const _StandardInteraction().isPointerUsed, isFalse);
      expect(const _StandardInteraction().scrollbarThickness, 4);
    });

    test('gives transparent colors and the scroll bars of a phone to an app that writes no value', () {
      // Arrange
      _show(isDark: false, platform: DevicePlatform.ios);

      // Act
      const interaction = _EmptyInteraction();

      // Assert
      expect(interaction.pressed, const Color(0x00000000));
      expect(interaction.hovered, const Color(0x00000000));
      expect(interaction.focused, const Color(0x00000000));
      expect(interaction.scrollbarThickness, 4);
    });

    test('fades the color of the brand over a pressed control, and keeps a color of its own', () {
      // Arrange
      _show(isDark: true, platform: DevicePlatform.android);

      // Act
      const interaction = _FocusedInteraction();

      // Assert
      expect(interaction.pressed, _brand.withOpacity(0.16).dark);
      expect(interaction.focused, const Color(0x14000000));
    });
  });
}

final class _LoraDisplayFonts extends StandardFonts {
  const _LoraDisplayFonts();

  @override
  ThemeFontFamily get family => const GenAssetFont('Inter');

  TextStyle get display => const ThemeFont.all(
    Font(size: 40, weight: FontWeight.w800, height: null, letterSpacing: 0, family: GenAssetFont('Lora')),
  ).style;
}

final class _LoraFonts extends StandardFonts {
  const _LoraFonts();

  @override
  ThemeFontFamily get family => const GenAssetFont('Lora');
}

final class _LoraTheme extends BaseTheme {
  const _LoraTheme()
    : super(
        colors: const _Colors(),
        fonts: const _LoraFonts(),
        interaction: const _Interaction(),
        spacing: const TestSpacing(),
        radii: const TestRadii(),
        borders: const TestBorders(),
        shadows: const TestShadows(),
        opacities: const TestOpacities(),
        sizes: const TestSizes(),
        durations: const _Durations(),
        easings: const TestEasings(),
        layout: const TestLayout(),
        transitions: const TestTransitions(),
      );
}

final class _EmptyInteraction extends BaseInteraction {
  const _EmptyInteraction();
}

final class _FocusedInteraction extends _StandardInteraction {
  const _FocusedInteraction();

  @override
  Color get focused => const Color(0x14000000);
}

double? _sizeOn({required DevicePlatform platform, required TextStyle Function() read}) {
  ShownTheme.current.adaptedPlatform = platform;
  addTearDown(ShownTheme.current.reset);
  return read().fontSize;
}

double _targetOn({required DevicePlatform platform}) {
  ShownTheme.current.adaptedPlatform = platform;
  addTearDown(ShownTheme.current.reset);
  return const _StandardInteraction().minTarget;
}
