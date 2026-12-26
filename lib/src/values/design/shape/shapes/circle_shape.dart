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

/// A circle, the largest that fits the widget, or an oval as wide as it
/// with [eccentricity].
final class CircleShape extends Shape {
  /// How far the circle stretches to the sides of the widget, from 0, a
  /// circle, to 1, an oval that touches every side; a circle when null.
  final double? eccentricity;

  /// A circle.
  const CircleShape({this.eccentricity});

  @override
  Path pathOf({required Rect rect, TextDirection? textDirection}) =>
      toBorder().getOuterPath(rect, textDirection: textDirection);

  @override
  OutlinedBorder toBorder([BorderSide side = BorderSide.none]) =>
      CircleBorder(side: side, eccentricity: eccentricity ?? 0);

  @override
  Shape blendWith({required Shape other, required double t}) => switch (other) {
    CircleShape(eccentricity: final to) => CircleShape(
      eccentricity: Shape._lerpNullable(a: eccentricity, b: to, t: t),
    ),
    _ => super.blendWith(other: other, t: t),
  };

  @override
  void props(ParityProps props) => props.value(name: 'eccentricity', value: eccentricity);
}
