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
import 'package:fiber_app/src/app/theme/fonts/family_font.dart';
import 'package:fiber_app/src/app/theme/fonts/theme_font_family.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The styles of text every family of devices has, as the screens read
/// them: [display], [largeTitle], [title1], [title2], [title3], [body1],
/// [body1Strong], [caption1] and [caption1Strong].
///
/// Each theme library names its fonts `ThemeFonts`, with the scale made for
/// its devices and the styles of its own, such as `body2` on mobile or
/// `subtitle1` on desktop and the web. Each style is the [TextStyle] of the
/// system the app runs on, with no color: the text takes the one `FiberApp`
/// gives every text, the main text color of the theme, unless the style is
/// given another.
abstract base class FamilyFonts {
  /// The font of every style that names no family of its own.
  final ThemeFontFamily family;

  final FamilyFont _display;
  final FamilyFont _largeTitle;
  final FamilyFont _title1;
  final FamilyFont _title2;
  final FamilyFont _title3;
  final FamilyFont _body1;
  final FamilyFont _body1Strong;
  final FamilyFont _caption1;
  final FamilyFont _caption1Strong;
  final FiberPlatform? _platform;

  /// The styles every family has, in [family].
  const FamilyFonts({
    required this.family,
    required this._display,
    required this._largeTitle,
    required this._title1,
    required this._title2,
    required this._title3,
    required this._body1,
    required this._body1Strong,
    required this._caption1,
    required this._caption1Strong,
  }) : _platform = null;

  /// The styles of [fonts] as shown on [platform].
  FamilyFonts.on(FamilyFonts fonts, FiberPlatform platform)
    : family = fonts.family,
      _display = fonts._display,
      _largeTitle = fonts._largeTitle,
      _title1 = fonts._title1,
      _title2 = fonts._title2,
      _title3 = fonts._title3,
      _body1 = fonts._body1,
      _body1Strong = fonts._body1Strong,
      _caption1 = fonts._caption1,
      _caption1Strong = fonts._caption1Strong,
      _platform = platform;

  /// The largest text of a screen, such as a total.
  TextStyle get display => styleOf(_display);

  /// The title of a screen.
  TextStyle get largeTitle => styleOf(_largeTitle);

  /// The title of a part of a screen, one step above [title2].
  TextStyle get title1 => styleOf(_title1);

  /// The title of a section, one step above [title3].
  TextStyle get title2 => styleOf(_title2);

  /// The title of a subsection or of a card.
  TextStyle get title3 => styleOf(_title3);

  /// The text of most paragraphs, items and fields.
  TextStyle get body1 => styleOf(_body1);

  /// [body1], heavier, such as the title of an item.
  TextStyle get body1Strong => styleOf(_body1Strong);

  /// A short text beside or under another one, such as the label of a field.
  TextStyle get caption1 => styleOf(_caption1);

  /// [caption1], heavier.
  TextStyle get caption1Strong => styleOf(_caption1Strong);

  /// [font] as shown on the system of these styles, or on the one the app
  /// runs on when they were not resolved.
  @protected
  TextStyle styleOf(FamilyFont font) => font.styleOn(platform: _platform ?? FiberPlatform.current, fallback: family);
}
