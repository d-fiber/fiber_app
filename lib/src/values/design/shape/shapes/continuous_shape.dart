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

/// A rectangle with corners that flow into the sides with no break in the
/// curve: the squircle of the icons of Apple.
final class ContinuousShape extends Shape {
  /// The radius of each corner.
  final BorderRadiusGeometry radius;

  /// How far each curve stretches along its sides, from 0 to 1, as the
  /// corner smoothing of Figma; the curve of Apple when null.
  final double? smoothing;

  /// A squircle with corners of [radius].
  const ContinuousShape({required this.radius, this.smoothing});

  @override
  Path pathOf({required Rect rect, TextDirection? textDirection}) {
    final smoothing = this.smoothing;
    if (smoothing == null) return toBorder().getOuterPath(rect, textDirection: textDirection);
    final radii = radius.resolve(textDirection);
    return smoothRectangle(
      rect: rect,
      radii: <double>[radii.topLeft.x, radii.topRight.x, radii.bottomRight.x, radii.bottomLeft.x],
      smoothing: smoothing,
    );
  }

  @override
  OutlinedBorder toBorder([BorderSide side = BorderSide.none]) => smoothing == null
      ? RoundedSuperellipseBorder(side: side, borderRadius: radius)
      : _ShapeBorder(shape: this, side: side);

  /// This shape with the values given changed; a function given sets its
  /// value, to null too.
  ContinuousShape copyWith({BorderRadiusGeometry? radius, double? Function()? smoothing}) =>
      ContinuousShape(radius: radius ?? this.radius, smoothing: smoothing == null ? this.smoothing : smoothing());

  @override
  Shape blendWith({required Shape other, required double t}) => switch (other) {
    final ContinuousShape to => ContinuousShape(
      radius: BorderRadiusGeometry.lerp(radius, to.radius, t) ?? to.radius,
      smoothing: Shape._lerpNullable(a: smoothing, b: to.smoothing, t: t),
    ),
    _ => super.blendWith(other: other, t: t),
  };

  @override
  void props(ParityProps props) => props
    ..value(name: 'radius', value: radius)
    ..value(name: 'smoothing', value: smoothing);
}
