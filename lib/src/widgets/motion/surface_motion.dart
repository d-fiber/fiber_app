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

import 'dart:math' as math;

import 'package:fiber_app/src/theme/core/shown_theme.dart';
import 'package:fiber_app/src/values/design/motion/easing.dart';
import 'package:fiber_app/src/values/design/motion/motion_spec.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/physics.dart';

/// How a surface moves to a new value: the time it takes and the curve it follows, worked out from a
/// [MotionSpec].
///
/// A spec left null moves at once, since Fiber gives no motion of its own; a spring of the theme reads the springs of
/// the theme on screen; a spring is simulated; a delay waits at the start of the time.
///
/// ```dart
/// SurfaceMotion.of(motion.effects).run(controller);
/// ```
@internal
final class SurfaceMotion {
  /// How long the move lasts, its delay included.
  final Duration duration;

  /// How the move goes, from 0 to 1, along [duration].
  final Curve curve;

  /// The spring simulated in place of [duration] and [curve], when the spec is a spring.
  final SpringDescription? spring;

  /// The time waited before a spring starts.
  final Duration delay;

  /// A move that ends at once.
  static const SurfaceMotion instant = SurfaceMotion(duration: Duration.zero, curve: Curves.linear);

  /// A move of [duration] along [curve].
  const SurfaceMotion({required this.duration, required this.curve, this.spring, this.delay = Duration.zero});

  /// The move [spec] describes, at once when null.
  factory SurfaceMotion.of(MotionSpec? spec) => switch (spec) {
    null => instant,
    TimingMotion(:final duration, :final curve, :final delay) => SurfaceMotion._delayed(
      duration: duration ?? Duration.zero,
      curve: curve ?? Easing.linear,
      delay: delay,
    ),
    SpringMotion(:final delay) => SurfaceMotion(
      duration: _springDuration(spec.toSpringDescription()),
      curve: Curves.linear,
      spring: spec.toSpringDescription(),
      delay: delay ?? Duration.zero,
    ),
    KeyframesMotion(:final duration, :final delay) => SurfaceMotion._delayed(
      duration: duration ?? Duration.zero,
      curve: spec.toCurve(),
      delay: delay,
    ),
    RepeatMotion(spec: final inner) => SurfaceMotion.of(inner),
    ThemedMotion(:final token) => SurfaceMotion.of(ShownTheme.current.springs.of(token)),
  };

  /// The same move once the system asks for less motion: none at all, or a plain fade over the same time when
  /// [isFaded].
  SurfaceMotion reduced(bool isFaded) => isFaded ? SurfaceMotion(duration: duration, curve: Curves.linear) : instant;

  /// The same move, started [wait] later, such as the next child of a list that comes in after the one before.
  SurfaceMotion delayed(Duration wait) {
    if (wait <= Duration.zero) return this;
    final spring = this.spring;
    if (spring != null) return SurfaceMotion(duration: duration, curve: curve, spring: spring, delay: delay + wait);
    return SurfaceMotion._delayed(duration: duration, curve: curve, delay: wait);
  }

  /// The move as one curve over [duration], for a widget of Flutter that takes a duration and a curve: a spring
  /// becomes the curve it draws.
  Curve get asCurve {
    final spring = this.spring;
    if (spring == null || duration == Duration.zero) return curve;
    return _SpringCurve(spring: spring, duration: duration);
  }

  /// Runs [controller] from 0 to 1 along this move; a move with no time sets it to 1 at once.
  void run(AnimationController controller) {
    final spring = this.spring;
    if (spring != null) {
      controller.value = 0;
      final simulation = SpringSimulation(spring, 0, 1, 0);
      void start() => controller.animateWith(simulation).then((_) => controller.value = 1);
      if (delay == Duration.zero) {
        start();
      } else {
        controller.animateTo(0, duration: delay).then((_) => start());
      }
      return;
    }
    if (duration == Duration.zero) {
      controller.value = 1;
      return;
    }
    controller
      ..duration = duration
      ..forward(from: 0);
  }

  /// The progress of the move once [controller] is at its value.
  double progressOf(AnimationController controller) =>
      spring == null ? curve.transform(controller.value) : controller.value;

  factory SurfaceMotion._delayed({required Duration duration, required Curve curve, required Duration? delay}) {
    final wait = delay ?? Duration.zero;
    final total = duration + wait;
    if (wait == Duration.zero || total == Duration.zero) return SurfaceMotion(duration: duration, curve: curve);
    return SurfaceMotion(
      duration: total,
      curve: Interval(wait.inMicroseconds / total.inMicroseconds, 1, curve: curve),
    );
  }

  static Duration _springDuration(SpringDescription spring) {
    final settle = 4 / math.max(spring.damping / (2 * spring.mass), 0.001);
    return Duration(microseconds: (settle * Duration.microsecondsPerSecond).round());
  }
}

/// The path of a spring from 0 to 1 over [duration], as a curve.
final class _SpringCurve extends Curve {
  final SpringDescription spring;
  final Duration duration;

  const _SpringCurve({required this.spring, required this.duration});

  @override
  double transformInternal(double t) =>
      SpringSimulation(spring, 0, 1, 0).x(t * duration.inMicroseconds / Duration.microsecondsPerSecond);
}

/// [curve] as a [Easing]: itself when it is one, the same cubic when it is a [Cubic], else a line through 33
/// points of it, close enough to look the same.
@internal
Easing easingOf(Curve curve) => switch (curve) {
  final Easing fiber => fiber,
  final Cubic cubic => Easing.cubic(x1: cubic.a, y1: cubic.b, x2: cubic.c, y2: cubic.d),
  _ => Easing.piecewise(<Offset>[for (var step = 0; step <= 32; step++) Offset(step / 32, curve.transform(step / 32))]),
};
