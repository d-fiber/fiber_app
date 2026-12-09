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
import 'package:fiber_app/theme/mobile.dart';
import 'package:flutter_test/flutter_test.dart';

const ThemeColor _brand = ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8));
const ThemeColor _page = ThemeColor(light: Color(0xFFF8FAFC), dark: Color(0xFF0B1120));
const ThemeColor _ink = ThemeColor(light: Color(0xFF0F172A), dark: Color(0xFFF1F5F9));
const ThemeColor _accent = ThemeColor(light: Color(0xFF7C3AED), dark: Color(0xFFA78BFA));

const ThemeScreen _light = ThemeScreen(darkness: 0, platform: FiberPlatform.ios);
const ThemeScreen _dark = ThemeScreen(darkness: 1, platform: FiberPlatform.ios);

final class _Colors extends ThemeColors {
  const _Colors(super.screen)
    : super(
        action: const ActionColors(primary: _brand),
        background: const BackgroundColors(primary: _page),
        text: const TextColors(primary: _ink),
      );

  Color get accent => resolve(_accent);
}

/// Each default color of [light] and [dark] as `light/dark`, in the order
/// the families list them.
List<String> _pairs({required ThemeColors light, required ThemeColors dark}) {
  List<Color> all(ThemeColors colors) => <Color>[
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
  final lights = all(light);
  final darks = all(dark);
  return <String>[
    for (var index = 0; index < lights.length; index++)
      '${lights[index].toARGB32().toRadixString(16)}/${darks[index].toARGB32().toRadixString(16)}',
  ];
}

void main() {
  test('reads the required colors in the mode of the screen', () {
    // Act
    const dark = _Colors(_dark);

    // Assert
    expect(dark.action.primary, _brand.dark);
    expect(dark.background.primary, _page.dark);
    expect(dark.text.primary, _ink.dark);
  });

  test('gives every other color its default in both modes', () {
    // Act
    final pairs = _pairs(light: const _Colors(_light), dark: const _Colors(_dark));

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
    // Act
    final highlight = const _Colors(_dark).action.highlight;

    // Assert
    expect(highlight, _brand.dark.withAlpha(125));
  });

  test('keeps a color that is given', () {
    // Arrange
    const text = TextColors(primary: _ink, secondary: ThemeColor.both(Color(0xFF64748B)));
    const bars = NavigationColors(topBar: ThemeColor.both(Color(0xFF123456)));
    const colors = ThemeColors(
      _dark,
      action: ActionColors(primary: _brand),
      background: BackgroundColors(primary: _page),
      text: text,
      navigation: bars,
    );

    // Act
    final secondary = colors.text.secondary;

    // Assert
    expect(secondary, const Color(0xFF64748B));
    expect(colors.navigation.topBar, const Color(0xFF123456));
    expect(colors.navigation.bottomBar, const Color(0xFF252525));
  });

  test('reads a color the app adds in the mode of the screen', () {
    // Act
    final accents = <Color>[const _Colors(_light).accent, const _Colors(_dark).accent];

    // Assert
    expect(accents, <Color>[_accent.light, _accent.dark]);
  });

  test('gives a color between the two modes while the mode changes', () {
    // Arrange
    const middle = ThemeScreen(darkness: 0.5, platform: FiberPlatform.android);

    // Act
    final accent = const _Colors(middle).accent;

    // Assert
    expect(accent, Color.lerp(_accent.light, _accent.dark, 0.5));
  });
}
