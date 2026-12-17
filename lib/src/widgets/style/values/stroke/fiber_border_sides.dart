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

import 'package:fiber_app/src/widgets/style/values/stroke/fiber_border_side.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// The four sides of a border, each its own, written for the reading direction.
///
/// ```dart
/// FiberBorderSides.all(FiberBorderSide(fill: FiberFill.color(border), width: 1));
/// FiberBorderSides(bottom: FiberBorderSide(fill: FiberFill.color(separator), width: 1));
/// ```
///
/// Sides that differ are drawn on a rectangle or a rounded rectangle only; any other shape takes one side all around.
final class FiberBorderSides with Parity {
  /// The top side.
  final FiberBorderSide? top;

  /// The bottom side.
  final FiberBorderSide? bottom;

  /// The side the reading starts from: the left in English.
  final FiberBorderSide? start;

  /// The side the reading ends at: the right in English.
  final FiberBorderSide? end;

  /// Each value left unset unless given.
  const FiberBorderSides({this.top, this.bottom, this.start, this.end});

  /// [side] on all four sides.
  const FiberBorderSides.all(FiberBorderSide side) : top = side, bottom = side, start = side, end = side;

  /// [vertical] at the top and the bottom, [horizontal] at the start and the end.
  const FiberBorderSides.symmetric({FiberBorderSide? vertical, FiberBorderSide? horizontal})
    : top = vertical,
      bottom = vertical,
      start = horizontal,
      end = horizontal;

  /// Whether the four sides are the same.
  bool get isUniform => top == bottom && top == start && top == end;

  /// The sides between [a] and [b] at [t], from 0, [a], to 1, [b].
  factory FiberBorderSides.lerp(FiberBorderSides a, FiberBorderSides b, double t) => FiberBorderSides(
    top: FiberBorderSide.lerp(a.top, b.top, t),
    bottom: FiberBorderSide.lerp(a.bottom, b.bottom, t),
    start: FiberBorderSide.lerp(a.start, b.start, t),
    end: FiberBorderSide.lerp(a.end, b.end, t),
  );

  /// These values with those given changed; a function given sets its value, to null too.
  FiberBorderSides copyWith({
    FiberBorderSide? Function()? top,
    FiberBorderSide? Function()? bottom,
    FiberBorderSide? Function()? start,
    FiberBorderSide? Function()? end,
  }) => FiberBorderSides(
    top: top == null ? this.top : top(),
    bottom: bottom == null ? this.bottom : bottom(),
    start: start == null ? this.start : start(),
    end: end == null ? this.end : end(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberBorderSides merge(FiberBorderSides? other) => other == null
      ? this
      : FiberBorderSides(
          top: other.top ?? top,
          bottom: other.bottom ?? bottom,
          start: other.start ?? start,
          end: other.end ?? end,
        );

  @override
  void props(ParityProps props) => props
    ..value('top', top)
    ..value('bottom', bottom)
    ..value('start', start)
    ..value('end', end);
}
