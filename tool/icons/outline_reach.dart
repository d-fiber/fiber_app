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

/// How far the outline of a glyph reaches from the middle of the square an
/// `Icon` draws it in, worked out from the font file rather than from the
/// pixels of the system that runs the test.
library;

import 'dart:math' as math;

import 'font_outlines.dart';

/// How far, in pixels, the outline of [codePoint] in [font] reaches from
/// the middle of a square of [side] pixels, drawn the way an `Icon` draws
/// it, by a system that lays lines out as Apple does when [isApple].
///
/// An `Icon` writes its glyph at a font size of [side], on a line [side]
/// high whose leading is shared evenly above and below, centered across
/// the square by its advance. The ascent and the descent of that line come
/// from [FontOutlines.metricsOn]: a font may ask for the typographic metrics
/// of `OS/2`, which FreeType and DirectWrite follow and Core Text does not,
/// so the same glyph sits at another height on Linux than on a Mac.
///
/// ```dart
/// outlineReach(font: cupertino, codePoint: 0xf443, side: 256, isApple: true); // 106.5, the heart fill
/// ```
double outlineReach({required FontOutlines font, required int codePoint, required double side, required bool isApple}) {
  final glyph = font.glyphOf(codePoint);
  if (glyph == null) throw StateError('The font has no glyph for ${codePoint.toRadixString(16)}.');
  final ink = font.inkOf(glyph);
  if (ink == null) throw StateError('The glyph of ${codePoint.toRadixString(16)} has no outline.');
  final scale = side / font.unitsPerEm;
  final metrics = font.metricsOn(isApple: isApple);
  final baseline = metrics.ascent * scale + (side - (metrics.ascent + metrics.descent) * scale) / 2;
  final origin = (side - font.advanceOf(glyph) * scale) / 2;
  final middle = side / 2;
  return <double>[
    middle - (origin + ink.left * scale),
    origin + ink.right * scale - middle,
    middle - (baseline - ink.top * scale),
    baseline - ink.bottom * scale - middle,
  ].reduce(math.max);
}
