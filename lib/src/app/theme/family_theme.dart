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

import 'package:fiber_app/src/app/theme/colors/fiber_colors.dart';
import 'package:fiber_app/src/app/theme/fiber_app_theme.dart';
import 'package:fiber_app/src/app/theme/fonts/family_fonts.dart';
import 'package:fiber_app/src/app/theme/scales/fiber_durations.dart';
import 'package:fiber_app/src/app/theme/theme_change_animation.dart';
import 'package:flutter/painting.dart';

/// The look of an app made for one family of devices, as `FiberApp` reads
/// it: its colors, its fonts and the pace of its animations.
///
/// Each theme library names it `FiberTheme`. The app declares every part
/// of its theme as a constant of its `Theme`, which the screens read,
/// and gives `FiberApp` the parts it reads too.
///
/// [F] is the fonts of the family, so that a mobile app only gives the
/// fonts of the mobile theme library.
abstract base class FamilyTheme<F extends FamilyFonts> extends FiberAppTheme {
  final FiberColors _colors;
  final F _fonts;
  final FiberDurations _durations;

  /// The theme of an app, from its `colors`, its `fonts` and its
  /// `durations`.
  const FamilyTheme({required this._colors, required this._fonts, required this._durations});

  @override
  Duration get themeChange => _durations.themeChange;

  /// How the app moves from the light mode to the dark mode, or back, when
  /// the system switches, such as a circle that grows from the last touch.
  /// The app writes it in its `Theme`, next to its parts:
  ///
  /// ```dart
  /// @override
  /// ThemeChangeAnimation get themeChangeAnimation => const ThemeChangeAnimation.circle();
  /// ```
  @override
  ThemeChangeAnimation get themeChangeAnimation;

  @override
  TextStyle get textStyle => _fonts.body1.copyWith(color: _colors.text.primary);

  @override
  Color get pageColor => _colors.background.primary;

  @override
  Color get brand => _colors.action.primary;
}
