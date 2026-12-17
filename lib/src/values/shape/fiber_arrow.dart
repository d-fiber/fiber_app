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

/// The arrow of a tooltip, a popover or a menu, pointing at the widget it belongs to.
///
/// ```dart
/// FiberArrow(width: 12, height: 6, radius: 2);
/// ```
final class FiberArrow with Parity {
  /// The width of the base of the arrow, in logical pixels.
  final double? width;

  /// How far the arrow reaches out, in logical pixels.
  final double? height;

  /// How round the tip of the arrow is, in logical pixels.
  final double? radius;

  /// Where the arrow sits along its edge, from 0, the start, to 1, the end; toward the target when null.
  final double? position;

  /// Each value left unset unless given.
  const FiberArrow({this.width, this.height, this.radius, this.position});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberArrow copyWith({
    double? Function()? width,
    double? Function()? height,
    double? Function()? radius,
    double? Function()? position,
  }) => FiberArrow(
    width: width == null ? this.width : width(),
    height: height == null ? this.height : height(),
    radius: radius == null ? this.radius : radius(),
    position: position == null ? this.position : position(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberArrow merge(FiberArrow? other) => other == null
      ? this
      : FiberArrow(
          width: other.width ?? width,
          height: other.height ?? height,
          radius: other.radius ?? radius,
          position: other.position ?? position,
        );

  @override
  void props(ParityProps props) => props
    ..value('width', width)
    ..value('height', height)
    ..value('radius', radius)
    ..value('position', position);
}
