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

import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// A glyph of an icon font and the scale that makes it read at the size of
/// the other icons.
///
/// The glyphs of a set do not fill their box alike: a plus is a thin cross
/// in the middle of its square, a filled circle reaches its edges. Drawn at
/// the same size, the first looks smaller than the second, and two sets
/// differ even more. The [scale] grows each glyph until its ink touches the
/// edges of its square, so that every icon of a screen reads at one size,
/// whatever system draws it.
///
/// The catalogs of Fiber give every glyph with its measured scale; an app
/// writes one only for an icon of its own font:
///
/// ```dart
/// const IconGlyph(data: IconData(0xe001, fontFamily: 'BrandIcons'), scale: 1.2);
/// ```
final class IconGlyph with Parity {
  /// The glyph, in its font.
  final IconData data;

  /// How much the glyph grows, 1 for none: its ink then touches the edges
  /// of the square it is drawn in.
  final double scale;

  /// The glyph [data], grown by [scale].
  const IconGlyph({required this.data, required this.scale});

  @override
  void props(ParityProps props) => props
    ..value(name: 'data', value: data)
    ..value(name: 'scale', value: scale);
}
