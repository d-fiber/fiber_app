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
import 'package:fiber_app/src/app/theme/mobile/theme_font.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The styles of text of the app, each a [ThemeFont] that may change on
/// Android or on iOS.
///
/// Only `family` is required: `FontFamily.system`, a font of Google Fonts
/// such as `FontFamily.inter`, or a font the app ships in `assets/fonts/`,
/// such as `Assets.fonts.poppins`. The defaults follow the scale of iOS,
/// from [caption2], 12 points, to `display`, 60, with a body of 17, on both
/// systems: give a style an `android` change to make it differ on Android
/// only.
///
/// A screen reads them with `context.theme.fonts`, as the [TextStyle] of
/// the system it runs on:
///
/// ```dart
/// final class AppFonts extends ThemeFonts {
///   const AppFonts()
///     : super(
///         family: FontFamily.inter,
///         body1: const ThemeFont(size: 17, height: 22 / 17, android: FontOverride(size: 16, height: 24 / 16)),
///       );
/// }
///
/// Text('Tasks', style: context.theme.fonts.title1);
/// Text('3 left', style: context.theme.fonts.caption2.copyWith(color: context.theme.colors.text.secondary));
/// ```
base class ThemeFonts extends FamilyFonts {
  final ThemeFont _body2;
  final ThemeFont _body2Strong;
  final ThemeFont _caption2;

  /// The styles of the app, in `family`: every style has a default.
  const ThemeFonts({
    required super.family,
    ThemeFont super.display = const ThemeFont(size: 60, weight: FontWeight.w700, height: 70 / 60),
    ThemeFont super.largeTitle = const ThemeFont(size: 34, weight: FontWeight.w700, height: 41 / 34),
    ThemeFont super.title1 = const ThemeFont(size: 28, weight: FontWeight.w700, height: 34 / 28),
    ThemeFont super.title2 = const ThemeFont(size: 22, weight: FontWeight.w600, height: 28 / 22),
    ThemeFont super.title3 = const ThemeFont(size: 20, weight: FontWeight.w600, height: 25 / 20),
    ThemeFont super.body1 = const ThemeFont(size: 17, height: 22 / 17),
    ThemeFont super.body1Strong = const ThemeFont(size: 17, weight: FontWeight.w600, height: 22 / 17),
    this._body2 = const ThemeFont(size: 15, height: 20 / 15),
    this._body2Strong = const ThemeFont(size: 15, weight: FontWeight.w600, height: 20 / 15),
    ThemeFont super.caption1 = const ThemeFont(size: 13, height: 18 / 13),
    ThemeFont super.caption1Strong = const ThemeFont(size: 13, weight: FontWeight.w600, height: 18 / 13),
    this._caption2 = const ThemeFont(size: 12, height: 16 / 12),
  });

  ThemeFonts._on(ThemeFonts fonts, FiberPlatform platform)
    : _body2 = fonts._body2,
      _body2Strong = fonts._body2Strong,
      _caption2 = fonts._caption2,
      super.on(fonts, platform);

  /// A secondary paragraph, one step below `body1`, such as the detail of an
  /// item.
  TextStyle get body2 => styleOf(_body2);

  /// [body2], semi-bold.
  TextStyle get body2Strong => styleOf(_body2Strong);

  /// The smallest text, such as a date, a badge or a legal mention.
  TextStyle get caption2 => styleOf(_caption2);

  /// These styles as shown on [platform].
  @internal
  ThemeFonts resolve(FiberPlatform platform) => ThemeFonts._on(this, platform);
}
