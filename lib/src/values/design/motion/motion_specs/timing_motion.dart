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

part of '../motion_spec.dart';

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
    ..value(name: 'duration', value: duration)
    ..value(name: 'reverseDuration', value: reverseDuration)
    ..value(name: 'curve', value: curve)
    ..value(name: 'reverseCurve', value: reverseCurve)
    ..value(name: 'delay', value: delay);
}
