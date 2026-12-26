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

import 'package:fiber_app/src/values/design/motion/step_jump.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/animation.dart';

part 'easings/cubic_easing.dart';
part 'easings/linear_easing.dart';
part 'easings/piecewise_easing.dart';
part 'easings/steps_easing.dart';

/// How a change moves over its time: straight, eased, in steps, or along a
/// line drawn point by point.
///
/// Unlike a `Curve` of Flutter, it can be compared and written to a file,
/// so that a style holds it, forge edits it and a change of style is seen.
/// It is a `Curve` too, so it goes wherever Flutter takes one:
///
/// ```dart
/// MotionSpec.timing(duration: Theme.durations.fast, curve: Easing.standard);
/// Easing.cubic(x1: 0.2, y1: 0, x2: 0, y2: 1);
/// Easing.steps(count: 4, jump: StepJump.end);
/// ```
sealed class Easing extends Curve with Parity {
  /// The same speed from start to end.
  static const Easing linear = LinearEasing();

  /// Starts quickly and slows gently, the default of the web.
  static const Easing ease = CubicEasing(x1: 0.25, y1: 0.1, x2: 0.25, y2: 1);

  /// Starts slowly, then speeds up.
  static const Easing easeIn = CubicEasing(x1: 0.42, y1: 0, x2: 1, y2: 1);

  /// Starts quickly, then slows down.
  static const Easing easeOut = CubicEasing(x1: 0, y1: 0, x2: 0.58, y2: 1);

  /// Starts slowly, speeds up, then slows down.
  static const Easing easeInOut = CubicEasing(x1: 0.42, y1: 0, x2: 0.58, y2: 1);

  /// The curve Material 3 moves most things with.
  static const Easing standard = CubicEasing(x1: 0.2, y1: 0, x2: 0, y2: 1);

  /// The curve Material 3 moves things out of the screen with.
  static const Easing standardAccelerate = CubicEasing(x1: 0.3, y1: 0, x2: 1, y2: 1);

  /// The curve Material 3 moves things into the screen with.
  static const Easing standardDecelerate = CubicEasing(x1: 0, y1: 0, x2: 0, y2: 1);

  /// The curve Material 3 moves things out with emphasis.
  static const Easing emphasizedAccelerate = CubicEasing(x1: 0.3, y1: 0, x2: 0.8, y2: 0.15);

  /// The curve Material 3 moves things in with emphasis.
  static const Easing emphasizedDecelerate = CubicEasing(x1: 0.05, y1: 0.7, x2: 0.1, y2: 1);

  /// A curve, for the kinds below.
  const Easing();

  /// A cubic Bézier curve from (0, 0) to (1, 1), shaped by its two control
  /// points, as `cubic-bezier()` of CSS.
  const factory Easing.cubic({required double x1, required double y1, required double x2, required double y2}) =
      CubicEasing;

  /// A line through [points], each a time from 0 to 1 and a value, as
  /// `linear()` of CSS: a bounce or a spring drawn by hand.
  const factory Easing.piecewise(List<Offset> points) = PiecewiseEasing;

  /// [count] jumps from 0 to 1, as `steps()` of CSS: a clock hand or a sprite.
  const factory Easing.steps({required int count, StepJump? jump}) = StepsEasing;
}
