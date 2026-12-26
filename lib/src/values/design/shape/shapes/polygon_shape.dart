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

/// A polygon with straight sides, such as a hexagon.
final class PolygonShape extends Shape {
  /// The number of sides, 3 or more.
  final int sides;

  /// The turn of the polygon, in turns clockwise; a point at the top when
  /// null.
  final double? rotationTurns;

  /// How round the corners are, from 0, sharp, to 1, fully round.
  final double? cornerRounding;

  /// How far the polygon stretches to the sides of the widget, from 0, as
  /// drawn, to 1, touching every side.
  final double? squash;

  /// How far each rounded corner flows into its sides, from 0 to 1.
  final double? smoothing;

  /// The rounding of each corner in turn, from the top, in place of
  /// [cornerRounding].
  final List<double>? perVertexRounding;

  /// A polygon of [sides] sides.
  const PolygonShape({
    required this.sides,
    this.rotationTurns,
    this.cornerRounding,
    this.squash,
    this.smoothing,
    this.perVertexRounding,
  }) : assert(sides >= 3, 'A polygon has 3 sides or more.');

  @override
  Path pathOf({required Rect rect, TextDirection? textDirection}) {
    if (smoothing == null && perVertexRounding == null) {
      return toBorder().getOuterPath(rect, textDirection: textDirection);
    }
    final vertices = fitVertices(
      vertices: regularVertices(count: sides, rotationTurns: rotationTurns ?? 0),
      rect: rect,
      squash: squash ?? 0,
    );
    return roundedPolygon(
      vertices: vertices,
      roundings: perVertexRounding ?? List<double>.filled(sides, cornerRounding ?? 0),
      smoothing: smoothing ?? 0,
    );
  }

  @override
  OutlinedBorder toBorder([BorderSide side = BorderSide.none]) => smoothing == null && perVertexRounding == null
      ? StarBorder.polygon(
          side: side,
          sides: sides.toDouble(),
          rotation: (rotationTurns ?? 0) * 360,
          pointRounding: cornerRounding ?? 0,
          squash: squash ?? 0,
        )
      : _ShapeBorder(shape: this, side: side);

  /// This shape with the values given changed; a function given sets its
  /// value, to null too.
  PolygonShape copyWith({
    int? sides,
    double? Function()? rotationTurns,
    double? Function()? cornerRounding,
    double? Function()? squash,
    double? Function()? smoothing,
    List<double>? Function()? perVertexRounding,
  }) => PolygonShape(
    sides: sides ?? this.sides,
    rotationTurns: rotationTurns == null ? this.rotationTurns : rotationTurns(),
    cornerRounding: cornerRounding == null ? this.cornerRounding : cornerRounding(),
    squash: squash == null ? this.squash : squash(),
    smoothing: smoothing == null ? this.smoothing : smoothing(),
    perVertexRounding: perVertexRounding == null ? this.perVertexRounding : perVertexRounding(),
  );

  @override
  Shape blendWith({required Shape other, required double t}) => switch (other) {
    final PolygonShape to when to.sides == sides => PolygonShape(
      sides: sides,
      rotationTurns: Shape._lerpNullable(a: rotationTurns, b: to.rotationTurns, t: t),
      cornerRounding: Shape._lerpNullable(a: cornerRounding, b: to.cornerRounding, t: t),
      squash: Shape._lerpNullable(a: squash, b: to.squash, t: t),
      smoothing: Shape._lerpNullable(a: smoothing, b: to.smoothing, t: t),
      perVertexRounding: t < 0.5 ? perVertexRounding : to.perVertexRounding,
    ),
    _ => super.blendWith(other: other, t: t),
  };

  @override
  void props(ParityProps props) => props
    ..value(name: 'sides', value: sides)
    ..value(name: 'rotationTurns', value: rotationTurns)
    ..value(name: 'cornerRounding', value: cornerRounding)
    ..value(name: 'squash', value: squash)
    ..value(name: 'smoothing', value: smoothing)
    ..value(name: 'perVertexRounding', value: perVertexRounding);
}
