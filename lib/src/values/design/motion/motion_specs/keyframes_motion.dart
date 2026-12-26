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
    ..value(name: 'keyframes', value: keyframes)
    ..value(name: 'duration', value: duration)
    ..value(name: 'delay', value: delay);
}
