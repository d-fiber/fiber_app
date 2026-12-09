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

import 'package:fiber_app/src/app/platform/fiber_platform.dart';
import 'package:fiber_app/src/app/theme/colors/theme_colors.dart';
import 'package:fiber_app/src/app/theme/fiber_app_theme.dart';
import 'package:fiber_app/src/app/theme/fonts/family_fonts.dart';
import 'package:fiber_app/src/app/theme/interaction/family_interaction.dart';
import 'package:fiber_app/src/app/theme/scales/theme_durations.dart';
import 'package:fiber_app/src/app/theme/scales/theme_radii.dart';
import 'package:fiber_app/src/app/theme/scales/theme_spacing.dart';
import 'package:fiber_app/src/app/theme/theme_screen.dart';
import 'package:flutter/painting.dart';

/// The look of an app made for one family of devices: its colors in the
/// light and the dark mode, its fonts, how its controls answer the user,
/// its spaces, the radii of its corners and the pace of its animations.
///
/// Each theme library names it `FiberTheme`, with the fonts [F] of its
/// family. The other parts are the app's own classes, [C], [I], [S], [R]
/// and [D], so that a screen reads the values the app adds as typed as the
/// others, such as `context.theme.colors.brand`.
///
/// The colors and the interaction change with the mode and the system, so
/// the theme takes their constructors and builds them for the screen it
/// shows. The spaces, the radii and the durations never change, and are
/// given as they are.
abstract base class FamilyTheme<
  F extends FamilyFonts,
  C extends ThemeColors,
  I extends FamilyInteraction,
  S extends ThemeSpacing,
  R extends ThemeRadii,
  D extends ThemeDurations
>
    extends FiberAppTheme {
  /// The spaces, such as the one around the content of a screen.
  final S spacing;

  /// The radii of the corners.
  final R radii;

  /// The durations of the animations.
  final D durations;

  final C Function(ThemeScreen screen) _colorsOf;
  final F _fonts;
  final I Function(ThemeScreen screen) _interactionOf;
  final ThemeScreen? _screen;
  final C? _colors;
  final I? _interaction;

  /// The theme of an app: [colors] and [interaction] are the constructors
  /// of the app's classes, which the theme calls for each screen.
  const FamilyTheme({
    required C Function(ThemeScreen screen) colors,
    required this._fonts,
    required I Function(ThemeScreen screen) interaction,
    required this.spacing,
    required this.radii,
    required this.durations,
  }) : _colorsOf = colors,
       _interactionOf = interaction,
       _screen = null,
       _colors = null,
       _interaction = null;

  /// [theme] as shown on [screen], with [fonts] resolved for its system.
  FamilyTheme.on(FamilyTheme<F, C, I, S, R, D> theme, {required ThemeScreen screen, required F fonts})
    : this._shown(theme, screen: screen, fonts: fonts, colors: theme._colorsOf(screen));

  FamilyTheme._shown(
    FamilyTheme<F, C, I, S, R, D> theme, {
    required ThemeScreen screen,
    required this._fonts,
    required C colors,
  }) : spacing = theme.spacing,
       radii = theme.radii,
       durations = theme.durations,
       _colorsOf = theme._colorsOf,
       _interactionOf = theme._interactionOf,
       _screen = screen,
       _colors = colors,
       _interaction = theme._interactionOf(screen.withBrand(colors.brand));

  /// The colors, in eight families such as `action` and `text`, and those
  /// the app adds, in the mode on screen.
  C get colors => _colors ?? _colorsOf(_lightScreen);

  /// The styles of text of the family, in the sizes of the system the app
  /// runs on.
  F get fonts => _fonts;

  /// How the controls answer the user: their smallest size and the colors
  /// laid over them when pressed, hovered or focused.
  I get interaction => _interaction ?? _interactionOf(_lightScreen.withBrand(colors.brand));

  @override
  bool get isDark => _screen?.isDark ?? false;

  @override
  Duration get themeChange => durations.themeChange;

  @override
  TextStyle get textStyle => fonts.body1.copyWith(color: colors.text.primary);

  @override
  Color get pageColor => colors.background.primary;

  /// The screen of a theme not shown yet: the light mode, on the system the
  /// app runs on.
  static ThemeScreen get _lightScreen => ThemeScreen(darkness: 0, platform: FiberPlatform.current);
}
