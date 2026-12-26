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

import 'dart:ui' as ui;

import 'package:fiber_app/mobile.dart';
import 'package:fiber_app/src/values/design/shape/shape_geometry.dart';
import 'package:fiber_app/src/values/design/shape/svg_path_parser.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const rect = Rect.fromLTWH(0, 0, 100, 60);
  const radius = BorderRadius.all(Radius.circular(10));

  const shapes = <Shape>[
    RectangleShape(),
    RoundedShape(radius),
    ContinuousShape(radius: radius),
    ContinuousShape(radius: radius, smoothing: 0.6),
    PillShape(),
    CircleShape(),
    OvalShape(),
    BeveledShape(radius),
    CutShape(radius),
    PolygonShape(sides: 6),
    PolygonShape(sides: 5, smoothing: 0.5, cornerRounding: 0.3, squash: 1),
    StarShape(points: 5),
    StarShape(points: 6, perVertexRounding: <double>[0.5, 0.1], pointRounding: 0.2),
    StarShape(points: 4, smoothing: 0.2, valleyRounding: 0.3),
    PathShape(_Square()),
    CornersShape(
      topStart: Corner(kind: CornerKind.round, radius: 10),
      topEnd: Corner(kind: CornerKind.bevel, radius: 10),
      bottomStart: Corner(kind: CornerKind.notch, radius: 10),
      bottomEnd: Corner(kind: CornerKind.squircle, radius: 10, smoothing: 0.5),
    ),
    CornersShape.all(Corner(kind: CornerKind.superellipse, radius: 12, smoothing: 1)),
    CornersShape.all(Corner(kind: CornerKind.scoop, radius: 8)),
    CornersShape.all(Corner(kind: CornerKind.square, radius: 8)),
    ConcentricShape(8),
    ArrowShape(edge: Edge.top),
    ArrowShape(edge: Edge.bottom, arrow: Arrow(width: 10, height: 8, radius: 2, position: 0.2), radius: 6),
    ArrowShape(edge: Edge.start),
    ArrowShape(edge: Edge.end),
    NotchShape(host: RectangleShape(), guest: CircleShape(), margin: 4),
    FlaredShape(radius: 8, flareRadius: 6),
    FlaredShape(edge: Edge.top, radius: 8, flareRadius: 6),
    FlaredShape(edge: Edge.start, radius: 8, flareRadius: 6),
    FlaredShape(edge: Edge.end, radius: 8, flareRadius: 6),
    CombinedShape(
      first: RectangleShape(),
      second: CircleShape(),
      operation: ShapeOperation.subtract,
      secondSize: Size(20, 20),
      secondAlignment: Alignment.bottomRight,
    ),
    CombinedShape(first: OvalShape(), second: RectangleShape(), operation: ShapeOperation.union),
    CombinedShape(first: OvalShape(), second: PillShape(), operation: ShapeOperation.intersect),
    CombinedShape(first: OvalShape(), second: PillShape(), operation: ShapeOperation.xor),
    SvgPathShape(pathData: 'M0 0 L10 0 L10 10 Z'),
    SvgPathShape(pathData: 'M0 0 h10 v10 h-10 z', viewBox: Rect.fromLTWH(0, 0, 20, 20)),
    BlobShape(seed: 3),
    BlobShape(seed: 3, points: 2, irregularity: 2),
  ];

  group('Shape', () {
    test('every shape draws an outline within its rect, give or take its curves', () {
      // Arrange
      final bounds = rect.inflate(1);

      // Act
      final outlines = shapes
          .map((shape) => shape.pathOf(rect: rect, textDirection: TextDirection.ltr).getBounds())
          .toList();

      // Assert
      for (var index = 0; index < outlines.length; index++) {
        expect(outlines[index].isEmpty, isFalse, reason: '${shapes[index]}');
        expect(bounds.contains(outlines[index].topLeft), isTrue, reason: '${shapes[index]}');
        expect(bounds.contains(outlines[index].bottomRight), isTrue, reason: '${shapes[index]}');
      }
    });

    test('every preset of Material is drawn within its rect', () {
      // Arrange
      const square = Rect.fromLTWH(0, 0, 80, 80);

      // Act
      final outlines = MaterialShapePreset.values
          .map((preset) => MaterialShape(preset).pathOf(rect: square).getBounds())
          .toList();

      // Assert
      for (final outline in outlines) {
        expect(outline.isEmpty, isFalse);
        expect(square.inflate(8).contains(outline.center), isTrue);
      }
    });

    test('every shape gives a border that paints its outline with a side', () {
      // Arrange
      const side = BorderSide(width: 2);
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);

      // Act
      for (final shape in <Shape>[...shapes, const MaterialShape(MaterialShapePreset.heart)]) {
        final border = shape.toBorder(side);
        border.paint(canvas, rect, textDirection: TextDirection.rtl);
        border.getInnerPath(rect);
        border.scale(2);
        border.copyWith(side: BorderSide.none).paint(canvas, rect);
        expect(border.dimensions, isNotNull);
      }

      // Assert
      expect(recorder.endRecording(), isNotNull);
    });

    test('the border of a shape Fiber draws compares by its shape and its side', () {
      // Arrange
      const shape = CutShape(radius);

      // Act
      final border = shape.toBorder();

      // Assert
      expect(border, shape.toBorder());
      expect(border.hashCode, shape.toBorder().hashCode);
      expect(border, isNot(shape.toBorder(const BorderSide(width: 2))));
    });

    test('the corners of a shape follow the reading direction', () {
      // Arrange
      const shape = CornersShape(topStart: Corner(kind: CornerKind.bevel, radius: 20));

      // Act
      final ltr = shape.pathOf(rect: rect, textDirection: TextDirection.ltr);
      final rtl = shape.pathOf(rect: rect, textDirection: TextDirection.rtl);

      // Assert
      expect(ltr.contains(const Offset(1, 1)), isFalse);
      expect(ltr.contains(const Offset(99, 1)), isTrue);
      expect(rtl.contains(const Offset(99, 1)), isFalse);
      expect(rtl.contains(const Offset(1, 1)), isTrue);
    });

    test('a combined shape cuts the second out of the first', () {
      // Arrange
      const shape = CombinedShape(
        first: RectangleShape(),
        second: RectangleShape(),
        operation: ShapeOperation.subtract,
        secondSize: Size(20, 20),
      );

      // Act
      final path = shape.pathOf(rect: rect);

      // Assert
      expect(path.contains(rect.center), isFalse);
      expect(path.contains(const Offset(5, 5)), isTrue);
    });

    test('a concentric shape follows the corners of its parent, never under its smallest radius', () {
      // Arrange
      const shape = ConcentricShape(4);

      // Act
      final inner = shape.within(outer: BorderRadius.circular(30), inset: const EdgeInsets.all(8));
      final tight = shape.within(outer: BorderRadius.circular(6), inset: const EdgeInsets.all(8));

      // Assert
      expect(inner, RoundedShape(BorderRadius.circular(22)));
      expect(tight, RoundedShape(BorderRadius.circular(4)));
    });

    test('two shapes of the same kind blend their values', () {
      // Arrange
      final pairs = <List<Shape>>[
        <Shape>[const RoundedShape(BorderRadius.zero), RoundedShape(BorderRadius.circular(20))],
        <Shape>[
          const ContinuousShape(radius: BorderRadius.zero),
          ContinuousShape(radius: BorderRadius.circular(20), smoothing: 1),
        ],
        <Shape>[const BeveledShape(BorderRadius.zero), BeveledShape(BorderRadius.circular(20))],
        <Shape>[const CutShape(BorderRadius.zero), CutShape(BorderRadius.circular(20))],
        <Shape>[const CircleShape(), const CircleShape(eccentricity: 1)],
        <Shape>[const ConcentricShape(0), const ConcentricShape(20)],
        <Shape>[const PolygonShape(sides: 4), const PolygonShape(sides: 4, cornerRounding: 1)],
        <Shape>[const StarShape(points: 5), const StarShape(points: 5, innerRadiusRatio: 0.8)],
      ];

      // Act
      final blended = pairs.map((pair) => Shape.lerp(pair[0], pair[1], 0.5)).toList();

      // Assert
      expect(blended[0], RoundedShape(BorderRadius.circular(10)));
      expect((blended[1]! as ContinuousShape).smoothing, 0.5);
      expect(blended[2], BeveledShape(BorderRadius.circular(10)));
      expect(blended[3], CutShape(BorderRadius.circular(10)));
      expect(blended[4], const CircleShape(eccentricity: 0.5));
      expect(blended[5], const ConcentricShape(10));
      expect((blended[6]! as PolygonShape).cornerRounding, 0.5);
      expect((blended[7]! as StarShape).innerRadiusRatio, 0.4);
    });

    test('two shapes of different kinds morph through their outlines', () {
      // Arrange
      const from = RectangleShape();
      const to = CircleShape();

      // Act
      final middle = Shape.lerp(from, to, 0.5);
      final path = middle!.pathOf(rect: rect);

      // Assert
      expect(middle, isA<PathShape>());
      expect(middle, Shape.lerp(from, to, 0.5));
      expect(path.contains(rect.center), isTrue);
      expect(path.contains(const Offset(1, 1)), isFalse);
      expect(Shape.lerp(from, to, 0), from);
      expect(Shape.lerp(from, to, 1), to);
      expect(Shape.lerp(from, from, 0.5), from);
      expect(Shape.lerp(null, to, 0.4), isNull);
      expect(Shape.lerp(from, null, 0.6), isNull);
    });

    test('blendWith blends a shape with another of its kind and morphs it into any other', () {
      // Arrange
      const rounded = RoundedShape(BorderRadius.zero);

      // Act
      final same = rounded.blendWith(other: RoundedShape(BorderRadius.circular(20)), t: 0.5);
      final other = rounded.blendWith(other: const CircleShape(), t: 0.5);

      // Assert
      expect(same, RoundedShape(BorderRadius.circular(10)));
      expect(other, isA<PathShape>());
      expect(other.pathOf(rect: rect).contains(rect.center), isTrue);
    });

    test('an outline of the app blends with nothing by itself, so its shape morphs', () {
      // Arrange
      const square = _Square();

      // Act
      final path = square.blendWith(other: const _Square(), t: 0.5);
      final shape = const PathShape(square).blendWith(other: const OvalShape(), t: 0.5);

      // Assert
      expect(path, isNull);
      expect(shape, isA<PathShape>());
    });

    test('copyWith of each shape changes the values given alone', () {
      // Arrange
      const continuous = ContinuousShape(radius: radius, smoothing: 0.5);
      const polygon = PolygonShape(sides: 5, rotationTurns: 0.1);
      const star = StarShape(points: 5, squash: 1);
      const corners = CornersShape(topStart: Corner.square);
      const arrow = ArrowShape(edge: Edge.top, radius: 4);
      const notched = NotchShape(host: RectangleShape(), guest: CircleShape(), margin: 2);
      const flared = FlaredShape(radius: 4);
      const combined = CombinedShape(first: RectangleShape(), second: CircleShape(), operation: ShapeOperation.union);
      const svg = SvgPathShape(pathData: 'M0 0 L1 1 Z', viewBox: Rect.fromLTWH(0, 0, 1, 1));
      const blob = BlobShape(seed: 1, points: 5);

      // Act
      final changed = <Shape>[
        continuous.copyWith(smoothing: () => null),
        polygon.copyWith(sides: 6, rotationTurns: () => null),
        star.copyWith(points: 6, squash: () => null),
        corners.copyWith(topStart: () => null, bottomEnd: () => Corner.square),
        arrow.copyWith(edge: Edge.bottom, radius: () => null),
        notched.copyWith(margin: () => null, guest: const OvalShape()),
        flared.copyWith(edge: () => Edge.top, radius: () => null),
        combined.copyWith(operation: ShapeOperation.xor),
        svg.copyWith(viewBox: () => null),
        blob.copyWith(seed: 2, points: () => null),
      ];

      // Assert
      expect(changed, <Shape>[
        const ContinuousShape(radius: radius),
        const PolygonShape(sides: 6),
        const StarShape(points: 6),
        const CornersShape(bottomEnd: Corner.square),
        const ArrowShape(edge: Edge.bottom),
        const NotchShape(host: RectangleShape(), guest: OvalShape()),
        const FlaredShape(edge: Edge.top),
        const CombinedShape(first: RectangleShape(), second: CircleShape(), operation: ShapeOperation.xor),
        const SvgPathShape(pathData: 'M0 0 L1 1 Z'),
        const BlobShape(seed: 2),
      ]);
      expect(continuous.copyWith(radius: BorderRadius.zero).radius, BorderRadius.zero);
      expect(
        polygon
            .copyWith(
              cornerRounding: () => 1,
              squash: () => 1,
              smoothing: () => 1,
              perVertexRounding: () => <double>[1],
            )
            .perVertexRounding,
        <double>[1],
      );
      expect(
        star
            .copyWith(
              innerRadiusRatio: () => 0.5,
              rotationTurns: () => 0.1,
              pointRounding: () => 0.2,
              valleyRounding: () => 0.3,
              smoothing: () => 0.4,
              perVertexRounding: () => null,
            )
            .valleyRounding,
        0.3,
      );
      expect(corners.copyWith(topEnd: () => Corner.square, bottomStart: () => null).topEnd, Corner.square);
      expect(arrow.copyWith(arrow: () => const Arrow(width: 4)).arrow, const Arrow(width: 4));
      expect(
        notched
            .copyWith(
              host: const PillShape(),
              guestSize: () => const Size(4, 4),
              guestAlignment: () => Alignment.center,
            )
            .guestSize,
        const Size(4, 4),
      );
      expect(flared.copyWith(flareRadius: () => 3).flareRadius, 3);
      expect(
        combined
            .copyWith(
              first: const OvalShape(),
              second: const PillShape(),
              secondSize: () => const Size(1, 1),
              secondAlignment: () => Alignment.center,
            )
            .secondSize,
        const Size(1, 1),
      );
      expect(svg.copyWith(pathData: 'M0 0 Z').pathData, 'M0 0 Z');
      expect(blob.copyWith(irregularity: () => 0.5).irregularity, 0.5);
    });
  });

  group('parseSvgPath', () {
    test('it reads every command, absolute and relative, and repeats a command left out', () {
      // Arrange
      const data =
          'M10 10 L20 10 l0 10 H10 h5 V25 v-5 C10 20 15 15 20 20 c1 1 2 2 3 3 S30 30 32 32 s2 2 4 4 '
          'Q40 40 42 42 q1 1 2 2 T48 48 t2 2 A5 5 0 0 1 60 60 a5 5 0 1 0 5 5 Z m1 1 2 2 3 3 M0 0 1 1 z';

      // Act
      final path = parseSvgPath(data);

      // Assert
      final bounds = path.getBounds();
      expect(bounds.left, closeTo(0, 1e-6));
      expect(bounds.right, greaterThan(60));
    });

    test('it stops at what it cannot read', () {
      // Arrange
      const broken = 'M0 0 L10 0 L10 x';

      // Act
      final path = parseSvgPath(broken);
      final empty = parseSvgPath('5 5');

      // Assert
      expect(path.getBounds().right, 10);
      expect(empty.getBounds().isEmpty, isTrue);
    });

    test('a path is stretched from its view box, or from its bounds, to fill the rect', () {
      // Arrange
      final path = parseSvgPath('M0 0 L10 0 L10 10 L0 10 Z');
      final line = parseSvgPath('M5 5 L10 5');

      // Act
      final fromBox = fitPath(path: path, rect: rect, viewBox: const Rect.fromLTWH(0, 0, 20, 20)).getBounds();
      final fromBounds = fitPath(path: path, rect: rect).getBounds();
      final flat = fitPath(path: line, rect: rect).getBounds();

      // Assert
      expect(fromBox, const Rect.fromLTWH(0, 0, 50, 30));
      expect(fromBounds, rect);
      expect(flat.left, 0);
    });
  });

  group('shape geometry', () {
    test('a rounded polygon needs three vertices', () {
      // Arrange
      const two = <Offset>[Offset.zero, Offset(1, 1)];

      // Act
      final polygon = roundedPolygon(vertices: two, roundings: const <double>[]);
      final curve = smoothClosedCurve(two);

      // Assert
      expect(polygon.getBounds().isEmpty, isTrue);
      expect(curve.getBounds().isEmpty, isTrue);
    });

    test('an empty outline is sampled at its center, and a degenerate rect keeps its vertices', () {
      // Arrange
      final empty = Path();

      // Act
      final points = samplePath(path: empty, count: 3);
      final flat = fitVertices(
        vertices: const <Offset>[Offset(-1, 0), Offset(1, 0)],
        rect: const Rect.fromLTWH(0, 0, 10, 10),
        squash: 1,
      );

      // Assert
      expect(points, hasLength(3));
      expect(flat, hasLength(2));
      expect(fitVertices(vertices: const <Offset>[], rect: rect, squash: 1), isEmpty);
      expect(
        smoothRectangle(rect: Rect.zero, radii: const <double>[1, 1, 1, 1], smoothing: 0).getBounds().isEmpty,
        isTrue,
      );
    });

    test('the same seed gives the same number', () {
      // Arrange
      const seed = 42;

      // Act
      final first = seededRandom(seed: seed, index: 1);
      final second = seededRandom(seed: seed, index: 1);

      // Assert
      expect(first, second);
      expect(first, inInclusiveRange(0, 1));
    });
  });
}

/// A square outline drawn by the app.
final class _Square extends ShapePath {
  const _Square();

  @override
  Path pathOf({required Rect rect, TextDirection? textDirection}) => Path()..addRect(rect);

  @override
  void props(ParityProps props) {}
}
