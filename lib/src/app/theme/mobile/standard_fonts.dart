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

import 'package:fiber_app/src/app/theme/fonts/font_family.dart';
import 'package:fiber_app/src/app/theme/fonts/theme_font_family.dart';
import 'package:fiber_app/src/app/theme/mobile/fiber_fonts.dart';
import 'package:fiber_app/src/app/theme/mobile/theme_font.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The fonts of a mobile app that gives no theme: the scale `fiber create`
/// writes for a new app, in the font of the system.
@internal
base class StandardFonts extends FiberFonts {
  /// The fonts of the standard mobile theme.
  const StandardFonts();

  @override
  ThemeFontFamily get family => FontFamily.system;

  @override
  TextStyle get display =>
      styleOf(const ThemeFont(size: 48, weight: FontWeight.w800, height: 56 / 48, letterSpacing: -0.48));

  @override
  TextStyle get largeTitle =>
      styleOf(const ThemeFont(size: 34, weight: FontWeight.w700, height: 40 / 34, letterSpacing: -0.17));

  @override
  TextStyle get title1 =>
      styleOf(const ThemeFont(size: 28, weight: FontWeight.w700, height: 33 / 28, letterSpacing: -1.75));

  @override
  TextStyle get title2 =>
      styleOf(const ThemeFont(size: 24, weight: FontWeight.w700, height: 28 / 24, letterSpacing: -1));

  @override
  TextStyle get title3 =>
      styleOf(const ThemeFont(size: 21, weight: FontWeight.w700, height: 28 / 21, letterSpacing: -0.038));

  @override
  TextStyle get body1Strong =>
      styleOf(const ThemeFont(size: 18, weight: FontWeight.w700, height: 24 / 18, letterSpacing: -0.5));

  @override
  TextStyle get body1 =>
      styleOf(const ThemeFont(size: 18, weight: FontWeight.w500, height: 24 / 18, letterSpacing: -0.5));

  @override
  TextStyle get body2Strong =>
      styleOf(const ThemeFont(size: 16, weight: FontWeight.w700, height: 20 / 16, letterSpacing: -0.25));

  @override
  TextStyle get body2 =>
      styleOf(const ThemeFont(size: 16, weight: FontWeight.w500, height: 20 / 16, letterSpacing: -0.25));

  @override
  TextStyle get caption1Strong =>
      styleOf(const ThemeFont(size: 13, weight: FontWeight.w600, height: 18 / 13, letterSpacing: 0.026));

  @override
  TextStyle get caption1 =>
      styleOf(const ThemeFont(size: 13, weight: FontWeight.w500, height: 18 / 13, letterSpacing: 0.026));

  @override
  TextStyle get caption2Strong =>
      styleOf(const ThemeFont(size: 11, weight: FontWeight.w600, height: 16 / 11, letterSpacing: 0.033));

  @override
  TextStyle get caption2 =>
      styleOf(const ThemeFont(size: 11, weight: FontWeight.w500, height: 16 / 11, letterSpacing: 0.033));
}
