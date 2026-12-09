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
import 'package:fiber_app/src/app/theme/mobile/theme_font.dart';
import 'package:flutter/painting.dart';

/// The styles of text of the app, each a [ThemeFont] that may change on
/// Android or on iOS.
///
/// Only `family` is required, an abstract getter the app must override:
/// `FontFamily.system`, a font of Google Fonts such as `FontFamily.inter`,
/// or a font the app ships in `assets/fonts/`, such as
/// `Assets.fonts.poppins`. Every style is a getter with a default, which
/// follows the scale of iOS, from [caption2], 12 points, to `display`, 60,
/// with a body of 17, on both systems. The app overrides a style to change
/// it, and adds its own as new getters, each the `styleOf` a constant
/// [ThemeFont]:
///
/// ```dart
/// final class AppFonts extends ThemeFonts {
///   const AppFonts();
///
///   @override
///   ThemeFontFamily get family => FontFamily.inter;
///
///   @override
///   TextStyle get body1 => styleOf(const ThemeFont(size: 17, height: 22 / 17, android: FontOverride(size: 16)));
///
///   TextStyle get price => styleOf(const ThemeFont(size: 20, weight: FontWeight.w700));
/// }
/// ```
///
/// A screen reads them through the `AppTheme` of the app, as the
/// [TextStyle] of the system it runs on:
///
/// ```dart
/// Text('Tasks', style: AppTheme.fonts.title1);
/// Text('3 left', style: AppTheme.fonts.caption2.copyWith(color: AppTheme.colors.text.secondary));
/// ```
abstract base class ThemeFonts extends FamilyFonts {
  /// The styles of the app: every style has a default.
  const ThemeFonts();

  @override
  TextStyle get display => styleOf(const ThemeFont(size: 60, weight: FontWeight.w700, height: 70 / 60));

  @override
  TextStyle get largeTitle => styleOf(const ThemeFont(size: 34, weight: FontWeight.w700, height: 41 / 34));

  @override
  TextStyle get title1 => styleOf(const ThemeFont(size: 28, weight: FontWeight.w700, height: 34 / 28));

  @override
  TextStyle get title2 => styleOf(const ThemeFont(size: 22, weight: FontWeight.w600, height: 28 / 22));

  @override
  TextStyle get title3 => styleOf(const ThemeFont(size: 20, weight: FontWeight.w600, height: 25 / 20));

  @override
  TextStyle get body1 => styleOf(const ThemeFont(size: 17, height: 22 / 17));

  @override
  TextStyle get body1Strong => styleOf(const ThemeFont(size: 17, weight: FontWeight.w600, height: 22 / 17));

  /// A secondary paragraph, one step below `body1`, such as the detail of an
  /// item.
  TextStyle get body2 => styleOf(const ThemeFont(size: 15, height: 20 / 15));

  /// [body2], semi-bold.
  TextStyle get body2Strong => styleOf(const ThemeFont(size: 15, weight: FontWeight.w600, height: 20 / 15));

  @override
  TextStyle get caption1 => styleOf(const ThemeFont(size: 13, height: 18 / 13));

  @override
  TextStyle get caption1Strong => styleOf(const ThemeFont(size: 13, weight: FontWeight.w600, height: 18 / 13));

  /// The smallest text, such as a date, a badge or a legal mention.
  TextStyle get caption2 => styleOf(const ThemeFont(size: 12, height: 16 / 12));
}
