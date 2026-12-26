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

/// A change over a duration along a curve.
final class TimingMotion extends MotionSpec {
  /// How long the change takes.
  final Duration? duration;

  /// How long the change back takes, [duration] when null.
  final Duration? reverseDuration;

  /// How the change moves over its time, straight when null.
  final Easing? curve;

  /// How the change back moves, [curve] when null.
  final Easing? reverseCurve;

  /// How long the change waits before it starts.
  final Duration? delay;

  /// Each value left unset unless given.
  const TimingMotion({this.duration, this.reverseDuration, this.curve, this.reverseCurve, this.delay});

  /// These values with those given changed; a function given sets its value,
  /// to null too.
  TimingMotion copyWith({
    Duration? Function()? duration,
    Duration? Function()? reverseDuration,
    Easing? Function()? curve,
    Easing? Function()? reverseCurve,
    Duration? Function()? delay,
  }) => TimingMotion(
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
final class SpringMotion extends MotionSpec {
  static const Duration _defaultDuration = Duration(milliseconds: 500);

  /// About how long the spring takes to settle, half a second when null.
  final Duration? duration;

  /// How much the spring bounces, from 0, none, toward 1, a lot; below 0 it
  /// settles more slowly with no bounce. No bounce when null.
  final double? bounce;

  /// How long the spring waits before it starts.
  final Duration? delay;

  /// Each value left unset unless given.
  const SpringMotion({this.duration, this.bounce, this.delay});

  /// The spring Flutter simulates.
  SpringDescription toSpringDescription() =>
      SpringDescription.withDurationAndBounce(duration: duration ?? _defaultDuration, bounce: bounce ?? 0);

  /// These values with those given changed; a function given sets its value,
  /// to null too.
  SpringMotion copyWith({Duration? Function()? duration, double? Function()? bounce, Duration? Function()? delay}) =>
      SpringMotion(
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
final class KeyframesMotion extends MotionSpec {
  /// The keyframes, in order; the change starts from 0.
  final List<Keyframe> keyframes;

  /// How long the whole change takes.
  final Duration? duration;

  /// How long the change waits before it starts.
  final Duration? delay;

  /// A change through [keyframes].
  const KeyframesMotion({required this.keyframes, this.duration, this.delay});

  /// The curve that passes through each keyframe, each taking its share of
  /// the time by its weight.
  Curve toCurve() => _KeyframesCurve(keyframes);

  /// These values with those given changed; a function given sets its value,
  /// to null too.
  KeyframesMotion copyWith({List<Keyframe>? keyframes, Duration? Function()? duration, Duration? Function()? delay}) =>
      KeyframesMotion(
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
final class RepeatMotion extends MotionSpec {
  /// The motion played each time.
  final MotionSpec spec;

  /// How many times it plays, forever when null.
  final int? count;

  /// Whether every other time plays backward, so that it goes to and fro.
  final bool? isReversed;

  /// [spec] repeated.
  const RepeatMotion({required this.spec, this.count, this.isReversed});

  /// These values with those given changed; a function given sets its value,
  /// to null too.
  RepeatMotion copyWith({MotionSpec? spec, int? Function()? count, bool? Function()? isReversed}) => RepeatMotion(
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
final class ThemedMotion extends MotionSpec {
  /// The spring of the theme.
  final SpringToken token;

  /// The spring of the theme named [token].
  const ThemedMotion(this.token);

  @override
  void props(ParityProps props) => props.value('token', token);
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
