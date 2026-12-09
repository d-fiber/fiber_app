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
import 'package:fiber_app/src/app/theme/fonts/font_override.dart';
import 'package:fiber_app/src/app/theme/fonts/theme_font_family.dart';
import 'package:fiber_parity/parity.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// A style of text of a theme: its size, its weight, the height of its
/// lines and the space between its letters, and what changes on each
/// system of the family of the app.
///
/// Each theme library names it `ThemeFont`, with the systems of its family:
/// `android` and `ios` for a mobile app, `macos`, `windows` and `linux` for a
/// desktop app, none for a web app.
abstract base class FamilyFont with Parity {
  /// The size of the letters, in logical pixels.
  final double size;

  /// The weight of the letters, regular unless given.
  final FontWeight weight;

  /// The height of a line, as a multiple of [size], or the one of the font
  /// when null.
  final double? height;

  /// The space added between two letters, in logical pixels, none unless
  /// given.
  final double letterSpacing;

  /// The family of this style, or the one of the theme when null.
  final ThemeFontFamily? family;

  /// A style of text of [size] pixels.
  const FamilyFont({
    required this.size,
    this.weight = FontWeight.w400,
    this.height,
    this.letterSpacing = 0,
    this.family,
  });

  /// What this style changes on [platform], or null when it is the same.
  @internal
  FontOverride? overrideOn(FiberPlatform platform);

  /// The text style of this font on [platform], in its family or else in
  /// [fallback].
  @internal
  TextStyle styleOn({required FiberPlatform platform, required ThemeFontFamily fallback}) {
    final change = overrideOn(platform);
    return (change?.family ?? family ?? fallback).styled(
      TextStyle(
        fontSize: change?.size ?? size,
        fontWeight: change?.weight ?? weight,
        height: change?.height ?? height,
        letterSpacing: change?.letterSpacing ?? letterSpacing,
      ),
    );
  }

  @override
  void props(ParityProps props) => props
    ..value('size', size)
    ..value('weight', weight)
    ..value('height', height)
    ..value('letterSpacing', letterSpacing)
    ..value('family', family);
}
