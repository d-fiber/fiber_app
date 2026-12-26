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

part of '../fill.dart';

/// A motif drawn again and again.
final class PatternFill extends Fill {
  /// The motif.
  final PatternKind kind;

  /// The color of the motif.
  final Color color;

  /// The color between the motifs, see-through when null.
  final Color? background;

  /// The distance from one motif to the next, in logical pixels.
  final double? spacing;

  /// The width of a line or the size of a dot, in logical pixels.
  final double? thickness;

  /// The turn of the motif, in turns clockwise: 0.125 slants it by 45°.
  final double? angleTurns;

  /// A motif of [kind] in [color].
  const PatternFill({
    required this.kind,
    required this.color,
    this.background,
    this.spacing,
    this.thickness,
    this.angleTurns,
  });

  @override
  bool get isVisible => color.a > 0 || (background?.a ?? 0) > 0;

  /// These values with those given changed; a function given sets its
  /// value, to null too.
  PatternFill copyWith({
    PatternKind? kind,
    Color? color,
    Color? Function()? background,
    double? Function()? spacing,
    double? Function()? thickness,
    double? Function()? angleTurns,
  }) => PatternFill(
    kind: kind ?? this.kind,
    color: color ?? this.color,
    background: background == null ? this.background : background(),
    spacing: spacing == null ? this.spacing : spacing(),
    thickness: thickness == null ? this.thickness : thickness(),
    angleTurns: angleTurns == null ? this.angleTurns : angleTurns(),
  );

  @override
  void props(ParityProps props) => props
    ..value(name: 'kind', value: kind)
    ..value(name: 'color', value: color)
    ..value(name: 'background', value: background)
    ..value(name: 'spacing', value: spacing)
    ..value(name: 'thickness', value: thickness)
    ..value(name: 'angleTurns', value: angleTurns);
}
