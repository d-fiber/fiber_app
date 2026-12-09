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

import 'package:fiber_app/src/app/theme/fonts/font_weights.dart';
import 'package:fiber_app/src/app/theme/fonts/theme_font_family.dart';
import 'package:fiber_parity/parity.dart';
import 'package:flutter/painting.dart';

/// What a style of text changes on one system, such as a body a little
/// smaller on Android than on iOS.
///
/// Every value is optional: the style keeps its own where none is given.
///
/// ```dart
/// const ThemeFont(size: 17, height: 22 / 17, android: FontOverride(size: 16, height: 24 / 16));
/// ```
final class FontOverride with Parity {
  /// The size of the letters on this system, in logical pixels.
  final double? size;

  /// The weight of the letters on this system.
  final FontWeight? weight;

  /// The height of a line on this system, as a multiple of the size.
  final double? height;

  /// The space added between two letters on this system, in logical pixels.
  final double? letterSpacing;

  /// The family of the style on this system.
  final ThemeFontFamily? family;

  /// A change of the style on one system: only the values given change.
  const FontOverride({this.size, this.weight, this.height, this.letterSpacing, this.family});

  /// This change, two weights heavier when it gives a weight.
  FontOverride get strong => FontOverride(
    size: size,
    weight: switch (weight) {
      final FontWeight weight => strongerWeight(weight),
      null => null,
    },
    height: height,
    letterSpacing: letterSpacing,
    family: family,
  );

  @override
  void props(ParityProps props) => props
    ..value('size', size)
    ..value('weight', weight)
    ..value('height', height)
    ..value('letterSpacing', letterSpacing)
    ..value('family', family);
}
