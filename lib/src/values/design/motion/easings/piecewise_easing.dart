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

/// A line through points, each a time and a value.
final class PiecewiseEasing extends Easing {
  /// The points, in the order of their time: `dx` is the time, from 0 to 1,
  /// and `dy` the value, which may go past 0 and 1 for a bounce.
  final List<Offset> points;

  /// The line through [points]; with fewer than two points it is straight.
  const PiecewiseEasing(this.points);

  @override
  double transform(double t) => transformInternal(t);

  @override
  double transformInternal(double t) {
    if (points.length < 2) return t;
    if (t <= points.first.dx) return points.first.dy;
    for (var index = 1; index < points.length; index++) {
      final from = points[index - 1];
      final to = points[index];
      if (t <= to.dx) {
        final span = to.dx - from.dx;
        return span <= 0 ? to.dy : from.dy + (to.dy - from.dy) * (t - from.dx) / span;
      }
    }
    return points.last.dy;
  }

  @override
  void props(ParityProps props) => props.value(name: 'points', value: points);
}
