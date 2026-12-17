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

import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_app/src/widgets/style/values/shape/shape_geometry.dart';
import 'package:fiber_app/src/widgets/style/values/shape/svg_path_parser.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const rect = Rect.fromLTWH(0, 0, 100, 60);
  const radius = BorderRadius.all(Radius.circular(10));

  const shapes = <FiberShape>[
    FiberRectangleShape(),
    FiberRoundedShape(radius: radius),
    FiberContinuousShape(radius: radius),
    FiberContinuousShape(radius: radius, smoothing: 0.6),
    FiberPillShape(),
    FiberCircleShape(),
    FiberOvalShape(),
    FiberBeveledShape(cut: radius),
    FiberCutShape(cut: radius),
    FiberPolygonShape(sides: 6),
    FiberPolygonShape(sides: 5, smoothing: 0.5, cornerRounding: 0.3, squash: 1),
    FiberStarShape(points: 5),
    FiberStarShape(points: 6, perVertexRounding: <double>[0.5, 0.1], pointRounding: 0.2),
    FiberStarShape(points: 4, smoothing: 0.2, valleyRounding: 0.3),
    FiberPathShape(path: _Square()),
    FiberCornersShape(
      topStart: FiberCorner(kind: FiberCornerKind.round, radius: 10),
      topEnd: FiberCorner(kind: FiberCornerKind.bevel, radius: 10),
      bottomStart: FiberCorner(kind: FiberCornerKind.notch, radius: 10),
      bottomEnd: FiberCorner(kind: FiberCornerKind.squircle, radius: 10, smoothing: 0.5),
    ),
    FiberCornersShape.all(FiberCorner(kind: FiberCornerKind.superellipse, radius: 12, smoothing: 1)),
    FiberCornersShape.all(FiberCorner(kind: FiberCornerKind.scoop, radius: 8)),
    FiberCornersShape.all(FiberCorner(kind: FiberCornerKind.square, radius: 8)),
    FiberConcentricShape(minRadius: 8),
    FiberArrowShape(edge: FiberEdge.top),
    FiberArrowShape(
      edge: FiberEdge.bottom,
      arrow: FiberArrow(width: 10, height: 8, radius: 2, position: 0.2),
      radius: 6,
    ),
    FiberArrowShape(edge: FiberEdge.start),
    FiberArrowShape(edge: FiberEdge.end),
    FiberNotchedShape(host: FiberRectangleShape(), guest: FiberCircleShape(), margin: 4),
    FiberFlaredShape(radius: 8, flareRadius: 6),
    FiberFlaredShape(edge: FiberEdge.top, radius: 8, flareRadius: 6),
    FiberFlaredShape(edge: FiberEdge.start, radius: 8, flareRadius: 6),
    FiberFlaredShape(edge: FiberEdge.end, radius: 8, flareRadius: 6),
    FiberCombinedShape(
      first: FiberRectangleShape(),
      second: FiberCircleShape(),
      operation: FiberShapeOperation.subtract,
      secondSize: Size(20, 20),
      secondAlignment: Alignment.bottomRight,
    ),
    FiberCombinedShape(first: FiberOvalShape(), second: FiberRectangleShape(), operation: FiberShapeOperation.union),
    FiberCombinedShape(first: FiberOvalShape(), second: FiberPillShape(), operation: FiberShapeOperation.intersect),
    FiberCombinedShape(first: FiberOvalShape(), second: FiberPillShape(), operation: FiberShapeOperation.xor),
    FiberSvgPathShape(pathData: 'M0 0 L10 0 L10 10 Z'),
    FiberSvgPathShape(pathData: 'M0 0 h10 v10 h-10 z', viewBox: Rect.fromLTWH(0, 0, 20, 20)),
    FiberBlobShape(seed: 3),
    FiberBlobShape(seed: 3, points: 2, irregularity: 2),
  ];

  group('FiberShape', () {
    test('every shape draws an outline within its rect, give or take its curves', () {
      // Arrange
      final bounds = rect.inflate(1);

      // Act
      final outlines = <Rect>[
        for (final shape in shapes) shape.pathOf(rect, textDirection: TextDirection.ltr).getBounds(),
      ];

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
      final outlines = <Rect>[
        for (final preset in FiberMaterialShapePreset.values) FiberMaterialShape(preset).pathOf(square).getBounds(),
      ];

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
      for (final shape in <FiberShape>[...shapes, const FiberMaterialShape(FiberMaterialShapePreset.heart)]) {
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
      const shape = FiberCutShape(cut: radius);

      // Act
      final border = shape.toBorder();

      // Assert
      expect(border, shape.toBorder());
      expect(border.hashCode, shape.toBorder().hashCode);
      expect(border, isNot(shape.toBorder(const BorderSide(width: 2))));
    });

    test('the corners of a shape follow the reading direction', () {
      // Arrange
      const shape = FiberCornersShape(topStart: FiberCorner(kind: FiberCornerKind.bevel, radius: 20));

      // Act
      final ltr = shape.pathOf(rect, textDirection: TextDirection.ltr);
      final rtl = shape.pathOf(rect, textDirection: TextDirection.rtl);

      // Assert
      expect(ltr.contains(const Offset(1, 1)), isFalse);
      expect(ltr.contains(const Offset(99, 1)), isTrue);
      expect(rtl.contains(const Offset(99, 1)), isFalse);
      expect(rtl.contains(const Offset(1, 1)), isTrue);
    });

    test('a combined shape cuts the second out of the first', () {
      // Arrange
      const shape = FiberCombinedShape(
        first: FiberRectangleShape(),
        second: FiberRectangleShape(),
        operation: FiberShapeOperation.subtract,
        secondSize: Size(20, 20),
      );

      // Act
      final path = shape.pathOf(rect);

      // Assert
      expect(path.contains(rect.center), isFalse);
      expect(path.contains(const Offset(5, 5)), isTrue);
    });

    test('a concentric shape follows the corners of its parent, never under its smallest radius', () {
      // Arrange
      const shape = FiberConcentricShape(minRadius: 4);

      // Act
      final inner = shape.within(outer: BorderRadius.circular(30), inset: const EdgeInsets.all(8));
      final tight = shape.within(outer: BorderRadius.circular(6), inset: const EdgeInsets.all(8));

      // Assert
      expect(inner, FiberRoundedShape(radius: BorderRadius.circular(22)));
      expect(tight, FiberRoundedShape(radius: BorderRadius.circular(4)));
    });

    test('two shapes of the same kind blend their values', () {
      // Arrange
      final pairs = <List<FiberShape>>[
        <FiberShape>[
          const FiberRoundedShape(radius: BorderRadius.zero),
          FiberRoundedShape(radius: BorderRadius.circular(20)),
        ],
        <FiberShape>[
          const FiberContinuousShape(radius: BorderRadius.zero),
          FiberContinuousShape(radius: BorderRadius.circular(20), smoothing: 1),
        ],
        <FiberShape>[
          const FiberBeveledShape(cut: BorderRadius.zero),
          FiberBeveledShape(cut: BorderRadius.circular(20)),
        ],
        <FiberShape>[const FiberCutShape(cut: BorderRadius.zero), FiberCutShape(cut: BorderRadius.circular(20))],
        <FiberShape>[const FiberCircleShape(), const FiberCircleShape(eccentricity: 1)],
        <FiberShape>[const FiberConcentricShape(minRadius: 0), const FiberConcentricShape(minRadius: 20)],
        <FiberShape>[const FiberPolygonShape(sides: 4), const FiberPolygonShape(sides: 4, cornerRounding: 1)],
        <FiberShape>[const FiberStarShape(points: 5), const FiberStarShape(points: 5, innerRadiusRatio: 0.8)],
      ];

      // Act
      final blended = <FiberShape?>[for (final pair in pairs) FiberShape.lerp(pair[0], pair[1], 0.5)];

      // Assert
      expect(blended[0], FiberRoundedShape(radius: BorderRadius.circular(10)));
      expect((blended[1]! as FiberContinuousShape).smoothing, 0.5);
      expect(blended[2], FiberBeveledShape(cut: BorderRadius.circular(10)));
      expect(blended[3], FiberCutShape(cut: BorderRadius.circular(10)));
      expect(blended[4], const FiberCircleShape(eccentricity: 0.5));
      expect(blended[5], const FiberConcentricShape(minRadius: 10));
      expect((blended[6]! as FiberPolygonShape).cornerRounding, 0.5);
      expect((blended[7]! as FiberStarShape).innerRadiusRatio, 0.4);
    });

    test('two shapes of different kinds morph through their outlines', () {
      // Arrange
      const from = FiberRectangleShape();
      const to = FiberCircleShape();

      // Act
      final middle = FiberShape.lerp(from, to, 0.5);
      final path = middle!.pathOf(rect);

      // Assert
      expect(middle, isA<FiberPathShape>());
      expect(middle, FiberShape.lerp(from, to, 0.5));
      expect(path.contains(rect.center), isTrue);
      expect(path.contains(const Offset(1, 1)), isFalse);
      expect(FiberShape.lerp(from, to, 0), from);
      expect(FiberShape.lerp(from, to, 1), to);
      expect(FiberShape.lerp(from, from, 0.5), from);
      expect(FiberShape.lerp(null, to, 0.4), isNull);
      expect(FiberShape.lerp(from, null, 0.6), isNull);
    });

    test('copyWith of each shape changes the values given alone', () {
      // Arrange
      const continuous = FiberContinuousShape(radius: radius, smoothing: 0.5);
      const polygon = FiberPolygonShape(sides: 5, rotationTurns: 0.1);
      const star = FiberStarShape(points: 5, squash: 1);
      const corners = FiberCornersShape(topStart: FiberCorner.square);
      const arrow = FiberArrowShape(edge: FiberEdge.top, radius: 4);
      const notched = FiberNotchedShape(host: FiberRectangleShape(), guest: FiberCircleShape(), margin: 2);
      const flared = FiberFlaredShape(radius: 4);
      const combined = FiberCombinedShape(
        first: FiberRectangleShape(),
        second: FiberCircleShape(),
        operation: FiberShapeOperation.union,
      );
      const svg = FiberSvgPathShape(pathData: 'M0 0 L1 1 Z', viewBox: Rect.fromLTWH(0, 0, 1, 1));
      const blob = FiberBlobShape(seed: 1, points: 5);

      // Act
      final changed = <FiberShape>[
        continuous.copyWith(smoothing: () => null),
        polygon.copyWith(sides: 6, rotationTurns: () => null),
        star.copyWith(points: 6, squash: () => null),
        corners.copyWith(topStart: () => null, bottomEnd: () => FiberCorner.square),
        arrow.copyWith(edge: FiberEdge.bottom, radius: () => null),
        notched.copyWith(margin: () => null, guest: const FiberOvalShape()),
        flared.copyWith(edge: () => FiberEdge.top, radius: () => null),
        combined.copyWith(operation: FiberShapeOperation.xor),
        svg.copyWith(viewBox: () => null),
        blob.copyWith(seed: 2, points: () => null),
      ];

      // Assert
      expect(changed, <FiberShape>[
        const FiberContinuousShape(radius: radius),
        const FiberPolygonShape(sides: 6),
        const FiberStarShape(points: 6),
        const FiberCornersShape(bottomEnd: FiberCorner.square),
        const FiberArrowShape(edge: FiberEdge.bottom),
        const FiberNotchedShape(host: FiberRectangleShape(), guest: FiberOvalShape()),
        const FiberFlaredShape(edge: FiberEdge.top),
        const FiberCombinedShape(
          first: FiberRectangleShape(),
          second: FiberCircleShape(),
          operation: FiberShapeOperation.xor,
        ),
        const FiberSvgPathShape(pathData: 'M0 0 L1 1 Z'),
        const FiberBlobShape(seed: 2),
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
      expect(corners.copyWith(topEnd: () => FiberCorner.square, bottomStart: () => null).topEnd, FiberCorner.square);
      expect(arrow.copyWith(arrow: () => const FiberArrow(width: 4)).arrow, const FiberArrow(width: 4));
      expect(
        notched
            .copyWith(
              host: const FiberPillShape(),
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
              first: const FiberOvalShape(),
              second: const FiberPillShape(),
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
      final fromBox = fitPath(path, rect: rect, viewBox: const Rect.fromLTWH(0, 0, 20, 20)).getBounds();
      final fromBounds = fitPath(path, rect: rect).getBounds();
      final flat = fitPath(line, rect: rect).getBounds();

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
      final polygon = roundedPolygon(two, roundings: const <double>[]);
      final curve = smoothClosedCurve(two);

      // Assert
      expect(polygon.getBounds().isEmpty, isTrue);
      expect(curve.getBounds().isEmpty, isTrue);
    });

    test('an empty outline is sampled at its center, and a degenerate rect keeps its vertices', () {
      // Arrange
      final empty = Path();

      // Act
      final points = samplePath(empty, count: 3);
      final flat = fitVertices(
        const <Offset>[Offset(-1, 0), Offset(1, 0)],
        const Rect.fromLTWH(0, 0, 10, 10),
        squash: 1,
      );

      // Assert
      expect(points, hasLength(3));
      expect(flat, hasLength(2));
      expect(fitVertices(const <Offset>[], rect, squash: 1), isEmpty);
      expect(smoothRectangle(Rect.zero, radii: const <double>[1, 1, 1, 1], smoothing: 0).getBounds().isEmpty, isTrue);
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
final class _Square extends FiberShapePath {
  const _Square();

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) => Path()..addRect(rect);

  @override
  void props(ParityProps props) {}
}
