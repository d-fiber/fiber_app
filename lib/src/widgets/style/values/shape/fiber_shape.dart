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

import 'package:fiber_app/src/widgets/style/values/geometry/fiber_edge.dart';
import 'package:fiber_app/src/widgets/style/values/shape/fiber_arrow.dart';
import 'package:fiber_app/src/widgets/style/values/shape/fiber_corner.dart';
import 'package:fiber_app/src/widgets/style/values/shape/fiber_corner_kind.dart';
import 'package:fiber_app/src/widgets/style/values/shape/fiber_material_shape_preset.dart';
import 'package:fiber_app/src/widgets/style/values/shape/fiber_shape_operation.dart';
import 'package:fiber_app/src/widgets/style/values/shape/fiber_shape_path.dart';
import 'package:fiber_app/src/widgets/style/values/shape/shape_geometry.dart';
import 'package:fiber_app/src/widgets/style/values/shape/svg_path_parser.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The outline of a widget, which its background, its border, its shadows,
/// its ripple and its focus ring all follow, and which cuts its content.
///
/// ```dart
/// FiberRoundedShape(radius: BorderRadius.circular(Theme.radii.medium));
/// const FiberPillShape();
/// FiberContinuousShape(radius: BorderRadius.circular(Theme.radii.large));
/// FiberMaterialShape(FiberMaterialShapePreset.cookie9Sided);
/// ```
///
/// Two shapes of the same kind blend their values when a state changes; two
/// shapes of different kinds morph from one outline to the other. The list
/// of kinds is closed: a new kind would be a new major version.
sealed class FiberShape with Parity {
  static const int _morphPoints = 96;

  /// A shape, for the kinds below.
  const FiberShape();

  /// The outline of the shape when it fills [rect], for content laid out in
  /// [textDirection].
  Path pathOf(Rect rect, {TextDirection? textDirection});

  /// The border of Flutter that draws this shape with [side]; Fiber uses it
  /// to clip, to test a touch and to draw the focus ring.
  OutlinedBorder toBorder([BorderSide side = BorderSide.none]) => _FiberShapeBorder(shape: this, side: side);

  /// The shape between [a] and [b] at [t], from 0, [a], to 1, [b].
  ///
  /// Two shapes of the same kind blend their values; any other pair morphs
  /// from one outline to the other.
  static FiberShape? lerp(FiberShape? a, FiberShape? b, double t) {
    if (a == null || b == null) return t < 0.5 ? a : b;
    if (a == b || t <= 0) return a;
    if (t >= 1) return b;
    final blended = _blend(a, b, t);
    return blended ??
        FiberPathShape(
          path: _MorphPath(from: a, to: b, t: t),
        );
  }

  static FiberShape? _blend(FiberShape a, FiberShape b, double t) {
    if (a is FiberRoundedShape && b is FiberRoundedShape) {
      return FiberRoundedShape(radius: BorderRadiusGeometry.lerp(a.radius, b.radius, t) ?? b.radius);
    }
    if (a is FiberContinuousShape && b is FiberContinuousShape) {
      return FiberContinuousShape(
        radius: BorderRadiusGeometry.lerp(a.radius, b.radius, t) ?? b.radius,
        smoothing: _lerpNullable(a.smoothing, b.smoothing, t),
      );
    }
    if (a is FiberBeveledShape && b is FiberBeveledShape) {
      return FiberBeveledShape(cut: BorderRadiusGeometry.lerp(a.cut, b.cut, t) ?? b.cut);
    }
    if (a is FiberCutShape && b is FiberCutShape) {
      return FiberCutShape(cut: BorderRadiusGeometry.lerp(a.cut, b.cut, t) ?? b.cut);
    }
    if (a is FiberCircleShape && b is FiberCircleShape) {
      return FiberCircleShape(eccentricity: _lerpNullable(a.eccentricity, b.eccentricity, t));
    }
    if (a is FiberConcentricShape && b is FiberConcentricShape) {
      return FiberConcentricShape(minRadius: a.minRadius + (b.minRadius - a.minRadius) * t);
    }
    if (a is FiberPolygonShape && b is FiberPolygonShape && a.sides == b.sides) {
      return FiberPolygonShape(
        sides: a.sides,
        rotationTurns: _lerpNullable(a.rotationTurns, b.rotationTurns, t),
        cornerRounding: _lerpNullable(a.cornerRounding, b.cornerRounding, t),
        squash: _lerpNullable(a.squash, b.squash, t),
        smoothing: _lerpNullable(a.smoothing, b.smoothing, t),
        perVertexRounding: t < 0.5 ? a.perVertexRounding : b.perVertexRounding,
      );
    }
    if (a is FiberStarShape && b is FiberStarShape && a.points == b.points) {
      return FiberStarShape(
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

/// A rectangle with square corners.
final class FiberRectangleShape extends FiberShape {
  /// A rectangle.
  const FiberRectangleShape();

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) => Path()..addRect(rect);

  @override
  OutlinedBorder toBorder([BorderSide side = BorderSide.none]) => RoundedRectangleBorder(side: side);

  @override
  void props(ParityProps props) {}
}

/// A rectangle with corners rounded by circular arcs, each corner its own.
final class FiberRoundedShape extends FiberShape {
  /// The radius of each corner; `BorderRadiusDirectional` follows the
  /// reading direction.
  final BorderRadiusGeometry radius;

  /// A rectangle with corners of [radius].
  const FiberRoundedShape({required this.radius});

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) => toBorder().getOuterPath(rect, textDirection: textDirection);

  @override
  OutlinedBorder toBorder([BorderSide side = BorderSide.none]) =>
      RoundedRectangleBorder(side: side, borderRadius: radius);

  @override
  void props(ParityProps props) => props.value('radius', radius);
}

/// A rectangle with corners that flow into the sides with no break in the
/// curve: the squircle of the icons of Apple.
final class FiberContinuousShape extends FiberShape {
  /// The radius of each corner.
  final BorderRadiusGeometry radius;

  /// How far each curve stretches along its sides, from 0 to 1, as the
  /// corner smoothing of Figma; the curve of Apple when null.
  final double? smoothing;

  /// A squircle with corners of [radius].
  const FiberContinuousShape({required this.radius, this.smoothing});

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) {
    final smoothing = this.smoothing;
    if (smoothing == null) return toBorder().getOuterPath(rect, textDirection: textDirection);
    final radii = radius.resolve(textDirection);
    return smoothRectangle(
      rect,
      radii: <double>[radii.topLeft.x, radii.topRight.x, radii.bottomRight.x, radii.bottomLeft.x],
      smoothing: smoothing,
    );
  }

  @override
  OutlinedBorder toBorder([BorderSide side = BorderSide.none]) => smoothing == null
      ? RoundedSuperellipseBorder(side: side, borderRadius: radius)
      : _FiberShapeBorder(shape: this, side: side);

  /// This shape with the values given changed; a function given sets its
  /// value, to null too.
  FiberContinuousShape copyWith({BorderRadiusGeometry? radius, double? Function()? smoothing}) =>
      FiberContinuousShape(radius: radius ?? this.radius, smoothing: smoothing == null ? this.smoothing : smoothing());

  @override
  void props(ParityProps props) => props
    ..value('radius', radius)
    ..value('smoothing', smoothing);
}

/// A pill, also called a stadium: the short sides fully round, whatever
/// the size.
final class FiberPillShape extends FiberShape {
  /// A pill.
  const FiberPillShape();

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) => toBorder().getOuterPath(rect, textDirection: textDirection);

  @override
  OutlinedBorder toBorder([BorderSide side = BorderSide.none]) => StadiumBorder(side: side);

  @override
  void props(ParityProps props) {}
}

/// A circle, the largest that fits the widget, or an oval as wide as it
/// with [eccentricity].
final class FiberCircleShape extends FiberShape {
  /// How far the circle stretches to the sides of the widget, from 0, a
  /// circle, to 1, an oval that touches every side; a circle when null.
  final double? eccentricity;

  /// A circle.
  const FiberCircleShape({this.eccentricity});

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) => toBorder().getOuterPath(rect, textDirection: textDirection);

  @override
  OutlinedBorder toBorder([BorderSide side = BorderSide.none]) =>
      CircleBorder(side: side, eccentricity: eccentricity ?? 0);

  @override
  void props(ParityProps props) => props.value('eccentricity', eccentricity);
}

/// An oval that touches every side of the widget.
final class FiberOvalShape extends FiberShape {
  /// An oval.
  const FiberOvalShape();

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) => Path()..addOval(rect);

  @override
  OutlinedBorder toBorder([BorderSide side = BorderSide.none]) => OvalBorder(side: side);

  @override
  void props(ParityProps props) {}
}

/// A rectangle with each corner cut by a straight line.
final class FiberBeveledShape extends FiberShape {
  /// How far each cut reaches along the two sides of its corner.
  final BorderRadiusGeometry cut;

  /// A rectangle with corners cut by [cut].
  const FiberBeveledShape({required this.cut});

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) => toBorder().getOuterPath(rect, textDirection: textDirection);

  @override
  OutlinedBorder toBorder([BorderSide side = BorderSide.none]) => BeveledRectangleBorder(side: side, borderRadius: cut);

  @override
  void props(ParityProps props) => props.value('cut', cut);
}

/// A rectangle with each corner scooped out by an arc turned inward, as a
/// ticket.
final class FiberCutShape extends FiberShape {
  /// The radius of the arc of each corner.
  final BorderRadiusGeometry cut;

  /// A rectangle with corners scooped by [cut].
  const FiberCutShape({required this.cut});

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) {
    final radius = cut.resolve(textDirection);
    return _cornersPath(rect, <_Corner>[
      _Corner(kind: FiberCornerKind.scoop, radius: radius.topLeft.x),
      _Corner(kind: FiberCornerKind.scoop, radius: radius.topRight.x),
      _Corner(kind: FiberCornerKind.scoop, radius: radius.bottomRight.x),
      _Corner(kind: FiberCornerKind.scoop, radius: radius.bottomLeft.x),
    ]);
  }

  @override
  void props(ParityProps props) => props.value('cut', cut);
}

/// A polygon with straight sides, such as a hexagon.
final class FiberPolygonShape extends FiberShape {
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
  const FiberPolygonShape({
    required this.sides,
    this.rotationTurns,
    this.cornerRounding,
    this.squash,
    this.smoothing,
    this.perVertexRounding,
  }) : assert(sides >= 3, 'A polygon has 3 sides or more.');

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) {
    if (smoothing == null && perVertexRounding == null) {
      return toBorder().getOuterPath(rect, textDirection: textDirection);
    }
    final vertices = fitVertices(
      regularVertices(count: sides, rotationTurns: rotationTurns ?? 0),
      rect,
      squash: squash ?? 0,
    );
    return roundedPolygon(
      vertices,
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
      : _FiberShapeBorder(shape: this, side: side);

  /// This shape with the values given changed; a function given sets its
  /// value, to null too.
  FiberPolygonShape copyWith({
    int? sides,
    double? Function()? rotationTurns,
    double? Function()? cornerRounding,
    double? Function()? squash,
    double? Function()? smoothing,
    List<double>? Function()? perVertexRounding,
  }) => FiberPolygonShape(
    sides: sides ?? this.sides,
    rotationTurns: rotationTurns == null ? this.rotationTurns : rotationTurns(),
    cornerRounding: cornerRounding == null ? this.cornerRounding : cornerRounding(),
    squash: squash == null ? this.squash : squash(),
    smoothing: smoothing == null ? this.smoothing : smoothing(),
    perVertexRounding: perVertexRounding == null ? this.perVertexRounding : perVertexRounding(),
  );

  @override
  void props(ParityProps props) => props
    ..value('sides', sides)
    ..value('rotationTurns', rotationTurns)
    ..value('cornerRounding', cornerRounding)
    ..value('squash', squash)
    ..value('smoothing', smoothing)
    ..value('perVertexRounding', perVertexRounding);
}

/// A star.
final class FiberStarShape extends FiberShape {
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
  const FiberStarShape({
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
  Path pathOf(Rect rect, {TextDirection? textDirection}) {
    if (smoothing == null && perVertexRounding == null) {
      return toBorder().getOuterPath(rect, textDirection: textDirection);
    }
    final vertices = fitVertices(
      regularVertices(
        count: points,
        rotationTurns: rotationTurns ?? 0,
        innerRadiusRatio: innerRadiusRatio ?? _defaultInnerRadiusRatio,
      ),
      rect,
      squash: squash ?? 0,
    );
    final roundings =
        perVertexRounding ??
        <double>[
          for (var index = 0; index < points * 2; index++)
            if (index.isEven) pointRounding ?? 0 else valleyRounding ?? 0,
        ];
    return roundedPolygon(vertices, roundings: roundings, smoothing: smoothing ?? 0);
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
      : _FiberShapeBorder(shape: this, side: side);

  /// This shape with the values given changed; a function given sets its
  /// value, to null too.
  FiberStarShape copyWith({
    int? points,
    double? Function()? innerRadiusRatio,
    double? Function()? rotationTurns,
    double? Function()? pointRounding,
    double? Function()? valleyRounding,
    double? Function()? squash,
    double? Function()? smoothing,
    List<double>? Function()? perVertexRounding,
  }) => FiberStarShape(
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
  void props(ParityProps props) => props
    ..value('points', points)
    ..value('innerRadiusRatio', innerRadiusRatio)
    ..value('rotationTurns', rotationTurns)
    ..value('pointRounding', pointRounding)
    ..value('valleyRounding', valleyRounding)
    ..value('squash', squash)
    ..value('smoothing', smoothing)
    ..value('perVertexRounding', perVertexRounding);
}

/// An outline the app draws itself, in code; forge shows it and cannot edit
/// it.
final class FiberPathShape extends FiberShape {
  /// The outline.
  final FiberShapePath path;

  /// The shape of [path].
  const FiberPathShape({required this.path});

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) => path.pathOf(rect, textDirection: textDirection);

  @override
  void props(ParityProps props) => props.value('path', path);
}

/// A rectangle with each corner of its own kind: round, squircle, bevel,
/// scoop, notch, superellipse or square, as `corner-shape` of CSS.
final class FiberCornersShape extends FiberShape {
  /// The corner at the top, on the side the reading starts from.
  final FiberCorner? topStart;

  /// The corner at the top, on the side the reading ends at.
  final FiberCorner? topEnd;

  /// The corner at the bottom, on the side the reading starts from.
  final FiberCorner? bottomStart;

  /// The corner at the bottom, on the side the reading ends at.
  final FiberCorner? bottomEnd;

  /// A rectangle with these corners; a corner left null is square.
  const FiberCornersShape({this.topStart, this.topEnd, this.bottomStart, this.bottomEnd});

  /// [corner] at all four corners.
  const FiberCornersShape.all(FiberCorner corner)
    : topStart = corner,
      topEnd = corner,
      bottomStart = corner,
      bottomEnd = corner;

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) {
    final isRtl = textDirection == TextDirection.rtl;
    final topLeft = isRtl ? topEnd : topStart;
    final topRight = isRtl ? topStart : topEnd;
    final bottomRight = isRtl ? bottomStart : bottomEnd;
    final bottomLeft = isRtl ? bottomEnd : bottomStart;
    return _cornersPath(rect, <_Corner>[
      for (final corner in <FiberCorner?>[topLeft, topRight, bottomRight, bottomLeft])
        _Corner(
          kind: corner?.kind ?? FiberCornerKind.square,
          radius: corner?.radius ?? 0,
          smoothing: corner?.smoothing ?? 0,
        ),
    ]);
  }

  /// This shape with the corners given changed; a function given sets its
  /// corner, to null too.
  FiberCornersShape copyWith({
    FiberCorner? Function()? topStart,
    FiberCorner? Function()? topEnd,
    FiberCorner? Function()? bottomStart,
    FiberCorner? Function()? bottomEnd,
  }) => FiberCornersShape(
    topStart: topStart == null ? this.topStart : topStart(),
    topEnd: topEnd == null ? this.topEnd : topEnd(),
    bottomStart: bottomStart == null ? this.bottomStart : bottomStart(),
    bottomEnd: bottomEnd == null ? this.bottomEnd : bottomEnd(),
  );

  @override
  void props(ParityProps props) => props
    ..value('topStart', topStart)
    ..value('topEnd', topEnd)
    ..value('bottomStart', bottomStart)
    ..value('bottomEnd', bottomEnd);
}

/// A rounded rectangle whose corners follow those of the shape around it:
/// the radius of the parent less the space between them, as the buttons of
/// a sheet that line up with the corners of the screen.
///
/// The widget that draws it gives the shape and the padding of its parent
/// through [within]; with no parent known, it is a rounded rectangle of
/// [minRadius].
final class FiberConcentricShape extends FiberShape {
  /// The smallest radius of a corner, kept when the parent is too tight.
  final double minRadius;

  /// A shape that follows the corners of its parent.
  const FiberConcentricShape({required this.minRadius});

  /// The rounded rectangle inside a parent whose corners have [outer] radii,
  /// [inset] away from its edges.
  FiberRoundedShape within({required BorderRadius outer, required EdgeInsets inset}) => FiberRoundedShape(
    radius: BorderRadius.only(
      topLeft: Radius.circular(math.max(minRadius, outer.topLeft.x - math.max(inset.left, inset.top))),
      topRight: Radius.circular(math.max(minRadius, outer.topRight.x - math.max(inset.right, inset.top))),
      bottomRight: Radius.circular(math.max(minRadius, outer.bottomRight.x - math.max(inset.right, inset.bottom))),
      bottomLeft: Radius.circular(math.max(minRadius, outer.bottomLeft.x - math.max(inset.left, inset.bottom))),
    ),
  );

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) =>
      FiberRoundedShape(radius: BorderRadius.circular(minRadius)).pathOf(rect, textDirection: textDirection);

  @override
  void props(ParityProps props) => props.value('minRadius', minRadius);
}

/// A rounded rectangle with an arrow on one edge, as a tooltip or a bubble
/// of a chat.
final class FiberArrowShape extends FiberShape {
  /// The edge the arrow points out of.
  final FiberEdge edge;

  /// The size, the tip and the place of the arrow; 12 wide and 6 high,
  /// centered, when null.
  final FiberArrow? arrow;

  /// The radius of the corners of the body.
  final double? radius;

  /// A body with an arrow out of [edge].
  const FiberArrowShape({required this.edge, this.arrow, this.radius});

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) {
    final arrow = this.arrow;
    final height = arrow?.height ?? 6;
    final width = arrow?.width ?? 12;
    final isRtl = textDirection == TextDirection.rtl;
    final position = arrow?.position ?? 0.5;
    final side = switch (edge) {
      FiberEdge.top => _Side.top,
      FiberEdge.bottom => _Side.bottom,
      FiberEdge.start => isRtl ? _Side.right : _Side.left,
      FiberEdge.end => isRtl ? _Side.left : _Side.right,
    };
    final body = switch (side) {
      _Side.top => Rect.fromLTRB(rect.left, rect.top + height, rect.right, rect.bottom),
      _Side.bottom => Rect.fromLTRB(rect.left, rect.top, rect.right, rect.bottom - height),
      _Side.left => Rect.fromLTRB(rect.left + height, rect.top, rect.right, rect.bottom),
      _Side.right => Rect.fromLTRB(rect.left, rect.top, rect.right - height, rect.bottom),
    };
    final along = side == _Side.top || side == _Side.bottom
        ? body.left + body.width * (isRtl ? 1 - position : position)
        : body.top + body.height * position;
    final triangle = switch (side) {
      _Side.top => <Offset>[
        Offset(along - width / 2, body.top),
        Offset(along, rect.top),
        Offset(along + width / 2, body.top),
      ],
      _Side.bottom => <Offset>[
        Offset(along + width / 2, body.bottom),
        Offset(along, rect.bottom),
        Offset(along - width / 2, body.bottom),
      ],
      _Side.left => <Offset>[
        Offset(body.left, along + width / 2),
        Offset(rect.left, along),
        Offset(body.left, along - width / 2),
      ],
      _Side.right => <Offset>[
        Offset(body.right, along - width / 2),
        Offset(rect.right, along),
        Offset(body.right, along + width / 2),
      ],
    };
    final tipRadius = arrow?.radius ?? 0;
    final tipRounding = tipRadius <= 0 ? 0.0 : math.min(1, tipRadius / (width / 2)).toDouble();
    final bodyPath = Path()..addRRect(RRect.fromRectAndRadius(body, Radius.circular(radius ?? 0)));
    return Path.combine(
      PathOperation.union,
      bodyPath,
      roundedPolygon(triangle, roundings: <double>[0, tipRounding, 0]),
    );
  }

  /// This shape with the values given changed; a function given sets its
  /// value, to null too.
  FiberArrowShape copyWith({FiberEdge? edge, FiberArrow? Function()? arrow, double? Function()? radius}) =>
      FiberArrowShape(
        edge: edge ?? this.edge,
        arrow: arrow == null ? this.arrow : arrow(),
        radius: radius == null ? this.radius : radius(),
      );

  @override
  void props(ParityProps props) => props
    ..value('edge', edge)
    ..value('arrow', arrow)
    ..value('radius', radius);
}

/// A shape with a notch cut out for another one, as a bottom bar around its
/// floating button.
final class FiberNotchedShape extends FiberShape {
  /// The shape the notch is cut into.
  final FiberShape host;

  /// The shape the notch makes room for.
  final FiberShape guest;

  /// The size of the guest, a square as high as the host when null.
  final Size? guestSize;

  /// Where the guest sits on the host, at the top center when null.
  final AlignmentGeometry? guestAlignment;

  /// The space between the guest and the edge of the notch, in logical
  /// pixels.
  final double? margin;

  /// [host] with a notch for [guest].
  const FiberNotchedShape({required this.host, required this.guest, this.guestSize, this.guestAlignment, this.margin});

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) {
    final size = guestSize ?? Size.square(rect.height);
    final center = (guestAlignment ?? Alignment.topCenter).resolve(textDirection).withinRect(rect);
    final guestRect = Rect.fromCenter(center: center, width: size.width, height: size.height).inflate(margin ?? 0);
    return Path.combine(
      PathOperation.difference,
      host.pathOf(rect, textDirection: textDirection),
      guest.pathOf(guestRect, textDirection: textDirection),
    );
  }

  /// This shape with the values given changed; a function given sets its
  /// value, to null too.
  FiberNotchedShape copyWith({
    FiberShape? host,
    FiberShape? guest,
    Size? Function()? guestSize,
    AlignmentGeometry? Function()? guestAlignment,
    double? Function()? margin,
  }) => FiberNotchedShape(
    host: host ?? this.host,
    guest: guest ?? this.guest,
    guestSize: guestSize == null ? this.guestSize : guestSize(),
    guestAlignment: guestAlignment == null ? this.guestAlignment : guestAlignment(),
    margin: margin == null ? this.margin : margin(),
  );

  @override
  void props(ParityProps props) => props
    ..value('host', host)
    ..value('guest', guest)
    ..value('guestSize', guestSize)
    ..value('guestAlignment', guestAlignment)
    ..value('margin', margin);
}

/// A tab whose foot flares out into the bar under it with two concave
/// corners, as the tabs of a browser or of a folder.
final class FiberFlaredShape extends FiberShape {
  /// The edge that flares into the bar, the bottom when null.
  final FiberEdge? edge;

  /// The radius of the two corners away from the flare.
  final double? radius;

  /// The radius of the two concave flares.
  final double? flareRadius;

  /// A tab that flares at [edge].
  const FiberFlaredShape({this.edge, this.radius, this.flareRadius});

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) {
    final edge = this.edge ?? FiberEdge.bottom;
    final isRtl = textDirection == TextDirection.rtl;
    final turns = switch (edge) {
      FiberEdge.bottom => 0,
      FiberEdge.top => 2,
      FiberEdge.start => isRtl ? 3 : 1,
      FiberEdge.end => isRtl ? 1 : 3,
    };
    final isTurned = turns.isOdd;
    final frame = Rect.fromLTWH(0, 0, isTurned ? rect.height : rect.width, isTurned ? rect.width : rect.height);
    final flare = math.min(flareRadius ?? 0, math.min(frame.width / 4, frame.height / 2));
    final corner = math.min(radius ?? 0, math.min((frame.width - 2 * flare) / 2, frame.height - flare));
    final left = frame.left + flare;
    final right = frame.right - flare;
    final path = Path()
      ..moveTo(frame.left, frame.bottom)
      ..arcToPoint(Offset(left, frame.bottom - flare), radius: Radius.circular(flare), clockwise: false)
      ..lineTo(left, frame.top + corner)
      ..arcToPoint(Offset(left + corner, frame.top), radius: Radius.circular(corner))
      ..lineTo(right - corner, frame.top)
      ..arcToPoint(Offset(right, frame.top + corner), radius: Radius.circular(corner))
      ..lineTo(right, frame.bottom - flare)
      ..arcToPoint(Offset(frame.right, frame.bottom), radius: Radius.circular(flare), clockwise: false)
      ..close();
    final matrix = Matrix4.identity()
      ..translateByDouble(rect.center.dx, rect.center.dy, 0, 1)
      ..rotateZ(turns * math.pi / 2)
      ..translateByDouble(-frame.center.dx, -frame.center.dy, 0, 1);
    return path.transform(matrix.storage);
  }

  /// This shape with the values given changed; a function given sets its
  /// value, to null too.
  FiberFlaredShape copyWith({
    FiberEdge? Function()? edge,
    double? Function()? radius,
    double? Function()? flareRadius,
  }) => FiberFlaredShape(
    edge: edge == null ? this.edge : edge(),
    radius: radius == null ? this.radius : radius(),
    flareRadius: flareRadius == null ? this.flareRadius : flareRadius(),
  );

  @override
  void props(ParityProps props) => props
    ..value('edge', edge)
    ..value('radius', radius)
    ..value('flareRadius', flareRadius);
}

/// Two shapes combined into one: together, one cut out of the other, their
/// overlap, or all but their overlap.
final class FiberCombinedShape extends FiberShape {
  /// The first shape, which fills the widget.
  final FiberShape first;

  /// The second shape.
  final FiberShape second;

  /// The size of the second shape, the size of the widget when null.
  final Size? secondSize;

  /// Where the second shape sits, in the center when null.
  final AlignmentGeometry? secondAlignment;

  /// How the two shapes combine.
  final FiberShapeOperation operation;

  /// [first] and [second] combined by [operation].
  const FiberCombinedShape({
    required this.first,
    required this.second,
    required this.operation,
    this.secondSize,
    this.secondAlignment,
  });

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) {
    final size = secondSize ?? rect.size;
    final secondRect = (secondAlignment ?? Alignment.center).resolve(textDirection).inscribe(size, rect);
    return Path.combine(
      switch (operation) {
        FiberShapeOperation.union => PathOperation.union,
        FiberShapeOperation.subtract => PathOperation.difference,
        FiberShapeOperation.intersect => PathOperation.intersect,
        FiberShapeOperation.xor => PathOperation.xor,
      },
      first.pathOf(rect, textDirection: textDirection),
      second.pathOf(secondRect, textDirection: textDirection),
    );
  }

  /// This shape with the values given changed; a function given sets its
  /// value, to null too.
  FiberCombinedShape copyWith({
    FiberShape? first,
    FiberShape? second,
    FiberShapeOperation? operation,
    Size? Function()? secondSize,
    AlignmentGeometry? Function()? secondAlignment,
  }) => FiberCombinedShape(
    first: first ?? this.first,
    second: second ?? this.second,
    operation: operation ?? this.operation,
    secondSize: secondSize == null ? this.secondSize : secondSize(),
    secondAlignment: secondAlignment == null ? this.secondAlignment : secondAlignment(),
  );

  @override
  void props(ParityProps props) => props
    ..value('first', first)
    ..value('second', second)
    ..value('secondSize', secondSize)
    ..value('secondAlignment', secondAlignment)
    ..value('operation', operation);
}

/// An outline written as the `d` attribute of an SVG path, so that it can
/// be copied from a design tool and edited in forge.
final class FiberSvgPathShape extends FiberShape {
  /// The outline, in the commands of SVG: M, L, H, V, C, S, Q, T, A and Z.
  final String pathData;

  /// The area the outline is drawn in, stretched to fill the widget; the
  /// bounds of the outline when null.
  final Rect? viewBox;

  /// The outline of [pathData].
  const FiberSvgPathShape({required this.pathData, this.viewBox});

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) =>
      fitPath(parseSvgPath(pathData), rect: rect, viewBox: viewBox);

  /// This shape with the values given changed; a function given sets its
  /// value, to null too.
  FiberSvgPathShape copyWith({String? pathData, Rect? Function()? viewBox}) =>
      FiberSvgPathShape(pathData: pathData ?? this.pathData, viewBox: viewBox == null ? this.viewBox : viewBox());

  @override
  void props(ParityProps props) => props
    ..value('pathData', pathData)
    ..value('viewBox', viewBox);
}

/// A shape of the Material 3 Expressive set.
final class FiberMaterialShape extends FiberShape {
  /// The shape of the set.
  final FiberMaterialShapePreset preset;

  /// The shape [preset].
  const FiberMaterialShape(this.preset);

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) => switch (preset) {
    FiberMaterialShapePreset.circle =>
      Path()..addOval(Rect.fromCircle(center: rect.center, radius: rect.shortestSide / 2)),
    FiberMaterialShapePreset.oval => Path()..addOval(rect),
    FiberMaterialShapePreset.pill => const FiberPillShape().pathOf(rect),
    FiberMaterialShapePreset.square => _unit(rect, _square, 0.3),
    FiberMaterialShapePreset.slanted => _unit(rect, const <Offset>[
      Offset(0.12, 0),
      Offset(1, 0),
      Offset(0.88, 1),
      Offset(0, 1),
    ], 0.3),
    FiberMaterialShapePreset.arch => _unit(rect, _square, 0, perVertex: const <double>[1, 1, 0.2, 0.2]),
    FiberMaterialShapePreset.fan => _unit(rect, _square, 0, perVertex: const <double>[0.15, 0.15, 1, 0.15]),
    FiberMaterialShapePreset.arrow => _unit(rect, const <Offset>[
      Offset(0.5, 0),
      Offset(1, 1),
      Offset(0.5, 0.75),
      Offset(0, 1),
    ], 0.25),
    FiberMaterialShapePreset.semiCircle => _unit(rect, _square, 0, perVertex: const <double>[0.15, 0.15, 1, 1]),
    FiberMaterialShapePreset.triangle => _star(rect, count: 3, rounding: 0.25),
    FiberMaterialShapePreset.diamond => _unit(rect, const <Offset>[
      Offset(0.5, 0),
      Offset(0.9, 0.5),
      Offset(0.5, 1),
      Offset(0.1, 0.5),
    ], 0.25),
    FiberMaterialShapePreset.clamShell => _unit(rect, const <Offset>[
      Offset(0.2, 0),
      Offset(0.8, 0),
      Offset(1, 0.35),
      Offset(0.8, 1),
      Offset(0.2, 1),
      Offset(0, 0.35),
    ], 0.35),
    FiberMaterialShapePreset.pentagon => _star(rect, count: 5, rounding: 0.25),
    FiberMaterialShapePreset.gem => _unit(rect, const <Offset>[
      Offset(0.25, 0),
      Offset(0.75, 0),
      Offset(1, 0.4),
      Offset(0.5, 1),
      Offset(0, 0.4),
    ], 0.2),
    FiberMaterialShapePreset.sunny => _star(rect, count: 8, innerRadiusRatio: 0.8, rounding: 0.15),
    FiberMaterialShapePreset.verySunny => _star(rect, count: 8, innerRadiusRatio: 0.65, rounding: 0.15),
    FiberMaterialShapePreset.cookie4Sided => _star(rect, count: 4, innerRadiusRatio: 0.78, rounding: 0.6),
    FiberMaterialShapePreset.cookie6Sided => _star(rect, count: 6, innerRadiusRatio: 0.8, rounding: 0.6),
    FiberMaterialShapePreset.cookie7Sided => _star(rect, count: 7, innerRadiusRatio: 0.82, rounding: 0.6),
    FiberMaterialShapePreset.cookie9Sided => _star(rect, count: 9, innerRadiusRatio: 0.85, rounding: 0.6),
    FiberMaterialShapePreset.cookie12Sided => _star(rect, count: 12, innerRadiusRatio: 0.88, rounding: 0.6),
    FiberMaterialShapePreset.ghostish => _unit(
      rect,
      const <Offset>[
        Offset(0, 0),
        Offset(1, 0),
        Offset(1, 1),
        Offset(0.75, 0.85),
        Offset(0.5, 1),
        Offset(0.25, 0.85),
        Offset(0, 1),
      ],
      0,
      perVertex: const <double>[1, 1, 0.2, 0.4, 0.4, 0.4, 0.2],
    ),
    FiberMaterialShapePreset.clover4Leaf => _star(rect, count: 4, innerRadiusRatio: 0.3, rounding: 1, valley: 0.1),
    FiberMaterialShapePreset.clover8Leaf => _star(rect, count: 8, innerRadiusRatio: 0.55, rounding: 1, valley: 0.1),
    FiberMaterialShapePreset.burst => _star(rect, count: 12, innerRadiusRatio: 0.72, rounding: 0.05),
    FiberMaterialShapePreset.softBurst => _star(rect, count: 10, innerRadiusRatio: 0.7, rounding: 0.4),
    FiberMaterialShapePreset.boom => _star(rect, count: 15, innerRadiusRatio: 0.42, rounding: 0.05),
    FiberMaterialShapePreset.softBoom => _star(rect, count: 16, innerRadiusRatio: 0.55, rounding: 0.3),
    FiberMaterialShapePreset.flower => _star(rect, count: 8, innerRadiusRatio: 0.62, rounding: 0.9, valley: 0.2),
    FiberMaterialShapePreset.puffy => _star(rect, count: 10, innerRadiusRatio: 0.86, rounding: 1, valley: 0),
    FiberMaterialShapePreset.puffyDiamond => _star(rect, count: 4, innerRadiusRatio: 0.55, rounding: 0.9, valley: 0.4),
    FiberMaterialShapePreset.pixelCircle => polygonPath(unitVertices(_pixelCircle, rect)),
    FiberMaterialShapePreset.pixelTriangle => polygonPath(unitVertices(_pixelTriangle, rect)),
    FiberMaterialShapePreset.bun => _unit(
      rect,
      const <Offset>[Offset(0, 0), Offset(1, 0), Offset(0.92, 0.5), Offset(1, 1), Offset(0, 1), Offset(0.08, 0.5)],
      0,
      perVertex: const <double>[1, 1, 0.3, 1, 1, 0.3],
    ),
    FiberMaterialShapePreset.heart => _heart(rect),
  };

  @override
  void props(ParityProps props) => props.value('preset', preset);

  static const List<Offset> _square = <Offset>[Offset(0, 0), Offset(1, 0), Offset(1, 1), Offset(0, 1)];

  static const List<Offset> _pixelCircle = <Offset>[
    Offset(0.3, 0),
    Offset(0.7, 0),
    Offset(0.7, 0.1),
    Offset(0.9, 0.1),
    Offset(0.9, 0.3),
    Offset(1, 0.3),
    Offset(1, 0.7),
    Offset(0.9, 0.7),
    Offset(0.9, 0.9),
    Offset(0.7, 0.9),
    Offset(0.7, 1),
    Offset(0.3, 1),
    Offset(0.3, 0.9),
    Offset(0.1, 0.9),
    Offset(0.1, 0.7),
    Offset(0, 0.7),
    Offset(0, 0.3),
    Offset(0.1, 0.3),
    Offset(0.1, 0.1),
    Offset(0.3, 0.1),
  ];

  static const List<Offset> _pixelTriangle = <Offset>[
    Offset(0.4, 0),
    Offset(0.6, 0),
    Offset(0.6, 0.25),
    Offset(0.8, 0.25),
    Offset(0.8, 0.5),
    Offset(1, 0.5),
    Offset(1, 1),
    Offset(0, 1),
    Offset(0, 0.5),
    Offset(0.2, 0.5),
    Offset(0.2, 0.25),
    Offset(0.4, 0.25),
  ];

  static Path _unit(Rect rect, List<Offset> points, double rounding, {List<double>? perVertex}) => roundedPolygon(
    unitVertices(points, rect),
    roundings: perVertex ?? List<double>.filled(points.length, rounding),
    smoothing: 0.3,
  );

  static Path _star(
    Rect rect, {
    required int count,
    required double rounding,
    double? innerRadiusRatio,
    double? valley,
  }) {
    final vertices = fitVertices(regularVertices(count: count, innerRadiusRatio: innerRadiusRatio), rect);
    final isStar = innerRadiusRatio != null;
    return roundedPolygon(
      vertices,
      roundings: <double>[
        for (var index = 0; index < vertices.length; index++)
          if (isStar && index.isOdd) valley ?? rounding else rounding,
      ],
      smoothing: 0.3,
    );
  }

  static Path _heart(Rect rect) {
    Offset at(double x, double y) => Offset(rect.left + x * rect.width, rect.top + y * rect.height);
    final start = at(0.5, 0.25);
    final path = Path()..moveTo(start.dx, start.dy);
    void cubic(Offset a, Offset b, Offset c) => path.cubicTo(a.dx, a.dy, b.dx, b.dy, c.dx, c.dy);
    cubic(at(0.5, 0.05), at(0.95, 0), at(1, 0.3));
    cubic(at(1.05, 0.6), at(0.65, 0.8), at(0.5, 1));
    cubic(at(0.35, 0.8), at(-0.05, 0.6), at(0, 0.3));
    cubic(at(0.05, 0), at(0.5, 0.05), start);
    return path..close();
  }
}

/// A round organic shape, different for each seed, such as a blob behind an
/// illustration.
final class FiberBlobShape extends FiberShape {
  /// The seed of the shape: two blobs with the same seed are the same.
  final int seed;

  /// The number of bumps, 3 or more; 8 when null.
  final int? points;

  /// How uneven the bumps are, from 0, a circle, to 1; 0.3 when null.
  final double? irregularity;

  /// A blob of [seed].
  const FiberBlobShape({required this.seed, this.points, this.irregularity});

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) {
    final count = math.max(3, points ?? 8);
    final irregularity = (this.irregularity ?? 0.3).clamp(0.0, 1.0);
    final unit = <Offset>[
      for (var index = 0; index < count; index++)
        Offset.fromDirection(
          -math.pi / 2 + index * 2 * math.pi / count,
          1 - irregularity * seededRandom(seed: seed, index: index),
        ),
    ];
    return fitPath(smoothClosedCurve(unit), rect: rect);
  }

  /// This shape with the values given changed; a function given sets its
  /// value, to null too.
  FiberBlobShape copyWith({int? seed, int? Function()? points, double? Function()? irregularity}) => FiberBlobShape(
    seed: seed ?? this.seed,
    points: points == null ? this.points : points(),
    irregularity: irregularity == null ? this.irregularity : irregularity(),
  );

  @override
  void props(ParityProps props) => props
    ..value('seed', seed)
    ..value('points', points)
    ..value('irregularity', irregularity);
}

/// The side of a box, once the reading direction is known.
enum _Side { top, bottom, left, right }

/// A corner of a rectangle, once the reading direction is known.
final class _Corner {
  final FiberCornerKind kind;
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
    final reach = corner.kind == FiberCornerKind.squircle ? math.min(radius * (1 + corner.smoothing), limit) : radius;
    final start = point - into * reach;
    final end = point + out * reach;
    if (index == 0) {
      path.moveTo(start.dx, start.dy);
    } else {
      path.lineTo(start.dx, start.dy);
    }
    if (radius <= 0) continue;
    switch (corner.kind) {
      case FiberCornerKind.square:
        path.lineTo(point.dx, point.dy);
      case FiberCornerKind.round:
        path.arcToPoint(end, radius: Radius.circular(radius));
      case FiberCornerKind.bevel:
        path.lineTo(end.dx, end.dy);
      case FiberCornerKind.scoop:
        path.arcToPoint(end, radius: Radius.circular(radius), clockwise: false);
      case FiberCornerKind.notch:
        final inner = point - into * reach + out * reach;
        path
          ..lineTo(inner.dx, inner.dy)
          ..lineTo(end.dx, end.dy);
      case FiberCornerKind.squircle:
      case FiberCornerKind.superellipse:
        final handle = corner.kind == FiberCornerKind.squircle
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
final class _MorphPath extends FiberShapePath {
  final FiberShape from;
  final FiberShape to;
  final double t;

  const _MorphPath({required this.from, required this.to, required this.t});

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) {
    final start = samplePath(from.pathOf(rect, textDirection: textDirection), count: FiberShape._morphPoints);
    final end = samplePath(to.pathOf(rect, textDirection: textDirection), count: FiberShape._morphPoints);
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
final class _FiberShapeBorder extends OutlinedBorder {
  final FiberShape shape;

  const _FiberShapeBorder({required this.shape, super.side});

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.all(math.max(side.strokeInset, 0));

  @override
  ShapeBorder scale(double t) => _FiberShapeBorder(shape: shape, side: side.scale(t));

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
  OutlinedBorder copyWith({BorderSide? side}) => _FiberShapeBorder(shape: shape, side: side ?? this.side);

  @override
  bool operator ==(Object other) => other is _FiberShapeBorder && other.shape == shape && other.side == side;

  @override
  int get hashCode => Object.hash(shape, side);
}
