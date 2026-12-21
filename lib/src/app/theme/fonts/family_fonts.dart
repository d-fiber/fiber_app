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

import 'package:fiber_app/src/app/theme/fonts/theme_font_family.dart';
import 'package:flutter/painting.dart';

/// The fonts every family of devices has: the [family] of the theme.
///
/// Each family library names its fonts `BaseFonts`. Fiber asks for the
/// family only, as it reads it itself: every style is the app's own
/// getter, such as `body1`, `title1` or `caption2`, which the app names,
/// changes, adds or removes as it likes. Each style is a getter that gives
/// the [TextStyle] of a constant `ThemeFont`, with no color, and becomes a
/// constructor of the `Text` of the app, `Text.title1`, at the next build:
///
/// ```dart
/// TextStyle get price =>
///     const ThemeFont.all(Font(size: 20, weight: FontWeight.w700, height: 24 / 20, letterSpacing: 0)).style;
/// ```
///
/// A text that names no style, such as a `Text` with no style or the text
/// of a field, is written in the body text of the system the app runs on,
/// as its guidelines give it, in this family.
abstract base class FamilyFonts {
  /// The fonts of a family of devices.
  const FamilyFonts();

  /// The font of every style that names no family of its own, and of every
  /// text that names no style.
  ThemeFontFamily get family;
}
