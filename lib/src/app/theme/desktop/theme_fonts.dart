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

import 'package:fiber_app/src/app/theme/desktop/theme_font.dart';
import 'package:fiber_app/src/app/theme/fonts/family_fonts.dart';
import 'package:flutter/painting.dart';

/// The styles of text of the app, each a [ThemeFont] that may change on
/// macOS, on Windows or on Linux.
///
/// Only `family` is required, an abstract getter the app must override:
/// `FontFamily.system`, a font of Google Fonts such as `FontFamily.inter`,
/// or a font the app ships in `assets/fonts/`, such as
/// `Assets.fonts.poppins`. Every style is a getter with a default, which
/// follows the scale of macOS, denser than on a phone, as a computer is
/// read closer and with a mouse: from `caption1`, 10 points, to `display`,
/// 30, with a body of 13. Each title has a regular and a strong weight. The
/// app overrides a style to change it, and adds its own as new getters:
///
/// ```dart
/// final class AppFonts extends ThemeFonts {
///   const AppFonts();
///
///   @override
///   ThemeFontFamily get family => FontFamily.system;
///
///   @override
///   TextStyle get body1 => styleOf(const ThemeFont(size: 13, height: 16 / 13, windows: FontOverride(size: 14)));
/// }
///
/// Text(S.settings.title, style: AppTheme.fonts.title1Strong);
/// ```
abstract base class ThemeFonts extends FamilyFonts {
  /// The styles of the app: every style has a default.
  const ThemeFonts();

  @override
  TextStyle get display => styleOf(const ThemeFont(size: 30, weight: FontWeight.w700, height: 40 / 30));

  @override
  TextStyle get largeTitle => styleOf(const ThemeFont(size: 26, height: 32 / 26));

  @override
  TextStyle get title1 => styleOf(const ThemeFont(size: 22, height: 26 / 22));

  /// `title1`, bold.
  TextStyle get title1Strong => styleOf(const ThemeFont(size: 22, weight: FontWeight.w700, height: 26 / 22));

  @override
  TextStyle get title2 => styleOf(const ThemeFont(size: 17, height: 22 / 17));

  /// `title2`, bold.
  TextStyle get title2Strong => styleOf(const ThemeFont(size: 17, weight: FontWeight.w700, height: 22 / 17));

  @override
  TextStyle get title3 => styleOf(const ThemeFont(size: 15, height: 20 / 15));

  /// `title3`, semi-bold.
  TextStyle get title3Strong => styleOf(const ThemeFont(size: 15, weight: FontWeight.w600, height: 20 / 15));

  /// The title of a group, one step above [subtitle2].
  TextStyle get subtitle1 => styleOf(const ThemeFont(size: 13, weight: FontWeight.w700, height: 16 / 13));

  /// The title of a small group, such as a list or a form.
  TextStyle get subtitle2 => styleOf(const ThemeFont(size: 11, height: 14 / 11));

  @override
  TextStyle get body1 => styleOf(const ThemeFont(size: 13, height: 16 / 13));

  @override
  TextStyle get body1Strong => styleOf(const ThemeFont(size: 13, weight: FontWeight.w600, height: 16 / 13));

  @override
  TextStyle get caption1 => styleOf(const ThemeFont(size: 10, height: 13 / 10));

  @override
  TextStyle get caption1Strong => styleOf(const ThemeFont(size: 10, weight: FontWeight.w600, height: 13 / 10));
}
