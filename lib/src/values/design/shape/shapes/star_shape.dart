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

/// A star.
final class StarShape extends Shape {
  static const double _defaultInnerRadiusRatio = 0.4;

  /// The number of points, 2 or more.
  final int points;

  /// How deep the valleys between the points go, as a share of the outer
  /// radius, from 0 to 1; 0.4 when null.
  final double? innerRadiusRatio;

  /// The turn of the star, in turns clockwise; a point at the top when null.
  final double? rotationTurns;

  /// How round the points are, from 0, sharp, to 1, fully round.
  final double? pointRounding;

  /// How round the valleys are, from 0, sharp, to 1, fully round.
  final double? valleyRounding;

  /// How far the star stretches to the sides of the widget, from 0 to 1.
  final double? squash;

  /// How far each rounded corner flows into its sides, from 0 to 1.
  final double? smoothing;

  /// The rounding of each point and valley in turn, from the top point, in
  /// place of [pointRounding] and [valleyRounding].
  final List<double>? perVertexRounding;

  /// A star of [points] points.
  const StarShape({
    required this.points,
    this.innerRadiusRatio,
    this.rotationTurns,
    this.pointRounding,
    this.valleyRounding,
    this.squash,
    this.smoothing,
    this.perVertexRounding,
  }) : assert(points >= 2, 'A star has 2 points or more.');

  @override
  Path pathOf({required Rect rect, TextDirection? textDirection}) {
    if (smoothing == null && perVertexRounding == null) {
      return toBorder().getOuterPath(rect, textDirection: textDirection);
    }
    final vertices = fitVertices(
      vertices: regularVertices(
        count: points,
        rotationTurns: rotationTurns ?? 0,
        innerRadiusRatio: innerRadiusRatio ?? _defaultInnerRadiusRatio,
      ),
      rect: rect,
      squash: squash ?? 0,
    );
    final roundings =
        perVertexRounding ??
        <double>[
          for (var index = 0; index < points * 2; index++)
            if (index.isEven) pointRounding ?? 0 else valleyRounding ?? 0,
        ];
    return roundedPolygon(vertices: vertices, roundings: roundings, smoothing: smoothing ?? 0);
  }

  @override
  OutlinedBorder toBorder([BorderSide side = BorderSide.none]) => smoothing == null && perVertexRounding == null
      ? StarBorder(
          side: side,
          points: points.toDouble(),
          innerRadiusRatio: innerRadiusRatio ?? _defaultInnerRadiusRatio,
          rotation: (rotationTurns ?? 0) * 360,
          pointRounding: pointRounding ?? 0,
          valleyRounding: valleyRounding ?? 0,
          squash: squash ?? 0,
        )
      : _ShapeBorder(shape: this, side: side);

  /// This shape with the values given changed; a function given sets its
  /// value, to null too.
  StarShape copyWith({
    int? points,
    double? Function()? innerRadiusRatio,
    double? Function()? rotationTurns,
    double? Function()? pointRounding,
    double? Function()? valleyRounding,
    double? Function()? squash,
    double? Function()? smoothing,
    List<double>? Function()? perVertexRounding,
  }) => StarShape(
    points: points ?? this.points,
    innerRadiusRatio: innerRadiusRatio == null ? this.innerRadiusRatio : innerRadiusRatio(),
    rotationTurns: rotationTurns == null ? this.rotationTurns : rotationTurns(),
    pointRounding: pointRounding == null ? this.pointRounding : pointRounding(),
    valleyRounding: valleyRounding == null ? this.valleyRounding : valleyRounding(),
    squash: squash == null ? this.squash : squash(),
    smoothing: smoothing == null ? this.smoothing : smoothing(),
    perVertexRounding: perVertexRounding == null ? this.perVertexRounding : perVertexRounding(),
  );

  @override
  Shape blendWith({required Shape other, required double t}) => switch (other) {
    final StarShape to when to.points == points => StarShape(
      points: points,
      innerRadiusRatio: Shape._lerpNullable(a: innerRadiusRatio, b: to.innerRadiusRatio, t: t),
      rotationTurns: Shape._lerpNullable(a: rotationTurns, b: to.rotationTurns, t: t),
      pointRounding: Shape._lerpNullable(a: pointRounding, b: to.pointRounding, t: t),
      valleyRounding: Shape._lerpNullable(a: valleyRounding, b: to.valleyRounding, t: t),
      squash: Shape._lerpNullable(a: squash, b: to.squash, t: t),
      smoothing: Shape._lerpNullable(a: smoothing, b: to.smoothing, t: t),
      perVertexRounding: t < 0.5 ? perVertexRounding : to.perVertexRounding,
    ),
    _ => super.blendWith(other: other, t: t),
  };

  @override
  void props(ParityProps props) => props
    ..value(name: 'points', value: points)
    ..value(name: 'innerRadiusRatio', value: innerRadiusRatio)
    ..value(name: 'rotationTurns', value: rotationTurns)
    ..value(name: 'pointRounding', value: pointRounding)
    ..value(name: 'valleyRounding', value: valleyRounding)
    ..value(name: 'squash', value: squash)
    ..value(name: 'smoothing', value: smoothing)
    ..value(name: 'perVertexRounding', value: perVertexRounding);
}
