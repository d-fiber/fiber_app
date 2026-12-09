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
import 'package:fiber_app/testing.dart';
import 'package:fiber_app/theme/mobile.dart';
import 'package:flutter/foundation.dart' show FlutterError, TargetPlatform;
import 'package:flutter/widgets.dart' show Builder;

const ThemeColor _brand = ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8));
const ThemeColor _accent = ThemeColor(light: Color(0xFF7C3AED), dark: Color(0xFFA78BFA));

final class _Colors extends ThemeColors {
  const _Colors(super.screen)
    : super(
        action: const ActionColors(primary: _brand),
        background: const BackgroundColors(
          primary: ThemeColor(light: Color(0xFFF8FAFC), dark: Color(0xFF0B1120)),
        ),
        text: const TextColors(
          primary: ThemeColor(light: Color(0xFF0F172A), dark: Color(0xFFF1F5F9)),
        ),
      );

  Color get accent => resolve(_accent);
}

final class _Interaction extends ThemeInteraction {
  const _Interaction(super.screen) : super(iosTarget: 46);

  double get swipeThreshold => 64;
}

final class _Durations extends ThemeDurations {
  const _Durations();

  Duration get splash => const Duration(milliseconds: 1200);
}

typedef _Shown = FiberTheme<_Colors, _Interaction, ThemeSpacing, ThemeRadii, _Durations>;

final class _Theme extends FiberTheme<_Colors, _Interaction, ThemeSpacing, ThemeRadii, _Durations> {
  const _Theme()
    : super(
        colors: _Colors.new,
        fonts: const ThemeFonts(family: GenAssetFont('Inter')),
        interaction: _Interaction.new,
        spacing: const ThemeSpacing(),
        radii: const ThemeRadii(),
        durations: const _Durations(),
      );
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
    test('gives the values the app adds, typed and in the mode of the screen', () {
      // Act
      final shown = const _Theme().resolve(darkness: 1, platform: FiberPlatform.ios);

      // Assert
      expect(shown.isDark, isTrue);
      expect(shown.colors.accent, _accent.dark);
      expect(shown.colors.action.primary, _brand.dark);
      expect(shown.interaction.swipeThreshold, 64);
      expect(shown.interaction.minTarget, 46);
      expect(shown.durations.splash, const Duration(milliseconds: 1200));
      expect(shown.fonts.body1.fontFamily, 'Inter');
    });

    test('reads a theme not shown yet in the light mode', () {
      // Act
      const theme = _Theme();

      // Assert
      expect(theme.isDark, isFalse);
      expect(theme.colors.accent, _accent.light);
      expect(theme.interaction.pressed, _brand.withOpacity(0.16).light);
    });

    test('gives a red brand on a light grey background when the app gives no theme', () {
      // Act
      final shown = FiberTheme.standard.resolve(darkness: 1, platform: FiberPlatform.android);

      // Assert
      expect(shown.colors.action.primary, const Color(0xFFFA062B));
      expect(shown.colors.background.primary, const Color(0xFF0B0B0C));
      expect(shown.colors.text.primary, const Color(0xFFF1F2F4));
      expect(shown.fonts.body1.fontFamily, isNull);
    });

    testWidgets('of gives the theme of FiberApp typed with the classes of the app', (tester) async {
      // Arrange
      _Shown? seen;

      // Act
      await tester.pumpFiberApp(
        FiberApp(
          router: _router(read: (context) => seen = FiberTheme.of(context)),
          title: () => 'Home',
          theme: const _Theme(),
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(seen?.colors.accent, _accent.light);
      expect(seen?.interaction.minTarget, 46);
    }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

    testWidgets('of refuses classes the theme on screen is not made of', (tester) async {
      // Arrange
      _Shown Function()? read;

      // Act
      await tester.pumpFiberApp(
        FiberApp(
          router: _router(read: (context) => read = () => FiberTheme.of(context)),
          title: () => 'Home',
        ),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(
        read,
        throwsA(isA<FlutterError>().having((error) => error.message, 'message', contains('theme: const AppTheme()'))),
      );
    });

    testWidgets('of gives the standard theme in the light mode outside a FiberApp', (tester) async {
      // Arrange
      FiberTheme<ThemeColors, ThemeInteraction, ThemeSpacing, ThemeRadii, ThemeDurations>? seen;

      // Act
      await tester.pumpWidget(
        Builder(
          builder: (context) {
            seen = FiberTheme.of(context);
            return const SizedBox();
          },
        ),
      );

      // Assert
      expect(seen?.colors.action.primary, const Color(0xFFFA062B));
      expect(seen?.isDark, isFalse);
    });
  });

  group('ThemeFonts', () {
    test('writes every style in the family of the theme', () {
      // Arrange
      const fonts = ThemeFonts(family: GenAssetFont('Inter'));

      // Act
      final body = fonts.resolve(FiberPlatform.android).body1;

      // Assert
      expect(body.fontFamily, 'Inter');
      expect(body.fontSize, 17);
      expect(body.fontWeight, FontWeight.w400);
    });

    test('leaves the family to the system with FontFamily.system', () {
      // Arrange
      const fonts = ThemeFonts(family: FontFamily.system);

      // Act
      final title = fonts.resolve(FiberPlatform.android).title1;

      // Assert
      expect(title.fontFamily, isNull);
      expect(title.fontSize, 28);
    });

    testWidgets('writes the styles in a font of Google Fonts', (tester) async {
      // Arrange
      const fonts = ThemeFonts(family: FontFamily.inter);

      // Act
      final body = fonts.resolve(FiberPlatform.ios).body1;

      // Assert
      expect(body.fontFamily, 'Inter_regular');
      expect(body.fontFamilyFallback, <String>['Inter']);
    });

    test('keeps the family of a style that names its own', () {
      // Arrange
      const fonts = ThemeFonts(
        family: GenAssetFont('Inter'),
        display: ThemeFont(size: 40, weight: FontWeight.w800, family: GenAssetFont('Lora')),
      );

      // Act
      final display = fonts.resolve(FiberPlatform.ios).display;

      // Assert
      expect(display.fontFamily, 'Lora');
      expect(display.fontSize, 40);
    });

    test('follows the scale of iOS from caption 2 to display', () {
      // Arrange
      final fonts = const ThemeFonts(family: FontFamily.system).resolve(FiberPlatform.ios);

      // Act
      final scale = <TextStyle>[
        fonts.caption2,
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
      expect([for (final style in scale) style.fontSize], <double>[12, 13, 13, 15, 15, 17, 17, 20, 22, 28, 34, 60]);
      expect(
        [for (final style in scale) style.fontWeight?.value],
        <int>[400, 400, 600, 400, 600, 400, 600, 600, 600, 700, 700, 700],
      );
      expect(fonts.largeTitle.height, 41 / 34);
    });

    test('changes a style on Android only, and keeps the rest of it', () {
      // Arrange
      const fonts = ThemeFonts(
        family: FontFamily.system,
        body1: ThemeFont(size: 17, height: 22 / 17, android: FontOverride(size: 16)),
      );

      // Act
      final sizes = [for (final platform in FiberPlatform.values) fonts.resolve(platform).body1.fontSize];

      // Assert
      expect(sizes, <double>[16, 17, 17, 16, 16]);
      expect(fonts.resolve(FiberPlatform.android).body1.height, 22 / 17);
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

  group('ThemeInteraction', () {
    test('a control is 48 pixels on Android and 44 on iOS, with no pointer', () {
      // Arrange
      const android = ThemeScreen(darkness: 0, platform: FiberPlatform.android, brand: _brand);
      const ios = ThemeScreen(darkness: 0, platform: FiberPlatform.ios, brand: _brand);

      // Act
      final targets = <double>[const ThemeInteraction(android).minTarget, const ThemeInteraction(ios).minTarget];

      // Assert
      expect(targets, <double>[48, 44]);
      expect(const ThemeInteraction(android).hasPointer, isFalse);
      expect(const ThemeInteraction(android).scrollbarThickness, 4);
    });

    test('fades the color of the brand over a pressed or focused control, unless given', () {
      // Arrange
      const screen = ThemeScreen(darkness: 1, platform: FiberPlatform.android, brand: _brand);

      // Act
      const interaction = ThemeInteraction(screen, focused: ThemeColor.both(Color(0x14000000)));

      // Assert
      expect(interaction.pressed, _brand.withOpacity(0.16).dark);
      expect(interaction.focused, const Color(0x14000000));
    });
  });
}
