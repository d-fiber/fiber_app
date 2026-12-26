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

import 'dart:math' as math;

import 'package:fiber_app/src/values/geometry/edge.dart';
import 'package:fiber_app/src/values/shape/arrow.dart';
import 'package:fiber_app/src/values/shape/corner.dart';
import 'package:fiber_app/src/values/shape/corner_kind.dart';
import 'package:fiber_app/src/values/shape/material_shape_preset.dart';
import 'package:fiber_app/src/values/shape/shape_geometry.dart';
import 'package:fiber_app/src/values/shape/shape_operation.dart';
import 'package:fiber_app/src/values/shape/shape_path.dart';
import 'package:fiber_app/src/values/shape/svg_path_parser.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

part 'shapes/arrow_shape.dart';
part 'shapes/beveled_shape.dart';
part 'shapes/blob_shape.dart';
part 'shapes/circle_shape.dart';
part 'shapes/combined_shape.dart';
part 'shapes/concentric_shape.dart';
part 'shapes/continuous_shape.dart';
part 'shapes/corners_shape.dart';
part 'shapes/cut_shape.dart';
part 'shapes/flared_shape.dart';
part 'shapes/material_shape.dart';
part 'shapes/notch_shape.dart';
part 'shapes/oval_shape.dart';
part 'shapes/path_shape.dart';
part 'shapes/pill_shape.dart';
part 'shapes/polygon_shape.dart';
part 'shapes/rectangle_shape.dart';
part 'shapes/rounded_shape.dart';
part 'shapes/star_shape.dart';
part 'shapes/svg_path_shape.dart';

/// The outline of a widget, which its background, its border, its shadows,
/// its ripple and its focus ring all follow, and which cuts its content.
///
/// ```dart
/// RoundedShape(radius: BorderRadius.circular(Theme.radii.medium));
/// const PillShape();
/// ContinuousShape(radius: BorderRadius.circular(Theme.radii.large));
/// MaterialShape(MaterialShapePreset.cookie9Sided);
/// ```
///
/// Two shapes of the same kind blend their values when a state changes; two
/// shapes of different kinds morph from one outline to the other. The list
/// of kinds is closed: a new kind would be a new major version.
sealed class Shape with Parity {
  static const int _morphPoints = 96;

  /// A shape, for the kinds below.
  const Shape();

  /// The outline of the shape when it fills [rect], for content laid out in
  /// [textDirection].
  Path pathOf(Rect rect, {TextDirection? textDirection});

  /// The border of Flutter that draws this shape with [side]; Fiber uses it
  /// to clip, to test a touch and to draw the focus ring.
  OutlinedBorder toBorder([BorderSide side = BorderSide.none]) => _ShapeBorder(shape: this, side: side);

  /// The shape between [a] and [b] at [t], from 0, [a], to 1, [b].
  ///
  /// Two shapes of the same kind blend their values; any other pair morphs
  /// from one outline to the other.
  static Shape? lerp(Shape? a, Shape? b, double t) {
    if (a == null || b == null) return t < 0.5 ? a : b;
    if (a == b || t <= 0) return a;
    if (t >= 1) return b;
    final blended = _blend(a, b, t);
    return blended ??
        PathShape(
          path: _MorphPath(from: a, to: b, t: t),
        );
  }

  static Shape? _blend(Shape a, Shape b, double t) {
    if (a is RoundedShape && b is RoundedShape) {
      return RoundedShape(radius: BorderRadiusGeometry.lerp(a.radius, b.radius, t) ?? b.radius);
    }
    if (a is ContinuousShape && b is ContinuousShape) {
      return ContinuousShape(
        radius: BorderRadiusGeometry.lerp(a.radius, b.radius, t) ?? b.radius,
        smoothing: _lerpNullable(a.smoothing, b.smoothing, t),
      );
    }
    if (a is BeveledShape && b is BeveledShape) {
      return BeveledShape(cut: BorderRadiusGeometry.lerp(a.cut, b.cut, t) ?? b.cut);
    }
    if (a is CutShape && b is CutShape) {
      return CutShape(cut: BorderRadiusGeometry.lerp(a.cut, b.cut, t) ?? b.cut);
    }
    if (a is CircleShape && b is CircleShape) {
      return CircleShape(eccentricity: _lerpNullable(a.eccentricity, b.eccentricity, t));
    }
    if (a is ConcentricShape && b is ConcentricShape) {
      return ConcentricShape(minRadius: a.minRadius + (b.minRadius - a.minRadius) * t);
    }
    if (a is PolygonShape && b is PolygonShape && a.sides == b.sides) {
      return PolygonShape(
        sides: a.sides,
        rotationTurns: _lerpNullable(a.rotationTurns, b.rotationTurns, t),
        cornerRounding: _lerpNullable(a.cornerRounding, b.cornerRounding, t),
        squash: _lerpNullable(a.squash, b.squash, t),
        smoothing: _lerpNullable(a.smoothing, b.smoothing, t),
        perVertexRounding: t < 0.5 ? a.perVertexRounding : b.perVertexRounding,
      );
    }
    if (a is StarShape && b is StarShape && a.points == b.points) {
      return StarShape(
        points: a.points,
        innerRadiusRatio: _lerpNullable(a.innerRadiusRatio, b.innerRadiusRatio, t),
        rotationTurns: _lerpNullable(a.rotationTurns, b.rotationTurns, t),
        pointRounding: _lerpNullable(a.pointRounding, b.pointRounding, t),
        valleyRounding: _lerpNullable(a.valleyRounding, b.valleyRounding, t),
        squash: _lerpNullable(a.squash, b.squash, t),
        smoothing: _lerpNullable(a.smoothing, b.smoothing, t),
        perVertexRounding: t < 0.5 ? a.perVertexRounding : b.perVertexRounding,
      );
    }
    return null;
  }

  static double? _lerpNullable(double? a, double? b, double t) =>
      a == null && b == null ? null : (a ?? 0) + ((b ?? 0) - (a ?? 0)) * t;
}

/// The side of a box, once the reading direction is known.
enum _Side { top, bottom, left, right }

/// A corner of a rectangle, once the reading direction is known.
final class _Corner {
  final CornerKind kind;
  final double radius;
  final double smoothing;

  const _Corner({required this.kind, required this.radius, this.smoothing = 0});
}

/// The outline of [rect] with [corners], top left first, clockwise.
Path _cornersPath(Rect rect, List<_Corner> corners) {
  final points = <Offset>[rect.topLeft, rect.topRight, rect.bottomRight, rect.bottomLeft];
  const incoming = <Offset>[Offset(0, -1), Offset(1, 0), Offset(0, 1), Offset(-1, 0)];
  const outgoing = <Offset>[Offset(1, 0), Offset(0, 1), Offset(-1, 0), Offset(0, -1)];
  final limit = math.min(rect.width, rect.height) / 2;
  final path = Path();
  for (var index = 0; index < 4; index++) {
    final corner = corners[index];
    final point = points[index];
    final into = incoming[index];
    final out = outgoing[index];
    final radius = corner.radius.clamp(0.0, limit);
    final reach = corner.kind == CornerKind.squircle ? math.min(radius * (1 + corner.smoothing), limit) : radius;
    final start = point - into * reach;
    final end = point + out * reach;
    if (index == 0) {
      path.moveTo(start.dx, start.dy);
    } else {
      path.lineTo(start.dx, start.dy);
    }
    if (radius <= 0) continue;
    switch (corner.kind) {
      case CornerKind.square:
        path.lineTo(point.dx, point.dy);
      case CornerKind.round:
        path.arcToPoint(end, radius: Radius.circular(radius));
      case CornerKind.bevel:
        path.lineTo(end.dx, end.dy);
      case CornerKind.scoop:
        path.arcToPoint(end, radius: Radius.circular(radius), clockwise: false);
      case CornerKind.notch:
        final inner = point - into * reach + out * reach;
        path
          ..lineTo(inner.dx, inner.dy)
          ..lineTo(end.dx, end.dy);
      case CornerKind.squircle:
      case CornerKind.superellipse:
        final handle = corner.kind == CornerKind.squircle
            ? 0.55 + 0.25 * corner.smoothing.clamp(0.0, 1.0)
            : 0.55 + 0.45 * corner.smoothing.clamp(0.0, 1.0);
        final first = start + into * reach * handle;
        final second = end - out * reach * handle;
        path.cubicTo(first.dx, first.dy, second.dx, second.dy, end.dx, end.dy);
    }
  }
  return path..close();
}

/// The outline between two shapes of different kinds, morphed point by
/// point.
final class _MorphPath extends ShapePath {
  final Shape from;
  final Shape to;
  final double t;

  const _MorphPath({required this.from, required this.to, required this.t});

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) {
    final start = samplePath(from.pathOf(rect, textDirection: textDirection), count: Shape._morphPoints);
    final end = samplePath(to.pathOf(rect, textDirection: textDirection), count: Shape._morphPoints);
    return polygonPath(<Offset>[
      for (var index = 0; index < start.length; index++) Offset.lerp(start[index], end[index], t) ?? end[index],
    ]);
  }

  @override
  void props(ParityProps props) => props
    ..value('from', from)
    ..value('to', to)
    ..value('t', t);
}

/// The border of a shape Flutter has no border for: it draws the outline
/// the shape gives.
final class _ShapeBorder extends OutlinedBorder {
  final Shape shape;

  const _ShapeBorder({required this.shape, super.side});

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.all(math.max(side.strokeInset, 0));

  @override
  ShapeBorder scale(double t) => _ShapeBorder(shape: shape, side: side.scale(t));

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      shape.pathOf(rect.deflate(side.strokeInset), textDirection: textDirection);

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) => shape.pathOf(rect, textDirection: textDirection);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (side.style == BorderStyle.none || side.width == 0) return;
    canvas.drawPath(shape.pathOf(rect.inflate(side.strokeOffset / 2), textDirection: textDirection), side.toPaint());
  }

  @override
  OutlinedBorder copyWith({BorderSide? side}) => _ShapeBorder(shape: shape, side: side ?? this.side);

  @override
  bool operator ==(Object other) => other is _ShapeBorder && other.shape == shape && other.side == side;

  @override
  int get hashCode => Object.hash(shape, side);
}
