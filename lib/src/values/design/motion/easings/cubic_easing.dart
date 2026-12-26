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

part of '../easing.dart';

/// A cubic Bézier curve from (0, 0) to (1, 1), shaped by two control points.
final class CubicEasing extends Easing {
  /// The time of the first control point, from 0 to 1.
  final double x1;

  /// The value of the first control point.
  final double y1;

  /// The time of the second control point, from 0 to 1.
  final double x2;

  /// The value of the second control point.
  final double y2;

  /// The curve shaped by (x1, y1) and (x2, y2).
  const CubicEasing({required this.x1, required this.y1, required this.x2, required this.y2});

  @override
  double transformInternal(double t) => Cubic(x1, y1, x2, y2).transform(t);

  /// This curve with the control points given changed.
  CubicEasing copyWith({double? x1, double? y1, double? x2, double? y2}) =>
      CubicEasing(x1: x1 ?? this.x1, y1: y1 ?? this.y1, x2: x2 ?? this.x2, y2: y2 ?? this.y2);

  @override
  void props(ParityProps props) => props
    ..value(name: 'x1', value: x1)
    ..value(name: 'y1', value: y1)
    ..value(name: 'x2', value: x2)
    ..value(name: 'y2', value: y2);
}
