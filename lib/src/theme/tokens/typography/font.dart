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

import 'package:fiber_app/src/theme/core/shown_theme.dart';
import 'package:fiber_app/src/theme/foundation/fonts/theme_font_family.dart';
import 'package:fiber_app/src/theme/tokens/typography/font_weights.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/painting.dart';

/// A style of text: its size, its weight, the height of its lines and the
/// space between its letters.
///
/// A theme declares each of its styles as a getter that gives the [style]
/// of a constant `Font`, so the screen reads a plain [TextStyle]. Every
/// value is written, the regular weight and a letter spacing of 0 included,
/// so a style reads whole where it is declared and its change shows in the
/// diff; a [height] of `null` keeps the line height of the font. The family
/// is the one of the theme unless [family] is given, for a title in another
/// font for instance.
///
/// ```dart
/// TextStyle get title1 => const Font(size: 28, weight: FontWeight.w700, height: 34 / 28, letterSpacing: 0).style;
/// ```
///
/// A style that differs between the systems of the family gives one `Font`
/// per system in a constant `MobileValue` or `DesktopValue`, which picks
/// the one of the system the app shows:
///
/// ```dart
/// TextStyle get title1 => const MobileValue<Font>(
///   android: Font(size: 28, weight: FontWeight.w700, height: 33 / 28, letterSpacing: 0),
///   ios: Font(size: 28, weight: FontWeight.w700, height: 34 / 28, letterSpacing: 0.36),
/// ).current.style;
/// ```
final class Font with Parity {
  /// The size of the letters, in logical pixels.
  final double size;

  /// The weight of the letters, such as `FontWeight.w400` for regular.
  final FontWeight weight;

  /// The height of a line, as a multiple of [size], or the one of the font
  /// when null.
  final double? height;

  /// The space added between two letters, in logical pixels, 0 for none.
  final double letterSpacing;

  /// The family of this style, or the one of the theme when null.
  final ThemeFontFamily? family;

  /// A style of text of [size] pixels, with all of its values.
  const Font({
    required this.size,
    required this.weight,
    required this.height,
    required this.letterSpacing,
    this.family,
  });

  /// This style, two weights heavier: regular becomes semi-bold, medium
  /// becomes bold.
  Font get strong =>
      Font(size: size, weight: strongerWeight(weight), height: height, letterSpacing: letterSpacing, family: family);

  /// The text style of this font, in its own family or else in the family
  /// of the theme the root of the app shows.
  ///
  /// Read it in the `build` of a widget, or in a getter the widget reads
  /// there, so that it follows the theme when `App` builds the widget
  /// again.
  TextStyle get style => (family ?? ShownTheme.current.fontFamily).styled(
    TextStyle(fontSize: size, fontWeight: weight, height: height, letterSpacing: letterSpacing),
  );

  @override
  void props(ParityProps props) => props
    ..value(name: 'size', value: size)
    ..value(name: 'weight', value: weight)
    ..value(name: 'height', value: height)
    ..value(name: 'letterSpacing', value: letterSpacing)
    ..value(name: 'family', value: family);
}
