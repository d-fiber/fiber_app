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

import 'package:fiber_app/src/widgets/style/values/motion/fiber_curve.dart';
import 'package:fiber_app/src/widgets/style/values/motion/fiber_keyframe.dart';
import 'package:fiber_app/src/widgets/style/values/motion/fiber_spring_token.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/animation.dart';

/// How a change moves: a duration and a curve, a spring, keyframes, a motion
/// repeated, or a spring of the theme.
///
/// A spring keeps its speed when a change is interrupted halfway, such as a
/// switch flipped back before it lands, which a curve cannot do:
///
/// ```dart
/// FiberMotionSpec.timing(duration: Theme.durations.fast, curve: FiberCurve.standard);
/// FiberMotionSpec.spring(duration: Duration(milliseconds: 400), bounce: 0.2);
/// FiberMotionSpec.themed(FiberSpringToken.fastSpatial);
/// ```
sealed class FiberMotionSpec with Parity {
  /// A motion, for the kinds below.
  const FiberMotionSpec();

  /// A change over [duration] along [curve], after [delay].
  const factory FiberMotionSpec.timing({
    Duration? duration,
    Duration? reverseDuration,
    FiberCurve? curve,
    FiberCurve? reverseCurve,
    Duration? delay,
  }) = FiberTimingMotion;

  /// A spring that settles in about [duration] and bounces by [bounce], after
  /// [delay].
  const factory FiberMotionSpec.spring({Duration? duration, double? bounce, Duration? delay}) = FiberSpringMotion;

  /// A change through [keyframes], over [duration], after [delay].
  const factory FiberMotionSpec.keyframes({
    required List<FiberKeyframe> keyframes,
    Duration? duration,
    Duration? delay,
  }) = FiberKeyframesMotion;

  /// [spec] played [count] times, or forever when [count] is null.
  const factory FiberMotionSpec.repeat({required FiberMotionSpec spec, int? count, bool? isReversed}) =
      FiberRepeatMotion;

  /// The spring the theme names [token], so that every widget moves alike
  /// and the theme changes them all at once.
  const factory FiberMotionSpec.themed(FiberSpringToken token) = FiberThemedMotion;
}

/// A change over a duration along a curve.
final class FiberTimingMotion extends FiberMotionSpec {
  /// How long the change takes.
  final Duration? duration;

  /// How long the change back takes, [duration] when null.
  final Duration? reverseDuration;

  /// How the change moves over its time, straight when null.
  final FiberCurve? curve;

  /// How the change back moves, [curve] when null.
  final FiberCurve? reverseCurve;

  /// How long the change waits before it starts.
  final Duration? delay;

  /// Each value left unset unless given.
  const FiberTimingMotion({this.duration, this.reverseDuration, this.curve, this.reverseCurve, this.delay});

  /// These values with those given changed; a function given sets its value,
  /// to null too.
  FiberTimingMotion copyWith({
    Duration? Function()? duration,
    Duration? Function()? reverseDuration,
    FiberCurve? Function()? curve,
    FiberCurve? Function()? reverseCurve,
    Duration? Function()? delay,
  }) => FiberTimingMotion(
    duration: duration == null ? this.duration : duration(),
    reverseDuration: reverseDuration == null ? this.reverseDuration : reverseDuration(),
    curve: curve == null ? this.curve : curve(),
    reverseCurve: reverseCurve == null ? this.reverseCurve : reverseCurve(),
    delay: delay == null ? this.delay : delay(),
  );

  @override
  void props(ParityProps props) => props
    ..value('duration', duration)
    ..value('reverseDuration', reverseDuration)
    ..value('curve', curve)
    ..value('reverseCurve', reverseCurve)
    ..value('delay', delay);
}

/// A spring, described by the time it takes to settle and its bounce.
final class FiberSpringMotion extends FiberMotionSpec {
  static const Duration _defaultDuration = Duration(milliseconds: 500);

  /// About how long the spring takes to settle, half a second when null.
  final Duration? duration;

  /// How much the spring bounces, from 0, none, toward 1, a lot; below 0 it
  /// settles more slowly with no bounce. No bounce when null.
  final double? bounce;

  /// How long the spring waits before it starts.
  final Duration? delay;

  /// Each value left unset unless given.
  const FiberSpringMotion({this.duration, this.bounce, this.delay});

  /// The spring Flutter simulates.
  SpringDescription toSpringDescription() =>
      SpringDescription.withDurationAndBounce(duration: duration ?? _defaultDuration, bounce: bounce ?? 0);

  /// These values with those given changed; a function given sets its value,
  /// to null too.
  FiberSpringMotion copyWith({
    Duration? Function()? duration,
    double? Function()? bounce,
    Duration? Function()? delay,
  }) => FiberSpringMotion(
    duration: duration == null ? this.duration : duration(),
    bounce: bounce == null ? this.bounce : bounce(),
    delay: delay == null ? this.delay : delay(),
  );

  @override
  void props(ParityProps props) => props
    ..value('duration', duration)
    ..value('bounce', bounce)
    ..value('delay', delay);
}

/// A change through keyframes: a shake, a bounce in several beats.
final class FiberKeyframesMotion extends FiberMotionSpec {
  /// The keyframes, in order; the change starts from 0.
  final List<FiberKeyframe> keyframes;

  /// How long the whole change takes.
  final Duration? duration;

  /// How long the change waits before it starts.
  final Duration? delay;

  /// A change through [keyframes].
  const FiberKeyframesMotion({required this.keyframes, this.duration, this.delay});

  /// The curve that passes through each keyframe, each taking its share of
  /// the time by its weight.
  Curve toCurve() => _KeyframesCurve(keyframes);

  /// These values with those given changed; a function given sets its value,
  /// to null too.
  FiberKeyframesMotion copyWith({
    List<FiberKeyframe>? keyframes,
    Duration? Function()? duration,
    Duration? Function()? delay,
  }) => FiberKeyframesMotion(
    keyframes: keyframes ?? this.keyframes,
    duration: duration == null ? this.duration : duration(),
    delay: delay == null ? this.delay : delay(),
  );

  @override
  void props(ParityProps props) => props
    ..value('keyframes', keyframes)
    ..value('duration', duration)
    ..value('delay', delay);
}

/// A motion played again and again.
final class FiberRepeatMotion extends FiberMotionSpec {
  /// The motion played each time.
  final FiberMotionSpec spec;

  /// How many times it plays, forever when null.
  final int? count;

  /// Whether every other time plays backward, so that it goes to and fro.
  final bool? isReversed;

  /// [spec] repeated.
  const FiberRepeatMotion({required this.spec, this.count, this.isReversed});

  /// These values with those given changed; a function given sets its value,
  /// to null too.
  FiberRepeatMotion copyWith({FiberMotionSpec? spec, int? Function()? count, bool? Function()? isReversed}) =>
      FiberRepeatMotion(
        spec: spec ?? this.spec,
        count: count == null ? this.count : count(),
        isReversed: isReversed == null ? this.isReversed : isReversed(),
      );

  @override
  void props(ParityProps props) => props
    ..value('spec', spec)
    ..value('count', count)
    ..value('isReversed', isReversed);
}

/// A spring of the theme, read when the widget builds.
final class FiberThemedMotion extends FiberMotionSpec {
  /// The spring of the theme.
  final FiberSpringToken token;

  /// The spring of the theme named [token].
  const FiberThemedMotion(this.token);

  @override
  void props(ParityProps props) => props.value('token', token);
}

/// The curve through keyframes.
final class _KeyframesCurve extends Curve {
  final List<FiberKeyframe> keyframes;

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
        final eased = (keyframe.curve ?? FiberCurve.linear).transform(local);
        return from + (keyframe.value - from) * eased;
      }
      start = end;
      from = keyframe.value;
    }
    return keyframes.last.value;
  }
}
