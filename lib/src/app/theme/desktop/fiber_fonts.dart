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
/// The `family` and every style are abstract getters: the app writes all
/// of them in `lib/src/common/theme/fonts.dart`, which `fiber create`
/// fills with the scale of macOS, denser than on a phone, as a computer is
/// read closer and with a mouse: from `caption1`, 10 points, to `display`,
/// 30, with a body of 13, and a regular and a strong weight for each
/// title. The family is `FontFamily.system`, a font of Google Fonts such
/// as `FontFamily.inter`, or a font the app ships in `assets/fonts/`, such
/// as `Assets.fonts.poppins`. The app changes a style there, and adds its
/// own as new getters:
///
/// ```dart
/// final class Fonts extends FiberFonts {
///   const Fonts();
///
///   @override
///   ThemeFontFamily get family => FontFamily.system;
///
///   @override
///   TextStyle get body1 => styleOf(const ThemeFont(size: 13, height: 16 / 13, windows: FontOverride(size: 14)));
///
///   // display, largeTitle, title1 to title3 and their strong weight, subtitle1, subtitle2, body1Strong,
///   // caption1, caption1Strong.
/// }
///
/// Text(S.settings.title, style: Theme.fonts.title1Strong);
/// ```
abstract base class FiberFonts extends FamilyFonts {
  /// The styles of the app.
  const FiberFonts();

  /// `title1`, heavier.
  TextStyle get title1Strong;

  /// `title2`, heavier.
  TextStyle get title2Strong;

  /// `title3`, heavier.
  TextStyle get title3Strong;

  /// The title of a group, one step above [subtitle2].
  TextStyle get subtitle1;

  /// The title of a small group, such as a list or a form.
  TextStyle get subtitle2;
}
