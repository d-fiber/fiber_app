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
/// The `family` and every style are abstract getters: the app writes all
/// of them in `lib/src/common/theme/fonts.dart`, which `fiber create`
/// fills with a value for each, from `display` down to [caption2], so that
/// the whole scale of the app reads in one file. The family is
/// `FontFamily.system`, a font of Google Fonts such as `FontFamily.inter`,
/// or a font the app ships in `assets/fonts/`, such as
/// `Assets.fonts.poppins`. Each style is the `styleOf` a constant
/// [ThemeFont]. The app changes a style there, and adds its own as new
/// getters:
///
/// ```dart
/// final class Fonts extends FiberFonts {
///   const Fonts();
///
///   @override
///   ThemeFontFamily get family => FontFamily.inter;
///
///   @override
///   TextStyle get body1 => styleOf(const ThemeFont(size: 17, height: 22 / 17, android: FontOverride(size: 16)));
///
///   // display, largeTitle, title1 to title3, body1Strong, body2, body2Strong, caption1 and caption2, each with
///   // its strong weight.
///
///   TextStyle get price => styleOf(const ThemeFont(size: 20, weight: FontWeight.w700));
/// }
/// ```
///
/// A screen reads them through the `Theme` of the app, as the
/// [TextStyle] of the system it runs on:
///
/// ```dart
/// Text('Tasks', style: Theme.fonts.title1);
/// Text('3 left', style: Theme.fonts.caption2.copyWith(color: Theme.colors.text.secondary));
/// ```
abstract base class FiberFonts extends FamilyFonts {
  /// The styles of the app.
  const FiberFonts();

  /// A secondary paragraph, one step below `body1`, such as the detail of an
  /// item.
  TextStyle get body2;

  /// [body2], heavier.
  TextStyle get body2Strong;

  /// The smallest text, such as a date, a badge or a legal mention.
  TextStyle get caption2;

  /// [caption2], heavier.
  TextStyle get caption2Strong;
}
