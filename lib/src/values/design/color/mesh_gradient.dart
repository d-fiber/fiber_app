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

import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// Colored points on a grid, blended into each other: the soft color fields of a mesh gradient.
///
/// The points are given row after row, each as a fraction of the area, from (0, 0) at the top start to (1, 1) at the
/// bottom end; moving the inner points bends the blends:
///
/// ```dart
/// Fill.mesh(MeshGradient(columns: 2, rows: 2, points: points, colors: colors));
/// ```
final class MeshGradient with Parity {
  /// The number of points across, 2 or more.
  final int columns;

  /// The number of points down, 2 or more.
  final int rows;

  /// Where each point sits, row after row, as a fraction of the area.
  final List<Offset> points;

  /// The color of each point, in the order of [points].
  final List<Color> colors;

  /// The values given, the others left unset.
  const MeshGradient({required this.columns, required this.rows, required this.points, required this.colors});

  /// Whether there is a point and a color for every place of the grid.
  bool get isComplete => columns >= 2 && rows >= 2 && points.length == columns * rows && colors.length == points.length;

  /// These values with those given changed; a function given sets its value, to null too.
  MeshGradient copyWith({int? columns, int? rows, List<Offset>? points, List<Color>? colors}) => MeshGradient(
    columns: columns ?? this.columns,
    rows: rows ?? this.rows,
    points: points ?? this.points,
    colors: colors ?? this.colors,
  );

  /// These values, with each value [other] sets taking the place of the one here.
  MeshGradient merge(MeshGradient? other) => other == null
      ? this
      : MeshGradient(columns: other.columns, rows: other.rows, points: other.points, colors: other.colors);

  @override
  void props(ParityProps props) => props
    ..value(name: 'columns', value: columns)
    ..value(name: 'rows', value: rows)
    ..value(name: 'points', value: points)
    ..value(name: 'colors', value: colors);
}
