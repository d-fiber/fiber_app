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

/// A move, in logical pixels or as a share of the size, that may follow the reading direction.
///
/// A directional offset moves toward the end of the reading: right in English, left in Arabic. A fractional one moves
/// by a share of the size of the widget, so that a slide by its own width works at any size:
///
/// ```dart
/// AdaptiveOffset(dx: 8, dy: 0, isDirectional: true);
/// AdaptiveOffset(dx: 1, dy: 0, isFractional: true);
/// ```
final class AdaptiveOffset with Parity {
  /// The move across: toward the right, or toward the end of the reading when directional.
  final double dx;

  /// The move down.
  final double dy;

  /// Whether the move is a share of the size, 1 being the whole width or height.
  final bool? isFractional;

  /// Whether the move across follows the reading direction.
  final bool? isDirectional;

  /// No move.
  static const AdaptiveOffset zero = AdaptiveOffset(dx: 0, dy: 0);

  /// The values given, the others left unset.
  const AdaptiveOffset({required this.dx, required this.dy, this.isFractional, this.isDirectional});

  /// The move in logical pixels, for a widget of [size] in [textDirection].
  Offset resolve({required Size size, required TextDirection textDirection}) {
    final isFractional = this.isFractional ?? false;
    final isFlipped = (isDirectional ?? false) && textDirection == TextDirection.rtl;
    final x = isFractional ? dx * size.width : dx;
    final y = isFractional ? dy * size.height : dy;
    return Offset(isFlipped ? -x : x, y);
  }

  /// The move between [a] and [b] at [t], from 0, [a], to 1, [b].
  factory AdaptiveOffset.lerp({required AdaptiveOffset a, required AdaptiveOffset b, required double t}) =>
      AdaptiveOffset(
        dx: a.dx + (b.dx - a.dx) * t,
        dy: a.dy + (b.dy - a.dy) * t,
        isFractional: t < 0.5 ? a.isFractional : b.isFractional,
        isDirectional: t < 0.5 ? a.isDirectional : b.isDirectional,
      );

  /// These values with those given changed; a function given sets its value, to null too.
  AdaptiveOffset copyWith({double? dx, double? dy, bool? Function()? isFractional, bool? Function()? isDirectional}) =>
      AdaptiveOffset(
        dx: dx ?? this.dx,
        dy: dy ?? this.dy,
        isFractional: isFractional == null ? this.isFractional : isFractional(),
        isDirectional: isDirectional == null ? this.isDirectional : isDirectional(),
      );

  /// These values, with each value [other] sets taking the place of the one here.
  AdaptiveOffset merge(AdaptiveOffset? other) => other == null
      ? this
      : AdaptiveOffset(
          dx: other.dx,
          dy: other.dy,
          isFractional: other.isFractional ?? isFractional,
          isDirectional: other.isDirectional ?? isDirectional,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'dx', value: dx)
    ..value(name: 'dy', value: dy)
    ..value(name: 'isFractional', value: isFractional)
    ..value(name: 'isDirectional', value: isDirectional);
}
