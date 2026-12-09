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

import 'package:fiber_app/src/app/theme/fonts/family_fonts.dart';
import 'package:fiber_app/src/app/theme/web/theme_font.dart';
import 'package:flutter/painting.dart';

/// The styles of text of the app, each a [ThemeFont] written once for
/// every browser.
///
/// Only `family` is required, an abstract getter the app must override:
/// `FontFamily.system`, a font of Google Fonts such as `FontFamily.inter`,
/// or a font the app ships in `assets/fonts/`, such as
/// `Assets.fonts.poppins`. Every style is a getter with a default, from
/// [caption2], 10 pixels, to `display`, 68, with a body of 14, and the
/// regular texts have a strong and a stronger weight. The app overrides a
/// style to change it, and adds its own as new getters:
///
/// ```dart
/// final class AppFonts extends ThemeFonts {
///   const AppFonts();
///
///   @override
///   ThemeFontFamily get family => FontFamily.inter;
///
///   @override
///   TextStyle get body1 => styleOf(const ThemeFont(size: 16, height: 24 / 16));
/// }
///
/// Text(S.home.title, style: AppTheme.fonts.subtitle1);
/// ```
abstract base class ThemeFonts extends FamilyFonts {
  /// The styles of the app: every style has a default.
  const ThemeFonts();

  @override
  TextStyle get display => styleOf(const ThemeFont(size: 68, weight: FontWeight.w600, height: 92 / 68));

  @override
  TextStyle get largeTitle => styleOf(const ThemeFont(size: 40, weight: FontWeight.w600, height: 52 / 40));

  @override
  TextStyle get title1 => styleOf(const ThemeFont(size: 32, weight: FontWeight.w600, height: 40 / 32));

  @override
  TextStyle get title2 => styleOf(const ThemeFont(size: 28, weight: FontWeight.w600, height: 36 / 28));

  @override
  TextStyle get title3 => styleOf(const ThemeFont(size: 24, weight: FontWeight.w600, height: 32 / 24));

  /// The title of a group, one step above [subtitle2].
  TextStyle get subtitle1 => styleOf(const ThemeFont(size: 20, weight: FontWeight.w600, height: 26 / 20));

  /// The title of a small group, such as a list or a form.
  TextStyle get subtitle2 => styleOf(const ThemeFont(size: 16, weight: FontWeight.w600, height: 22 / 16));

  /// [subtitle2], bold.
  TextStyle get subtitle2Stronger => styleOf(const ThemeFont(size: 16, weight: FontWeight.w700, height: 22 / 16));

  @override
  TextStyle get body1 => styleOf(const ThemeFont(size: 14, height: 20 / 14));

  @override
  TextStyle get body1Strong => styleOf(const ThemeFont(size: 14, weight: FontWeight.w600, height: 20 / 14));

  /// `body1`, bold.
  TextStyle get body1Stronger => styleOf(const ThemeFont(size: 14, weight: FontWeight.w700, height: 20 / 14));

  @override
  TextStyle get caption1 => styleOf(const ThemeFont(size: 12, height: 16 / 12));

  @override
  TextStyle get caption1Strong => styleOf(const ThemeFont(size: 12, weight: FontWeight.w600, height: 16 / 12));

  /// `caption1`, bold.
  TextStyle get caption1Stronger => styleOf(const ThemeFont(size: 12, weight: FontWeight.w700, height: 16 / 12));

  /// The smallest text, such as a date, a badge or a legal mention.
  TextStyle get caption2 => styleOf(const ThemeFont(size: 10, height: 14 / 10));

  /// [caption2], semi-bold.
  TextStyle get caption2Strong => styleOf(const ThemeFont(size: 10, weight: FontWeight.w600, height: 14 / 10));
}
