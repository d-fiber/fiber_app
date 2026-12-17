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

import 'package:fiber_app/src/widgets/style/values/motion/fiber_step_jump.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/animation.dart';

/// How a change moves over its time: straight, eased, in steps, or along a
/// line drawn point by point.
///
/// Unlike a `Curve` of Flutter, it can be compared and written to a file,
/// so that a style holds it, forge edits it and a change of style is seen.
/// It is a `Curve` too, so it goes wherever Flutter takes one:
///
/// ```dart
/// FiberMotionSpec.timing(duration: Theme.durations.fast, curve: FiberCurve.standard);
/// FiberCurve.cubic(x1: 0.2, y1: 0, x2: 0, y2: 1);
/// FiberCurve.steps(4, jump: FiberStepJump.end);
/// ```
sealed class FiberCurve extends Curve with Parity {
  /// The same speed from start to end.
  static const FiberCurve linear = FiberLinearCurve();

  /// Starts quickly and slows gently, the default of the web.
  static const FiberCurve ease = FiberCubicCurve(x1: 0.25, y1: 0.1, x2: 0.25, y2: 1);

  /// Starts slowly, then speeds up.
  static const FiberCurve easeIn = FiberCubicCurve(x1: 0.42, y1: 0, x2: 1, y2: 1);

  /// Starts quickly, then slows down.
  static const FiberCurve easeOut = FiberCubicCurve(x1: 0, y1: 0, x2: 0.58, y2: 1);

  /// Starts slowly, speeds up, then slows down.
  static const FiberCurve easeInOut = FiberCubicCurve(x1: 0.42, y1: 0, x2: 0.58, y2: 1);

  /// The curve Material 3 moves most things with.
  static const FiberCurve standard = FiberCubicCurve(x1: 0.2, y1: 0, x2: 0, y2: 1);

  /// The curve Material 3 moves things out of the screen with.
  static const FiberCurve standardAccelerate = FiberCubicCurve(x1: 0.3, y1: 0, x2: 1, y2: 1);

  /// The curve Material 3 moves things into the screen with.
  static const FiberCurve standardDecelerate = FiberCubicCurve(x1: 0, y1: 0, x2: 0, y2: 1);

  /// The curve Material 3 moves things out with emphasis.
  static const FiberCurve emphasizedAccelerate = FiberCubicCurve(x1: 0.3, y1: 0, x2: 0.8, y2: 0.15);

  /// The curve Material 3 moves things in with emphasis.
  static const FiberCurve emphasizedDecelerate = FiberCubicCurve(x1: 0.05, y1: 0.7, x2: 0.1, y2: 1);

  /// A curve, for the kinds below.
  const FiberCurve();

  /// A cubic Bézier curve from (0, 0) to (1, 1), shaped by its two control
  /// points, as `cubic-bezier()` of CSS.
  const factory FiberCurve.cubic({required double x1, required double y1, required double x2, required double y2}) =
      FiberCubicCurve;

  /// A line through [points], each a time from 0 to 1 and a value, as
  /// `linear()` of CSS: a bounce or a spring drawn by hand.
  const factory FiberCurve.piecewise(List<Offset> points) = FiberPiecewiseCurve;

  /// [count] jumps from 0 to 1, as `steps()` of CSS: a clock hand or a sprite.
  const factory FiberCurve.steps(int count, {FiberStepJump? jump}) = FiberStepsCurve;
}

/// The same speed from start to end.
final class FiberLinearCurve extends FiberCurve {
  /// A straight curve.
  const FiberLinearCurve();

  @override
  double transformInternal(double t) => t;

  @override
  void props(ParityProps props) {}
}

/// A cubic Bézier curve from (0, 0) to (1, 1), shaped by two control points.
final class FiberCubicCurve extends FiberCurve {
  /// The time of the first control point, from 0 to 1.
  final double x1;

  /// The value of the first control point.
  final double y1;

  /// The time of the second control point, from 0 to 1.
  final double x2;

  /// The value of the second control point.
  final double y2;

  /// The curve shaped by (x1, y1) and (x2, y2).
  const FiberCubicCurve({required this.x1, required this.y1, required this.x2, required this.y2});

  @override
  double transformInternal(double t) => Cubic(x1, y1, x2, y2).transform(t);

  /// This curve with the control points given changed.
  FiberCubicCurve copyWith({double? x1, double? y1, double? x2, double? y2}) =>
      FiberCubicCurve(x1: x1 ?? this.x1, y1: y1 ?? this.y1, x2: x2 ?? this.x2, y2: y2 ?? this.y2);

  @override
  void props(ParityProps props) => props
    ..value('x1', x1)
    ..value('y1', y1)
    ..value('x2', x2)
    ..value('y2', y2);
}

/// A line through points, each a time and a value.
final class FiberPiecewiseCurve extends FiberCurve {
  /// The points, in the order of their time: `dx` is the time, from 0 to 1,
  /// and `dy` the value, which may go past 0 and 1 for a bounce.
  final List<Offset> points;

  /// The line through [points]; with fewer than two points it is straight.
  const FiberPiecewiseCurve(this.points);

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
  void props(ParityProps props) => props.value('points', points);
}

/// Jumps from 0 to 1 in steps.
final class FiberStepsCurve extends FiberCurve {
  /// The number of steps, 1 or more.
  final int count;

  /// Where the jumps fall, at the end of each step when null.
  final FiberStepJump? jump;

  /// [count] steps.
  const FiberStepsCurve(this.count, {this.jump}) : assert(count >= 1, 'A stepped curve has 1 step or more.');

  @override
  double transform(double t) => transformInternal(t);

  @override
  double transformInternal(double t) {
    final jump = this.jump ?? FiberStepJump.end;
    final jumps = switch (jump) {
      FiberStepJump.none => count - 1,
      FiberStepJump.start || FiberStepJump.end => count,
      FiberStepJump.both => count + 1,
    };
    if (jumps <= 0) return t < 1 ? 0 : 1;
    var step = (t * count).floor();
    if (jump == FiberStepJump.start || jump == FiberStepJump.both) step += 1;
    if (step < 0) step = 0;
    if (step > jumps) step = jumps;
    return step / jumps;
  }

  /// This curve with the values given changed; a function given sets its
  /// value, to null too.
  FiberStepsCurve copyWith({int? count, FiberStepJump? Function()? jump}) =>
      FiberStepsCurve(count ?? this.count, jump: jump == null ? this.jump : jump());

  @override
  void props(ParityProps props) => props
    ..value('count', count)
    ..value('jump', jump);
}
