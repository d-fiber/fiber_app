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
import 'package:fiber_app/src/app/theme/colors/standard_colors.dart';
import 'package:fiber_app/src/app/theme/core/shown_theme.dart';
import 'package:fiber_app/theme/mobile.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/theme_values.dart';

const ThemeColor _brand = ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8));
const ThemeColor _page = ThemeColor(light: Color(0xFFF8FAFC), dark: Color(0xFF0B1120));
const ThemeColor _ink = ThemeColor(light: Color(0xFF0F172A), dark: Color(0xFFF1F5F9));
const ThemeColor _accent = ThemeColor(light: Color(0xFF7C3AED), dark: Color(0xFFA78BFA));

base class _Colors extends TestColors {
  const _Colors();

  @override
  BaseActionColors get action => const _ActionColors();

  @override
  BaseBackgroundColors get background => const _BackgroundColors();

  @override
  _TextColors get text => const _TextColors();

  Color get accent => _accent.color;
}

final class _ActionColors extends TestActionColors {
  const _ActionColors();

  @override
  Color get primary => _brand.color;
}

final class _BackgroundColors extends TestBackgroundColors {
  const _BackgroundColors();

  @override
  Color get primary => _page.color;
}

base class _TextColors extends TestTextColors {
  const _TextColors();

  @override
  Color get primary => _ink.color;

  Color get muted => const Color(0xFF94A3B8);
}

final class _ChangedColors extends _Colors {
  const _ChangedColors();

  @override
  _ChangedTextColors get text => const _ChangedTextColors();
}

final class _ChangedTextColors extends _TextColors {
  const _ChangedTextColors();

  @override
  Color get muted => const Color(0xFF64748B);
}

void _showDark(bool isDark) {
  ShownTheme.current.isDark = isDark;
  addTearDown(ShownTheme.current.reset);
}

/// Each color Fiber asks [colors] for as `light/dark`.
List<String> _pairs(BaseColors colors) {
  List<Color> all() => <Color>[colors.action.primary, colors.background.primary, colors.text.primary];
  _showDark(false);
  final lights = all();
  _showDark(true);
  final darks = all();
  return <String>[
    for (var index = 0; index < lights.length; index++)
      '${lights[index].toARGB32().toRadixString(16)}/${darks[index].toARGB32().toRadixString(16)}',
  ];
}

void main() {
  test('reads the required colors in the mode shown', () {
    // Arrange
    _showDark(true);

    // Act
    const colors = _Colors();

    // Assert
    expect(colors.action.primary, _brand.dark);
    expect(colors.background.primary, _page.dark);
    expect(colors.text.primary, _ink.dark);
  });

  test('the standard theme gives the colors Fiber reads, as fiber create writes them, in both modes', () {
    // Act
    final pairs = _pairs(const StandardColors());

    // Assert
    expect(pairs, <String>['fffa062b/fffa062b', 'fff2f1f6/ff0b0b0c', 'ff1c1d27/fff1f2f4']);
  });

  test('keeps a color of its own the app changes in a family', () {
    // Act
    const colors = _ChangedColors();

    // Assert
    expect(colors.text.muted, const Color(0xFF64748B));
    expect(colors.text.primary, _ink.light);
  });

  test('reads a color the app adds, to the theme or to a family, in the mode shown', () {
    // Act
    final light = const _Colors().accent;
    _showDark(true);
    final dark = const _Colors().accent;

    // Assert
    expect(<Color>[light, dark], <Color>[_accent.light, _accent.dark]);
    expect(const _Colors().text.muted, const Color(0xFF94A3B8));
  });
}
