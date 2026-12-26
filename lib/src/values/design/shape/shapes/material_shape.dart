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

/// A shape of the Material 3 Expressive set.
final class MaterialShape extends Shape {
  /// The shape of the set.
  final MaterialShapePreset preset;

  /// The shape [preset].
  const MaterialShape(this.preset);

  @override
  Path pathOf(Rect rect, {TextDirection? textDirection}) => switch (preset) {
    MaterialShapePreset.circle => Path()..addOval(Rect.fromCircle(center: rect.center, radius: rect.shortestSide / 2)),
    MaterialShapePreset.oval => Path()..addOval(rect),
    MaterialShapePreset.pill => const PillShape().pathOf(rect),
    MaterialShapePreset.square => _unit(rect, _square, 0.3),
    MaterialShapePreset.slanted => _unit(rect, const <Offset>[
      Offset(0.12, 0),
      Offset(1, 0),
      Offset(0.88, 1),
      Offset(0, 1),
    ], 0.3),
    MaterialShapePreset.arch => _unit(rect, _square, 0, perVertex: const <double>[1, 1, 0.2, 0.2]),
    MaterialShapePreset.fan => _unit(rect, _square, 0, perVertex: const <double>[0.15, 0.15, 1, 0.15]),
    MaterialShapePreset.arrow => _unit(rect, const <Offset>[
      Offset(0.5, 0),
      Offset(1, 1),
      Offset(0.5, 0.75),
      Offset(0, 1),
    ], 0.25),
    MaterialShapePreset.semiCircle => _unit(rect, _square, 0, perVertex: const <double>[0.15, 0.15, 1, 1]),
    MaterialShapePreset.triangle => _star(rect, count: 3, rounding: 0.25),
    MaterialShapePreset.diamond => _unit(rect, const <Offset>[
      Offset(0.5, 0),
      Offset(0.9, 0.5),
      Offset(0.5, 1),
      Offset(0.1, 0.5),
    ], 0.25),
    MaterialShapePreset.clamShell => _unit(rect, const <Offset>[
      Offset(0.2, 0),
      Offset(0.8, 0),
      Offset(1, 0.35),
      Offset(0.8, 1),
      Offset(0.2, 1),
      Offset(0, 0.35),
    ], 0.35),
    MaterialShapePreset.pentagon => _star(rect, count: 5, rounding: 0.25),
    MaterialShapePreset.gem => _unit(rect, const <Offset>[
      Offset(0.25, 0),
      Offset(0.75, 0),
      Offset(1, 0.4),
      Offset(0.5, 1),
      Offset(0, 0.4),
    ], 0.2),
    MaterialShapePreset.sunny => _star(rect, count: 8, innerRadiusRatio: 0.8, rounding: 0.15),
    MaterialShapePreset.verySunny => _star(rect, count: 8, innerRadiusRatio: 0.65, rounding: 0.15),
    MaterialShapePreset.cookie4Sided => _star(rect, count: 4, innerRadiusRatio: 0.78, rounding: 0.6),
    MaterialShapePreset.cookie6Sided => _star(rect, count: 6, innerRadiusRatio: 0.8, rounding: 0.6),
    MaterialShapePreset.cookie7Sided => _star(rect, count: 7, innerRadiusRatio: 0.82, rounding: 0.6),
    MaterialShapePreset.cookie9Sided => _star(rect, count: 9, innerRadiusRatio: 0.85, rounding: 0.6),
    MaterialShapePreset.cookie12Sided => _star(rect, count: 12, innerRadiusRatio: 0.88, rounding: 0.6),
    MaterialShapePreset.ghostish => _unit(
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
    MaterialShapePreset.clover4Leaf => _star(rect, count: 4, innerRadiusRatio: 0.3, rounding: 1, valley: 0.1),
    MaterialShapePreset.clover8Leaf => _star(rect, count: 8, innerRadiusRatio: 0.55, rounding: 1, valley: 0.1),
    MaterialShapePreset.burst => _star(rect, count: 12, innerRadiusRatio: 0.72, rounding: 0.05),
    MaterialShapePreset.softBurst => _star(rect, count: 10, innerRadiusRatio: 0.7, rounding: 0.4),
    MaterialShapePreset.boom => _star(rect, count: 15, innerRadiusRatio: 0.42, rounding: 0.05),
    MaterialShapePreset.softBoom => _star(rect, count: 16, innerRadiusRatio: 0.55, rounding: 0.3),
    MaterialShapePreset.flower => _star(rect, count: 8, innerRadiusRatio: 0.62, rounding: 0.9, valley: 0.2),
    MaterialShapePreset.puffy => _star(rect, count: 10, innerRadiusRatio: 0.86, rounding: 1, valley: 0),
    MaterialShapePreset.puffyDiamond => _star(rect, count: 4, innerRadiusRatio: 0.55, rounding: 0.9, valley: 0.4),
    MaterialShapePreset.pixelCircle => polygonPath(unitVertices(_pixelCircle, rect)),
    MaterialShapePreset.pixelTriangle => polygonPath(unitVertices(_pixelTriangle, rect)),
    MaterialShapePreset.bun => _unit(
      rect,
      const <Offset>[Offset(0, 0), Offset(1, 0), Offset(0.92, 0.5), Offset(1, 1), Offset(0, 1), Offset(0.08, 0.5)],
      0,
      perVertex: const <double>[1, 1, 0.3, 1, 1, 0.3],
    ),
    MaterialShapePreset.heart => _heart(rect),
  };

  @override
  void props(ParityProps props) => props.value(name: 'preset', value: preset);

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
