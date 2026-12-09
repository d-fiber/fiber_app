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
import 'package:fiber_app/src/app/theme/shown_theme.dart';
import 'package:fiber_app/theme/mobile.dart';
import 'package:flutter_test/flutter_test.dart';

const ThemeColor _brand = ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8));
const ThemeColor _page = ThemeColor(light: Color(0xFFF8FAFC), dark: Color(0xFF0B1120));
const ThemeColor _ink = ThemeColor(light: Color(0xFF0F172A), dark: Color(0xFFF1F5F9));
const ThemeColor _accent = ThemeColor(light: Color(0xFF7C3AED), dark: Color(0xFFA78BFA));

final class _Colors extends ThemeColors {
  const _Colors();

  @override
  ActionColors get action => const _ActionColors();

  @override
  BackgroundColors get background => const _BackgroundColors();

  @override
  _TextColors get text => const _TextColors();

  Color get accent => _accent.color;
}

final class _ActionColors extends ActionColors {
  const _ActionColors();

  @override
  Color get primary => _brand.color;
}

final class _BackgroundColors extends BackgroundColors {
  const _BackgroundColors();

  @override
  Color get primary => _page.color;
}

final class _TextColors extends TextColors {
  const _TextColors();

  @override
  Color get primary => _ink.color;

  Color get muted => const Color(0xFF94A3B8);
}

final class _ChangedColors extends _Colors {
  const _ChangedColors();

  @override
  _ChangedTextColors get text => const _ChangedTextColors();

  @override
  NavigationColors get navigation => const _ChangedNavigationColors();
}

final class _ChangedTextColors extends _TextColors {
  const _ChangedTextColors();

  @override
  Color get secondary => const Color(0xFF64748B);
}

final class _ChangedNavigationColors extends NavigationColors {
  const _ChangedNavigationColors();

  @override
  Color get topBar => const Color(0xFF123456);
}

void _showDarkness(double darkness) {
  ShownTheme.current.darkness = darkness;
  addTearDown(ShownTheme.current.reset);
}

/// Each default color of [colors] as `light/dark`, in the order the
/// families list them.
List<String> _pairs(ThemeColors colors) {
  List<Color> all() => <Color>[
    colors.action.onPrimary,
    colors.action.link,
    colors.background.secondary,
    colors.text.secondary,
    colors.text.tertiary,
    colors.text.placeholder,
    colors.feedback.error,
    colors.feedback.success,
    colors.feedback.warning,
    colors.feedback.info,
    colors.outline.border,
    colors.outline.separator,
    colors.shadow.primary,
    colors.shadow.secondary,
    colors.surface.section,
    colors.surface.fill,
    colors.surface.inactive,
    colors.navigation.topBar,
    colors.navigation.bottomBar,
  ];
  _showDarkness(0);
  final lights = all();
  _showDarkness(1);
  final darks = all();
  return <String>[
    for (var index = 0; index < lights.length; index++)
      '${lights[index].toARGB32().toRadixString(16)}/${darks[index].toARGB32().toRadixString(16)}',
  ];
}

void main() {
  test('reads the required colors in the mode shown', () {
    // Arrange
    _showDarkness(1);

    // Act
    const colors = _Colors();

    // Assert
    expect(colors.action.primary, _brand.dark);
    expect(colors.background.primary, _page.dark);
    expect(colors.text.primary, _ink.dark);
  });

  test('gives every other color its default in both modes', () {
    // Act
    final pairs = _pairs(const _Colors());

    // Assert
    expect(pairs, <String>[
      'ffffffff/ffffffff',
      'ff1680d1/ff1680d1',
      'fffcfafc/ff252525',
      'ff797979/b3f1f2f4',
      'ffcdccce/ff5a5960',
      'ff8b8b90/ff7d7d80',
      'ffe34f45/ffe34f45',
      'ff34c175/ff34c175',
      'fffd7f2b/fffd7f2b',
      'ff007aff/ff5ac8fa',
      'ffdcdede/ff333333',
      '6696969c/ff2b303b',
      '32000000/32000000',
      '1a000000/0',
      'ffffffff/ff1c1c1e',
      '1e767680/3d767680',
      'ffbbbcc1/ffbbbcc1',
      'fffcfafc/ff252525',
      'fffcfafc/ff252525',
    ]);
  });

  test('derives the highlight from the color of the brand', () {
    // Arrange
    _showDarkness(1);

    // Act
    final highlight = const _Colors().action.highlight;

    // Assert
    expect(highlight, _brand.dark.withAlpha(125));
  });

  test('keeps a color the app overrides, and the defaults of the others', () {
    // Arrange
    _showDarkness(1);

    // Act
    const colors = _ChangedColors();

    // Assert
    expect(colors.text.secondary, const Color(0xFF64748B));
    expect(colors.text.tertiary, const Color(0xFF5A5960));
    expect(colors.navigation.topBar, const Color(0xFF123456));
    expect(colors.navigation.bottomBar, const Color(0xFF252525));
  });

  test('reads a color the app adds, to the theme or to a family, in the mode shown', () {
    // Act
    final light = const _Colors().accent;
    _showDarkness(1);
    final dark = const _Colors().accent;

    // Assert
    expect(<Color>[light, dark], <Color>[_accent.light, _accent.dark]);
    expect(const _Colors().text.muted, const Color(0xFF94A3B8));
  });

  test('gives a color between the two modes while the mode changes', () {
    // Arrange
    _showDarkness(0.5);

    // Act
    final accent = const _Colors().accent;

    // Assert
    expect(accent, Color.lerp(_accent.light, _accent.dark, 0.5));
    expect(const _Colors().isDark, isTrue);
  });
}
