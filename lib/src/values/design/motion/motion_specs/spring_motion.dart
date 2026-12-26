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
    ..value(name: 'duration', value: duration)
    ..value(name: 'bounce', value: bounce)
    ..value(name: 'delay', value: delay);
}
