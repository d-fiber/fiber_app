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

import 'package:fiber_app/src/platform/platform_family.dart';
import 'package:fiber_app/src/theme/change/theme_change_animation.dart';
import 'package:fiber_app/src/theme/core/app_theme.dart';
import 'package:fiber_app/src/theme/core/shown_theme.dart';
import 'package:fiber_app/src/theme/foundation/fonts/family_fonts.dart';
import 'package:fiber_app/src/theme/foundation/fonts/theme_font_family.dart';
import 'package:fiber_app/src/theme/foundation/springs/base_springs.dart';
import 'package:fiber_app/src/theme/foundation/springs/standard_springs.dart';
import 'package:fiber_app/src/theme/tokens/color/colors/base_colors.dart';
import 'package:fiber_app/src/theme/tokens/interaction/family_interaction.dart';
import 'package:fiber_app/src/theme/tokens/motion/transitions/base_transitions.dart';
import 'package:fiber_app/src/theme/tokens/typography/default_font.dart';
import 'package:flutter/painting.dart';

/// The look of an app made for one family of devices, from the parts the
/// root of the app draws with: its colors, its fonts, its interaction, its
/// transitions and its springs.
///
/// Each family library names it `BaseTheme`. The app declares every part
/// of its theme as a constant of its `Theme`, which the screens read, and
/// gives this constructor the parts the root of the app draws with: the
/// background and the body text, the colors and the scroll bars of the
/// interaction, and the change of mode of the transitions. The spaces, the
/// radii, the borders, the shadows, the opacities, the sizes, the
/// durations, the easings and the layout are only read by the screens,
/// through `Theme`.
///
/// [F] is the fonts of the family and [I] its interaction, so that a
/// mobile app only gives the fonts and the interaction of the mobile theme
/// library.
///
/// Every text that names no style is written in the body text of the
/// system the app runs on, as its guidelines give it, in the `family` of
/// the fonts and the `text.primary` color: the app names no style for it.
abstract base class FamilyTheme<F extends FamilyFonts, I extends FamilyInteraction> extends AppTheme {
  final PlatformFamily _family;
  final BaseColors _colors;
  final F _fonts;
  final I _interaction;
  final BaseTransitions _transitions;
  final BaseSprings _springs;

  /// The theme of an app, from its `colors`, its `fonts`, its
  /// `interaction` and its `transitions`, for an app of a family
  /// of devices, whose guidelines give the body text, and its `springs`,
  /// the standard ones when not given.
  const FamilyTheme({
    required this._family,
    required this._colors,
    required this._fonts,
    required this._interaction,
    required this._transitions,
    this._springs = const StandardSprings(),
  });

  @override
  PlatformFamily get family => _family;

  @override
  ThemeChangeAnimation get themeChangeAnimation => _transitions.themeChange;

  @override
  TextStyle get textStyle =>
      DefaultFont.of(family: _family, platform: ShownTheme.current.platform).copyWith(color: _colors.text.primary);

  @override
  ThemeFontFamily get fontFamily => _fonts.family;

  @override
  Color get pageColor => _colors.background.primary;

  @override
  Color get brand => _colors.action.primary;

  @override
  double get scrollbarThickness => _interaction.scrollbarThickness;

  @override
  Color get pressedColor => _interaction.pressed;

  @override
  Color get hoveredColor => _interaction.hovered;

  @override
  Color get focusedColor => _interaction.focused;

  @override
  BaseSprings get motionSprings => _springs;
}
