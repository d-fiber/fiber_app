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

import 'package:fiber_app/src/app/theme/fonts/theme_font.dart';
import 'package:fiber_app/src/app/theme/fonts/theme_font_family.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The fonts every family of devices has: the [family] of the theme and
/// [body1], the style `FiberApp` gives every text that names none.
///
/// Each theme library names its fonts `FiberFonts`. Fiber asks for these
/// two values only, as it reads them itself: every other style is the
/// app's own getter, such as `title1` or `caption2`, which the app names,
/// changes, adds or removes as it likes. Each style is a getter that gives
/// a [TextStyle], the same on every system, with no color, and becomes a
/// constructor of the `Text` of the app, `Text.title1`, at the next build.
abstract base class FamilyFonts {
  /// The fonts of a family of devices.
  const FamilyFonts();

  /// The font of every style that names no family of its own.
  ThemeFontFamily get family;

  /// The text of most paragraphs, items and fields, which `FiberApp` gives
  /// every text that names no style.
  TextStyle get body1;

  /// [font] as a [TextStyle], in [family] unless it names its own.
  ///
  /// A style the theme overrides or adds gives its font to it:
  ///
  /// ```dart
  /// TextStyle get price => styleOf(const ThemeFont(size: 20, weight: FontWeight.w700));
  /// ```
  @protected
  TextStyle styleOf(ThemeFont font) => font.styleIn(family);
}
