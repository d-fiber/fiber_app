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
import 'package:fiber_app/theme/desktop.dart';
import 'package:flutter/foundation.dart' show TargetPlatform;
import 'package:flutter/widgets.dart' show Builder;

const ThemeColor _brand = ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8));

final class _Colors extends ThemeColors {
  const _Colors(super.screen)
    : super(
        action: const ActionColors(primary: _brand),
        background: const BackgroundColors(primary: ThemeColor.both(Color(0xFFFFFFFF))),
        text: const TextColors(primary: ThemeColor.both(Color(0xFF000000))),
      );

  Color get sidebar => resolve(const ThemeColor(light: Color(0xFFF1F5F9), dark: Color(0xFF111827)));
}

final class _Interaction extends ThemeInteraction {
  const _Interaction(super.screen);

  double get dragThreshold => 4;
}

final class _Theme extends FiberTheme<_Colors, _Interaction, ThemeSpacing, ThemeRadii, ThemeDurations> {
  const _Theme()
    : super(
        colors: _Colors.new,
        fonts: const ThemeFonts(family: FontFamily.system),
        interaction: _Interaction.new,
        spacing: const ThemeSpacing(),
        radii: const ThemeRadii(),
        durations: const ThemeDurations(),
      );
}

void main() {
  group('FiberTheme', () {
    test('gives the values the app adds, typed and in the mode of the screen', () {
      // Act
      final shown = const _Theme().resolve(darkness: 1, platform: FiberPlatform.windows);

      // Assert
      expect(shown.colors.sidebar, const Color(0xFF111827));
      expect(shown.interaction.dragThreshold, 4);
      expect(shown.interaction.minTarget, 32);
      expect(shown.fonts.title1Strong.fontWeight, FontWeight.w700);
    });

    testWidgets('FiberApp shows the standard desktop theme when it is given none on a computer', (tester) async {
      // Arrange
      FiberTheme<ThemeColors, ThemeInteraction, ThemeSpacing, ThemeRadii, ThemeDurations>? seen;
      final router = AppRouter(
        initialLocation: '/home',
        routes: [
          ViewRoute(
            path: '/home',
            view: Text,
            build: (_) => Builder(
              builder: (context) {
                seen = FiberTheme.of(context);
                return const Text('home');
              },
            ),
          ),
        ],
      );
      addTearDown(router.dispose);

      // Act
      await tester.pumpFiberApp(FiberApp(router: router, title: () => 'Home'));
      await tester.pumpAndSettle();

      // Assert
      expect(seen?.fonts.body1.fontSize, 13);
      expect(seen?.interaction.minTarget, 28);
      expect(seen?.colors.action.primary, const Color(0xFFFA062B));
    }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));
  });

  group('ThemeFonts', () {
    test('follows the scale of macOS from caption 1 to display', () {
      // Arrange
      final fonts = const ThemeFonts(family: FontFamily.system).resolve(FiberPlatform.windows);

      // Act
      final scale = <TextStyle>[
        fonts.caption1,
        fonts.caption1Strong,
        fonts.body1,
        fonts.body1Strong,
        fonts.subtitle2,
        fonts.subtitle1,
        fonts.title3,
        fonts.title3Strong,
        fonts.title2,
        fonts.title2Strong,
        fonts.title1,
        fonts.title1Strong,
        fonts.largeTitle,
        fonts.display,
      ];

      // Assert
      expect(
        [for (final style in scale) style.fontSize],
        <double>[10, 10, 13, 13, 11, 13, 15, 15, 17, 17, 22, 22, 26, 30],
      );
      expect(
        [for (final style in scale) style.fontWeight?.value],
        <int>[400, 600, 400, 600, 400, 700, 400, 600, 400, 700, 400, 700, 400, 700],
      );
    });

    test('changes a style on one computer only', () {
      // Arrange
      const fonts = ThemeFonts(
        family: FontFamily.system,
        title1: ThemeFont(
          size: 22,
          weight: FontWeight.w700,
          macos: FontOverride(size: 20),
          windows: FontOverride(size: 24),
        ),
      );

      // Act
      final sizes = <double?>[
        for (final platform in <FiberPlatform>[FiberPlatform.macos, FiberPlatform.windows, FiberPlatform.linux])
          fonts.resolve(platform).title1.fontSize,
      ];

      // Assert
      expect(sizes, <double>[20, 24, 22]);
    });
  });

  group('ThemeInteraction', () {
    test('a control is 28 pixels on macOS and 32 elsewhere, and answers the pointer', () {
      // Arrange
      const macos = ThemeScreen(darkness: 0, platform: FiberPlatform.macos, brand: _brand);
      const linux = ThemeScreen(darkness: 0, platform: FiberPlatform.linux, brand: _brand);

      // Act
      final targets = <double>[const ThemeInteraction(macos).minTarget, const ThemeInteraction(linux).minTarget];

      // Assert
      expect(targets, <double>[28, 32]);
      expect(const ThemeInteraction(linux).hasPointer, isTrue);
      expect(const ThemeInteraction(linux).scrollbarThickness, 8);
    });

    test('fades the color of the brand over a pressed, hovered or focused control', () {
      // Arrange
      const screen = ThemeScreen(darkness: 1, platform: FiberPlatform.linux, brand: _brand);

      // Act
      const interaction = ThemeInteraction(screen);

      // Assert
      expect(interaction.pressed, _brand.withOpacity(0.16).dark);
      expect(interaction.hovered, _brand.withOpacity(0.08).dark);
      expect(interaction.focused, _brand.withOpacity(0.12).dark);
    });
  });
}
