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

import 'package:fiber_app/src/widgets/style/box/border/fiber_border_image_repeat.dart';
import 'package:fiber_app/src/widgets/style/values/color/fiber_fill.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// An image or a gradient cut into nine pieces and laid along the edges of a widget, as `border-image` of CSS.
///
/// The corners keep their size; the edges stretch or repeat along the sides:
///
/// ```dart
/// FiberBorderImage(source: FiberFill.image(frame), slice: EdgeInsets.all(12), repeat: FiberBorderImageRepeat.round);
/// ```
final class FiberBorderImage with Parity {
  /// What is cut into pieces: an image or a gradient.
  final FiberFill source;

  /// How far from each edge of the source the cuts fall, in pixels of the source.
  final EdgeInsets? slice;

  /// How wide the border is on each side, the width of the slices when null.
  final EdgeInsetsGeometry? width;

  /// How far the border reaches past the edges of the widget.
  final EdgeInsetsGeometry? outset;

  /// How the edges fill the sides, stretched when null.
  final FiberBorderImageRepeat? repeat;

  /// The values given, the others left unset.
  const FiberBorderImage({required this.source, this.slice, this.width, this.outset, this.repeat});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberBorderImage copyWith({
    FiberFill? source,
    EdgeInsets? Function()? slice,
    EdgeInsetsGeometry? Function()? width,
    EdgeInsetsGeometry? Function()? outset,
    FiberBorderImageRepeat? Function()? repeat,
  }) => FiberBorderImage(
    source: source ?? this.source,
    slice: slice == null ? this.slice : slice(),
    width: width == null ? this.width : width(),
    outset: outset == null ? this.outset : outset(),
    repeat: repeat == null ? this.repeat : repeat(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberBorderImage merge(FiberBorderImage? other) => other == null
      ? this
      : FiberBorderImage(
          source: other.source,
          slice: other.slice ?? slice,
          width: other.width ?? width,
          outset: other.outset ?? outset,
          repeat: other.repeat ?? repeat,
        );

  @override
  void props(ParityProps props) => props
    ..value('source', source)
    ..value('slice', slice)
    ..value('width', width)
    ..value('outset', outset)
    ..value('repeat', repeat);
}
