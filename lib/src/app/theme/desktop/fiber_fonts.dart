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

/// The styles of text of the app, each a [ThemeFont] written for macOS,
/// Windows and Linux, or once for the three.
///
/// A text that names no style, such as a `Text` with no style or the
/// text of a field, shows in the `family`, at the body size of the
/// system as its guidelines give it: 13/16 on macOS, 14/20 on Windows and
/// 11 points on Linux.
///
/// Fiber asks for the `family` only, which it reads itself. Every style
/// is the app's own getter, with no `@override`, in
/// `lib/src/common/theme/fonts.dart`, which `fiber create` fills with a
/// scale denser than on a phone, as a computer is read closer and with a
/// mouse: from `caption1`, 10 points, to `display`, 30, with a body of 13,
/// and a regular and a strong weight for each title. The app changes,
/// renames, adds or removes a style there, and its `Text` follows at the
/// next build, one constructor per style:
///
/// ```dart
/// final class Fonts extends FiberFonts {
///   const Fonts();
///
///   @override
///   ThemeFontFamily get family => FontFamily.system;
///
///   TextStyle get body1 =>
///       const ThemeFont.all(Font(size: 13, weight: FontWeight.w400, height: 16 / 13, letterSpacing: 0)).style;
///
///   TextStyle get title1Strong =>
///       const ThemeFont.all(Font(size: 22, weight: FontWeight.w700, height: 26 / 22, letterSpacing: 0)).style;
/// }
///
/// Text.title1Strong(S.settings.title);
/// ```
abstract base class FiberFonts extends FamilyFonts {
  /// The styles of the app.
  const FiberFonts();
}
