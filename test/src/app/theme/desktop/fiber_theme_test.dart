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
import 'package:fiber_app/src/app/theme/desktop/standard_fonts.dart';
import 'package:fiber_app/src/app/theme/scales/standard_durations.dart';
import 'package:fiber_app/src/app/theme/shown_theme.dart';
import 'package:fiber_app/testing.dart';
import 'package:fiber_app/theme/desktop.dart';
import 'package:flutter/foundation.dart' show TargetPlatform;
import 'package:flutter/widgets.dart' show Builder, DefaultTextStyle;

import '../../../../support/theme_values.dart';

const ThemeColor _brand = ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8));

final class _Colors extends TestColors {
  const _Colors();

  @override
  FiberActionColors get action => const _ActionColors();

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

  @override
  TextStyle get title1 => styleOf(
    const ThemeFont(size: 22, weight: FontWeight.w700, macos: FontOverride(size: 20), windows: FontOverride(size: 24)),
  );
}

base class _StandardInteraction extends FiberInteraction {
  const _StandardInteraction();

  @override
  double get macosTarget => 28;

  @override
  double get target => 32;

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

final class _Theme extends FiberTheme {
  static const _Colors colors = _Colors();
  static const _Fonts fonts = _Fonts();
  static const _Interaction interaction = _Interaction();

  const _Theme() : super(colors: colors, fonts: fonts, durations: const StandardDurations());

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

void main() {
  group('FiberTheme', () {
    test('gives the values the app adds, typed and in the mode shown', () {
      // Arrange
      _show(isDark: true, platform: FiberPlatform.windows);

      // Act
      final sidebar = _Theme.colors.sidebar;

      // Assert
      expect(sidebar, const Color(0xFF111827));
      expect(_Theme.interaction.dragThreshold, 4);
      expect(_Theme.interaction.minTarget, 32);
      expect(_Theme.fonts.title1Strong.fontWeight, FontWeight.w600);
    });

    testWidgets('FiberApp shows the standard desktop theme when it is given none on a computer', (tester) async {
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
      await tester.pumpFiberApp(FiberApp(router: router, title: () => 'Home'));
      await tester.pumpAndSettle();

      // Assert
      expect(style?.fontSize, 13);
      expect(target, 28);
      expect(pressed, const Color(0xFFFA062B).withValues(alpha: 0.16));
    }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));
  });

  group('FiberFonts', () {
    test('follows the scale of macOS from caption 1 to display', () {
      // Arrange
      _show(isDark: false, platform: FiberPlatform.macos);
      const fonts = _Fonts();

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
        fonts.title1Strong,
        fonts.largeTitle,
        fonts.display,
      ];

      // Assert
      expect([for (final style in scale) style.fontSize], <double>[10, 10, 13, 13, 11, 13, 15, 15, 17, 17, 22, 26, 30]);
      expect(
        [for (final style in scale) style.fontWeight?.value],
        <int>[400, 600, 400, 600, 400, 700, 400, 600, 400, 700, 700, 400, 700],
      );
    });

    test('changes a style on one computer only', () {
      // Act
      final sizes = <double?>[
        for (final platform in <FiberPlatform>[FiberPlatform.macos, FiberPlatform.windows, FiberPlatform.linux])
          _titleSizeOn(platform),
      ];

      // Assert
      expect(sizes, <double>[20, 24, 22]);
    });
  });

  group('FiberInteraction', () {
    test('a control is 28 pixels on macOS and 32 elsewhere, and answers the pointer', () {
      // Act
      final targets = <double>[
        for (final platform in <FiberPlatform>[FiberPlatform.macos, FiberPlatform.linux]) _targetOn(platform),
      ];

      // Assert
      expect(targets, <double>[28, 32]);
      expect(const _StandardInteraction().hasPointer, isTrue);
      expect(const _StandardInteraction().scrollbarThickness, 8);
    });

    test('fades the color of the brand over a pressed, hovered or focused control', () {
      // Arrange
      _show(isDark: true, platform: FiberPlatform.linux);

      // Act
      const interaction = _StandardInteraction();

      // Assert
      expect(interaction.pressed, _brand.withOpacity(0.16).dark);
      expect(interaction.hovered, _brand.withOpacity(0.08).dark);
      expect(interaction.focused, _brand.withOpacity(0.12).dark);
    });
  });
}

double? _titleSizeOn(FiberPlatform platform) {
  _show(isDark: false, platform: platform);
  return _Theme.fonts.title1.fontSize;
}

double _targetOn(FiberPlatform platform) {
  _show(isDark: false, platform: platform);
  return const _StandardInteraction().minTarget;
}
