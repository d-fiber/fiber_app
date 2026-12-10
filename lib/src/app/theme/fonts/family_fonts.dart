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

import 'package:fiber_app/src/app/theme/fonts/family_font.dart';
import 'package:fiber_app/src/app/theme/fonts/theme_font_family.dart';
import 'package:fiber_app/src/app/theme/shown_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The styles of text every family of devices has, as the screens read
/// them: [display], [largeTitle], [title1], [title2], [title3], [body1],
/// [body1Strong], [caption1] and [caption1Strong].
///
/// Each theme library names its fonts `FiberFonts`, with the scale made for
/// its devices and the styles of its own, such as `body2` on mobile or
/// `subtitle1` on desktop and the web. Each style is a getter that gives
/// the [TextStyle] of the system the app runs on, with no color: the text
/// takes the one `FiberApp` gives every text, the main text color of the
/// theme, unless the style is given another.
abstract base class FamilyFonts {
  /// The styles of a family of devices.
  const FamilyFonts();

  /// The font of every style that names no family of its own.
  ThemeFontFamily get family;

  /// The largest text of a screen, such as a total.
  TextStyle get display;

  /// The title of a screen.
  TextStyle get largeTitle;

  /// The title of a part of a screen, one step above [title2].
  TextStyle get title1;

  /// The title of a section, one step above [title3].
  TextStyle get title2;

  /// The title of a subsection or of a card.
  TextStyle get title3;

  /// The text of most paragraphs, items and fields.
  TextStyle get body1;

  /// [body1], heavier, such as the title of an item.
  TextStyle get body1Strong;

  /// A short text beside or under another one, such as the label of a field.
  TextStyle get caption1;

  /// [caption1], heavier.
  TextStyle get caption1Strong;

  /// [font] as shown on the system `FiberApp` adapts to, in [family] unless
  /// it names its own.
  ///
  /// A style the theme overrides or adds gives its font to it:
  ///
  /// ```dart
  /// TextStyle get price => styleOf(const ThemeFont(size: 20, weight: FontWeight.w700));
  /// ```
  @protected
  TextStyle styleOf(FamilyFont font) => font.styleOn(platform: ShownTheme.current.platform, fallback: family);
}
