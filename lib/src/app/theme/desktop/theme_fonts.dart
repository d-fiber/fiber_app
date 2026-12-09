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
import 'package:fiber_app/src/app/theme/desktop/theme_font.dart';
import 'package:fiber_app/src/app/theme/fonts/family_fonts.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The styles of text of the app, each a [ThemeFont] that may change on
/// macOS, on Windows or on Linux.
///
/// Only `family` is required: `FontFamily.system`, a font of Google Fonts
/// such as `FontFamily.inter`, or a font the app ships in `assets/fonts/`,
/// such as `Assets.fonts.poppins`. The defaults follow the scale of macOS,
/// denser than on a phone, as a computer is read closer and with a mouse:
/// from `caption1`, 10 points, to `display`, 30, with a body of 13. Each
/// title has a regular and a strong weight.
///
/// A screen reads them with `context.theme.fonts`, as the [TextStyle] of
/// the system it runs on:
///
/// ```dart
/// final class AppFonts extends ThemeFonts {
///   const AppFonts() : super(family: FontFamily.system);
/// }
///
/// Text(S.settings.title, style: context.theme.fonts.title1Strong);
/// ```
base class ThemeFonts extends FamilyFonts {
  final ThemeFont _title1Strong;
  final ThemeFont _title2Strong;
  final ThemeFont _title3Strong;
  final ThemeFont _subtitle1;
  final ThemeFont _subtitle2;

  /// The styles of the app, in `family`: every style has a default.
  const ThemeFonts({
    required super.family,
    ThemeFont super.display = const ThemeFont(size: 30, weight: FontWeight.w700, height: 40 / 30),
    ThemeFont super.largeTitle = const ThemeFont(size: 26, height: 32 / 26),
    ThemeFont super.title1 = const ThemeFont(size: 22, height: 26 / 22),
    this._title1Strong = const ThemeFont(size: 22, weight: FontWeight.w700, height: 26 / 22),
    ThemeFont super.title2 = const ThemeFont(size: 17, height: 22 / 17),
    this._title2Strong = const ThemeFont(size: 17, weight: FontWeight.w700, height: 22 / 17),
    ThemeFont super.title3 = const ThemeFont(size: 15, height: 20 / 15),
    this._title3Strong = const ThemeFont(size: 15, weight: FontWeight.w600, height: 20 / 15),
    this._subtitle1 = const ThemeFont(size: 13, weight: FontWeight.w700, height: 16 / 13),
    this._subtitle2 = const ThemeFont(size: 11, height: 14 / 11),
    ThemeFont super.body1 = const ThemeFont(size: 13, height: 16 / 13),
    ThemeFont super.body1Strong = const ThemeFont(size: 13, weight: FontWeight.w600, height: 16 / 13),
    ThemeFont super.caption1 = const ThemeFont(size: 10, height: 13 / 10),
    ThemeFont super.caption1Strong = const ThemeFont(size: 10, weight: FontWeight.w600, height: 13 / 10),
  });

  ThemeFonts._on(ThemeFonts fonts, FiberPlatform platform)
    : _title1Strong = fonts._title1Strong,
      _title2Strong = fonts._title2Strong,
      _title3Strong = fonts._title3Strong,
      _subtitle1 = fonts._subtitle1,
      _subtitle2 = fonts._subtitle2,
      super.on(fonts, platform);

  /// `title1`, bold.
  TextStyle get title1Strong => styleOf(_title1Strong);

  /// `title2`, bold.
  TextStyle get title2Strong => styleOf(_title2Strong);

  /// `title3`, semi-bold.
  TextStyle get title3Strong => styleOf(_title3Strong);

  /// The title of a group, one step above [subtitle2].
  TextStyle get subtitle1 => styleOf(_subtitle1);

  /// The title of a small group, such as a list or a form.
  TextStyle get subtitle2 => styleOf(_subtitle2);

  /// These styles as shown on [platform].
  @internal
  ThemeFonts resolve(FiberPlatform platform) => ThemeFonts._on(this, platform);
}
