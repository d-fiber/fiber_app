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

import 'package:fiber_app/src/app/theme/typography/font.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/painting.dart';

/// A style of text of the theme of a web app, written once for every
/// browser.
///
/// A theme declares each of its styles as a getter that gives the [style]
/// of a constant [ThemeFont]: the screen reads a plain [TextStyle], in the
/// family of the theme unless the [Font] names its own. A page reads the
/// same in every browser, so a style holds one [Font]:
///
/// ```dart
/// TextStyle get body1 =>
///     const ThemeFont.all(Font(size: 16, weight: FontWeight.w400, height: 24 / 16, letterSpacing: 0)).style;
/// ```
final class ThemeFont with Parity {
  /// The style in every browser.
  final Font font;

  /// A style that is [font] in every browser.
  const ThemeFont.all(this.font);

  /// This style, in the family of the theme `AppRoot` shows unless [font]
  /// names its own.
  ///
  /// Read it in the `build` of a widget, or in a getter the widget reads
  /// there, so that it follows the theme when `AppRoot` builds the widget
  /// again.
  TextStyle get style => font.shownStyle;

  @override
  void props(ParityProps props) => props..value('font', font);
}
