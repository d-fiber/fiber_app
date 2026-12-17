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

import 'package:fiber_app/src/widgets/style/values/shape/fiber_corner_kind.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// One corner of a `FiberCornersShape`: its kind, its size and its smoothing.
///
/// ```dart
/// FiberCornersShape(
///   topStart: FiberCorner(kind: FiberCornerKind.round, radius: 16),
///   bottomEnd: FiberCorner(kind: FiberCornerKind.bevel, radius: 8),
/// );
/// ```
final class FiberCorner with Parity {
  /// The kind of the corner.
  final FiberCornerKind kind;

  /// How far the corner reaches along each side, in logical pixels.
  final double? radius;

  /// How smooth a squircle or a superellipse is, from 0 to 1.
  final double? smoothing;

  /// The values given, the others left unset.
  const FiberCorner({required this.kind, this.radius, this.smoothing});

  /// A sharp corner.
  static const FiberCorner square = FiberCorner(kind: FiberCornerKind.square);

  /// These values with those given changed; a function given sets its value, to null too.
  FiberCorner copyWith({FiberCornerKind? kind, double? Function()? radius, double? Function()? smoothing}) =>
      FiberCorner(
        kind: kind ?? this.kind,
        radius: radius == null ? this.radius : radius(),
        smoothing: smoothing == null ? this.smoothing : smoothing(),
      );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberCorner merge(FiberCorner? other) => other == null
      ? this
      : FiberCorner(kind: other.kind, radius: other.radius ?? radius, smoothing: other.smoothing ?? smoothing);

  @override
  void props(ParityProps props) => props
    ..value('kind', kind)
    ..value('radius', radius)
    ..value('smoothing', smoothing);
}
