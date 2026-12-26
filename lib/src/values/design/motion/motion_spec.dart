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

import 'package:fiber_app/src/values/design/motion/easing.dart';
import 'package:fiber_app/src/values/design/motion/keyframe.dart';
import 'package:fiber_app/src/values/design/motion/spring_token.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/animation.dart';

part 'motion_specs/keyframes_motion.dart';
part 'motion_specs/repeat_motion.dart';
part 'motion_specs/spring_motion.dart';
part 'motion_specs/themed_motion.dart';
part 'motion_specs/timing_motion.dart';

/// How a change moves: a duration and a curve, a spring, keyframes, a motion
/// repeated, or a spring of the theme.
///
/// A spring keeps its speed when a change is interrupted halfway, such as a
/// switch flipped back before it lands, which a curve cannot do:
///
/// ```dart
/// MotionSpec.timing(duration: Theme.durations.fast, curve: Easing.standard);
/// MotionSpec.spring(duration: Duration(milliseconds: 400), bounce: 0.2);
/// MotionSpec.themed(SpringToken.fastSpatial);
/// ```
sealed class MotionSpec with Parity {
  /// A motion, for the kinds below.
  const MotionSpec();

  /// A change over [duration] along [curve], after [delay].
  const factory MotionSpec.timing({
    Duration? duration,
    Duration? reverseDuration,
    Easing? curve,
    Easing? reverseCurve,
    Duration? delay,
  }) = TimingMotion;

  /// A spring that settles in about [duration] and bounces by [bounce], after
  /// [delay].
  const factory MotionSpec.spring({Duration? duration, double? bounce, Duration? delay}) = SpringMotion;

  /// A change through [keyframes], over [duration], after [delay].
  const factory MotionSpec.keyframes({required List<Keyframe> keyframes, Duration? duration, Duration? delay}) =
      KeyframesMotion;

  /// [spec] played [count] times, or forever when [count] is null.
  const factory MotionSpec.repeat({required MotionSpec spec, int? count, bool? isReversed}) = RepeatMotion;

  /// The spring the theme names [token], so that every widget moves alike
  /// and the theme changes them all at once.
  const factory MotionSpec.themed(SpringToken token) = ThemedMotion;
}

/// The curve through keyframes.
final class _KeyframesCurve extends Curve {
  final List<Keyframe> keyframes;

  const _KeyframesCurve(this.keyframes);

  @override
  double transform(double t) => transformInternal(t);

  @override
  double transformInternal(double t) {
    if (keyframes.isEmpty) return t;
    final total = keyframes.fold<double>(0, (sum, keyframe) => sum + (keyframe.weight ?? 1));
    if (total <= 0) return keyframes.last.value;
    var start = 0.0;
    var from = 0.0;
    for (final keyframe in keyframes) {
      final end = start + (keyframe.weight ?? 1) / total;
      if (t <= end) {
        final span = end - start;
        final local = span <= 0 ? 1.0 : ((t - start) / span).clamp(0.0, 1.0);
        final eased = (keyframe.curve ?? Easing.linear).transform(local);
        return from + (keyframe.value - from) * eased;
      }
      start = end;
      from = keyframe.value;
    }
    return keyframes.last.value;
  }
}
