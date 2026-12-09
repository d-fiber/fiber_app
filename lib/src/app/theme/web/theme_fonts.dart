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
import 'package:fiber_app/src/app/theme/fonts/family_fonts.dart';
import 'package:fiber_app/src/app/theme/web/theme_font.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The styles of text of the app, each a [ThemeFont] written once for
/// every browser.
///
/// Only `family` is required: `FontFamily.system`, a font of Google Fonts
/// such as `FontFamily.inter`, or a font the app ships in `assets/fonts/`,
/// such as `Assets.fonts.poppins`. The defaults go from [caption2], 10
/// pixels, to `display`, 68, with a body of 14, and their regular texts
/// have a strong and a stronger weight.
///
/// A screen reads them with `context.theme.fonts`:
///
/// ```dart
/// final class AppFonts extends ThemeFonts {
///   const AppFonts() : super(family: FontFamily.inter);
/// }
///
/// Text(S.home.title, style: context.theme.fonts.subtitle1);
/// ```
base class ThemeFonts extends FamilyFonts {
  final ThemeFont _subtitle1;
  final ThemeFont _subtitle2;
  final ThemeFont _subtitle2Stronger;
  final ThemeFont _body1Stronger;
  final ThemeFont _caption1Stronger;
  final ThemeFont _caption2;
  final ThemeFont _caption2Strong;

  /// The styles of the app, in `family`: every style has a default.
  const ThemeFonts({
    required super.family,
    ThemeFont super.display = const ThemeFont(size: 68, weight: FontWeight.w600, height: 92 / 68),
    ThemeFont super.largeTitle = const ThemeFont(size: 40, weight: FontWeight.w600, height: 52 / 40),
    ThemeFont super.title1 = const ThemeFont(size: 32, weight: FontWeight.w600, height: 40 / 32),
    ThemeFont super.title2 = const ThemeFont(size: 28, weight: FontWeight.w600, height: 36 / 28),
    ThemeFont super.title3 = const ThemeFont(size: 24, weight: FontWeight.w600, height: 32 / 24),
    this._subtitle1 = const ThemeFont(size: 20, weight: FontWeight.w600, height: 26 / 20),
    this._subtitle2 = const ThemeFont(size: 16, weight: FontWeight.w600, height: 22 / 16),
    this._subtitle2Stronger = const ThemeFont(size: 16, weight: FontWeight.w700, height: 22 / 16),
    ThemeFont super.body1 = const ThemeFont(size: 14, height: 20 / 14),
    ThemeFont super.body1Strong = const ThemeFont(size: 14, weight: FontWeight.w600, height: 20 / 14),
    this._body1Stronger = const ThemeFont(size: 14, weight: FontWeight.w700, height: 20 / 14),
    ThemeFont super.caption1 = const ThemeFont(size: 12, height: 16 / 12),
    ThemeFont super.caption1Strong = const ThemeFont(size: 12, weight: FontWeight.w600, height: 16 / 12),
    this._caption1Stronger = const ThemeFont(size: 12, weight: FontWeight.w700, height: 16 / 12),
    this._caption2 = const ThemeFont(size: 10, height: 14 / 10),
    this._caption2Strong = const ThemeFont(size: 10, weight: FontWeight.w600, height: 14 / 10),
  });

  ThemeFonts._on(ThemeFonts fonts, FiberPlatform platform)
    : _subtitle1 = fonts._subtitle1,
      _subtitle2 = fonts._subtitle2,
      _subtitle2Stronger = fonts._subtitle2Stronger,
      _body1Stronger = fonts._body1Stronger,
      _caption1Stronger = fonts._caption1Stronger,
      _caption2 = fonts._caption2,
      _caption2Strong = fonts._caption2Strong,
      super.on(fonts, platform);

  /// The title of a group, one step above [subtitle2].
  TextStyle get subtitle1 => styleOf(_subtitle1);

  /// The title of a small group, such as a list or a form.
  TextStyle get subtitle2 => styleOf(_subtitle2);

  /// [subtitle2], bold.
  TextStyle get subtitle2Stronger => styleOf(_subtitle2Stronger);

  /// `body1`, bold.
  TextStyle get body1Stronger => styleOf(_body1Stronger);

  /// `caption1`, bold.
  TextStyle get caption1Stronger => styleOf(_caption1Stronger);

  /// The smallest text, such as a date, a badge or a legal mention.
  TextStyle get caption2 => styleOf(_caption2);

  /// [caption2], semi-bold.
  TextStyle get caption2Strong => styleOf(_caption2Strong);

  /// These styles as shown on [platform].
  @internal
  ThemeFonts resolve(FiberPlatform platform) => ThemeFonts._on(this, platform);
}
