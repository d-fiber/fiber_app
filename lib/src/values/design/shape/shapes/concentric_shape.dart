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

part of '../shape.dart';

/// A rounded rectangle whose corners follow those of the shape around it:
/// the radius of the parent less the space between them, as the buttons of
/// a sheet that line up with the corners of the screen.
///
/// The widget that draws it gives the shape and the padding of its parent
/// through [within]; with no parent known, it is a rounded rectangle of
/// [minRadius].
final class ConcentricShape extends Shape {
  /// The smallest radius of a corner, kept when the parent is too tight.
  final double minRadius;

  /// A shape that follows the corners of its parent.
  const ConcentricShape(this.minRadius);

  /// The rounded rectangle inside a parent whose corners have [outer] radii,
  /// [inset] away from its edges.
  RoundedShape within({required BorderRadius outer, required EdgeInsets inset}) => RoundedShape(
    BorderRadius.only(
      topLeft: Radius.circular(math.max(minRadius, outer.topLeft.x - math.max(inset.left, inset.top))),
      topRight: Radius.circular(math.max(minRadius, outer.topRight.x - math.max(inset.right, inset.top))),
      bottomRight: Radius.circular(math.max(minRadius, outer.bottomRight.x - math.max(inset.right, inset.bottom))),
      bottomLeft: Radius.circular(math.max(minRadius, outer.bottomLeft.x - math.max(inset.left, inset.bottom))),
    ),
  );

  @override
  Path pathOf({required Rect rect, TextDirection? textDirection}) =>
      RoundedShape(BorderRadius.circular(minRadius)).pathOf(rect: rect, textDirection: textDirection);

  @override
  Shape blendWith({required Shape other, required double t}) => switch (other) {
    ConcentricShape(minRadius: final to) => ConcentricShape(minRadius + (to - minRadius) * t),
    _ => super.blendWith(other: other, t: t),
  };

  @override
  void props(ParityProps props) => props.value(name: 'minRadius', value: minRadius);
}
