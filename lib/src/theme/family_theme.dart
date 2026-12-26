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
import 'package:fiber_app/src/theme/tokens/color/opacities/base_opacities.dart';
import 'package:fiber_app/src/theme/tokens/color/shadows/base_shadows.dart';
import 'package:fiber_app/src/theme/tokens/interaction/family_interaction.dart';
import 'package:fiber_app/src/theme/tokens/motion/easings/base_easings.dart';
import 'package:fiber_app/src/theme/tokens/motion/transitions/base_transitions.dart';
import 'package:fiber_app/src/theme/tokens/space/layout/base_layout.dart';
import 'package:fiber_app/src/theme/tokens/space/scales/base_borders.dart';
import 'package:fiber_app/src/theme/tokens/space/scales/base_durations.dart';
import 'package:fiber_app/src/theme/tokens/space/scales/base_radii.dart';
import 'package:fiber_app/src/theme/tokens/space/scales/base_spacing.dart';
import 'package:fiber_app/src/theme/tokens/space/sizes/base_sizes.dart';
import 'package:fiber_app/src/theme/tokens/typography/default_font.dart';
import 'package:flutter/painting.dart';

/// The look of an app made for one family of devices, from its thirteen
/// parts: its colors, its fonts, its interaction, its spaces, its radii,
/// its borders, its shadows, its opacities, its sizes, its durations, its
/// easings, its layout and its transitions.
///
/// Each family library names it `BaseTheme`. The app declares every part
/// of its theme as a constant of its `Theme`, which the screens read, and
/// gives every one of them to this constructor the same way, so that the
/// theme the root of the app holds is the whole theme of the app. The root of the app reads
/// the parts it draws with: the background and the body text, the colors
/// and the scroll bars of the interaction, and the change of mode of the
/// transitions. It draws nothing with the other parts, which only the
/// screens read.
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
  // Held so that the theme holds every part, given the same way as the others; the root of the app draws nothing with it.
  // ignore: unused_field
  final BaseSpacing _spacing;
  // Held so that the theme holds every part, given the same way as the others; the root of the app draws nothing with it.
  // ignore: unused_field
  final BaseRadii _radii;
  // Held so that the theme holds every part, given the same way as the others; the root of the app draws nothing with it.
  // ignore: unused_field
  final BaseBorders _borders;
  // Held so that the theme holds every part, given the same way as the others; the root of the app draws nothing with it.
  // ignore: unused_field
  final BaseShadows _shadows;
  // Held so that the theme holds every part, given the same way as the others; the root of the app draws nothing with it.
  // ignore: unused_field
  final BaseOpacities _opacities;
  // Held so that the theme holds every part, given the same way as the others; the root of the app draws nothing with it.
  // ignore: unused_field
  final BaseSizes _sizes;
  // Held so that the theme holds every part, given the same way as the others; the root of the app draws nothing with it.
  // ignore: unused_field
  final BaseDurations _durations;
  // Held so that the theme holds every part, given the same way as the others; the root of the app draws nothing with it.
  // ignore: unused_field
  final BaseEasings _easings;
  // Held so that the theme holds every part, given the same way as the others; the root of the app draws nothing with it.
  // ignore: unused_field
  final BaseLayout _layout;
  final BaseTransitions _transitions;
  final BaseSprings _springs;

  /// The theme of an app, from its `colors`, its `fonts`, its
  /// `interaction`, its `spacing`, its `radii`, its `borders`, its
  /// `shadows`, its `opacities`, its `sizes`, its `durations`, its
  /// `easings`, its `layout` and its `transitions`, for an app of a family
  /// of devices, whose guidelines give the body text, and its `springs`,
  /// the standard ones when not given.
  const FamilyTheme(
    this._family, {
    required this._colors,
    required this._fonts,
    required this._interaction,
    required this._spacing,
    required this._radii,
    required this._borders,
    required this._shadows,
    required this._opacities,
    required this._sizes,
    required this._durations,
    required this._easings,
    required this._layout,
    required this._transitions,
    this._springs = const StandardSprings(),
  });

  @override
  PlatformFamily get family => _family;

  @override
  ThemeChangeAnimation get themeChangeAnimation => _transitions.themeChange;

  @override
  TextStyle get textStyle =>
      DefaultFont.of(_family, platform: ShownTheme.current.platform).copyWith(color: _colors.text.primary);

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
