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

import 'package:fiber_app/src/values/design/stroke/stroke_side.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// The four sides of a border, each its own, written for the reading direction.
///
/// ```dart
/// StrokeSides.all(StrokeSide(fill: Fill.color(border), width: 1));
/// StrokeSides(bottom: StrokeSide(fill: Fill.color(separator), width: 1));
/// ```
///
/// Sides that differ are drawn on a rectangle or a rounded rectangle only; any other shape takes one side all around.
final class StrokeSides with Parity {
  /// The top side.
  final StrokeSide? top;

  /// The bottom side.
  final StrokeSide? bottom;

  /// The side the reading starts from: the left in English.
  final StrokeSide? start;

  /// The side the reading ends at: the right in English.
  final StrokeSide? end;

  /// Each value left unset unless given.
  const StrokeSides({this.top, this.bottom, this.start, this.end});

  /// [side] on all four sides.
  const StrokeSides.all(StrokeSide side) : top = side, bottom = side, start = side, end = side;

  /// [vertical] at the top and the bottom, [horizontal] at the start and the end.
  const StrokeSides.symmetric({StrokeSide? vertical, StrokeSide? horizontal})
    : top = vertical,
      bottom = vertical,
      start = horizontal,
      end = horizontal;

  /// Whether the four sides are the same.
  bool get isUniform => top == bottom && top == start && top == end;

  /// The sides between [a] and [b] at [t], from 0, [a], to 1, [b].
  factory StrokeSides.lerp({required StrokeSides a, required StrokeSides b, required double t}) => StrokeSides(
    top: StrokeSide.lerp(a: a.top, b: b.top, t: t),
    bottom: StrokeSide.lerp(a: a.bottom, b: b.bottom, t: t),
    start: StrokeSide.lerp(a: a.start, b: b.start, t: t),
    end: StrokeSide.lerp(a: a.end, b: b.end, t: t),
  );

  /// These values with those given changed; a function given sets its value, to null too.
  StrokeSides copyWith({
    StrokeSide? Function()? top,
    StrokeSide? Function()? bottom,
    StrokeSide? Function()? start,
    StrokeSide? Function()? end,
  }) => StrokeSides(
    top: top == null ? this.top : top(),
    bottom: bottom == null ? this.bottom : bottom(),
    start: start == null ? this.start : start(),
    end: end == null ? this.end : end(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  StrokeSides merge(StrokeSides? other) => other == null
      ? this
      : StrokeSides(
          top: other.top ?? top,
          bottom: other.bottom ?? bottom,
          start: other.start ?? start,
          end: other.end ?? end,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'top', value: top)
    ..value(name: 'bottom', value: bottom)
    ..value(name: 'start', value: start)
    ..value(name: 'end', value: end);
}
