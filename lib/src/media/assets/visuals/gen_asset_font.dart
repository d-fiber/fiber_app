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

import 'package:fiber_app/src/theme/foundation/fonts/theme_font_family.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/painting.dart';
import 'package:meta/meta.dart';

/// A font family of the app, made of the font files of `Assets` that share
/// it (`Poppins-Regular.ttf`, `Poppins-Bold.ttf`, `Poppins-Italic.ttf`).
///
/// A font is used by its family name, written by hand in a `TextStyle`,
/// where a typo silently falls back on the default font. The generated
/// getter gives the family instead, and `dart run fiber_app:assets`
/// declares its files under `flutter: fonts:` with their weight and style,
/// so Flutter picks the right file for a bold or an italic text:
///
/// ```dart
/// Text('Hello', style: Assets.fonts.poppins.style(fontSize: 18));
/// Text('Bold', style: TextStyle(fontFamily: Assets.fonts.poppins.family));
/// ```
///
/// It is also the font family of a theme:
///
/// ```dart
/// ThemeFontFamily get family => Assets.fonts.poppins;
/// ```
final class GenAssetFont with Parity implements ThemeFontFamily {
  /// The family, as `pubspec.yaml` declares it (`Poppins`).
  final String family;

  /// The font family [family].
  const GenAssetFont(this.family);

  /// A text style in this family, with the options of `TextStyle` a text
  /// sets most.
  ///
  /// [fontWeight] and [fontStyle] pick the file of that weight and style
  /// among the files of the family; a weight the family has no file for
  /// takes the nearest one.
  ///
  /// ```dart
  /// Assets.fonts.poppins.style(fontSize: 18, fontWeight: FontWeight.w600);
  /// ```
  TextStyle style({
    double? fontSize,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    Color? color,
    double? height,
    double? letterSpacing,
    TextDecoration? decoration,
  }) => TextStyle(
    fontFamily: family,
    fontSize: fontSize,
    fontWeight: fontWeight,
    fontStyle: fontStyle,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
    decoration: decoration,
  );

  @internal
  @override
  TextStyle styled(TextStyle style) => style.copyWith(fontFamily: family);

  @override
  void props(ParityProps props) => props.value(name: 'family', value: family);
}
