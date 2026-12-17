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

import 'dart:async';

import 'package:clock/clock.dart';
import 'package:fiber_app/src/values/sound/fiber_sound_ref.dart';
import 'package:fiber_app/src/widgets/interaction/haptics/fiber_haptic_rule.dart';
import 'package:fiber_app/src/widgets/interaction/haptics/fiber_haptic_trigger.dart';
import 'package:fiber_app/src/widgets/interaction/haptics/fiber_haptics_facet.dart';
import 'package:flutter/foundation.dart';

/// Plays the vibrations the haptics of a surface give for each of its triggers.
///
/// The surface asks only on mobile. A trigger the rules leave out plays nothing; two vibrations closer than
/// `minInterval` play once; a pattern plays in place of the kind of the rule, each beat at its time; the sound of the
/// system plays with the vibration, while a sound of the app plays nothing until Fiber plays the files of an app.
///
/// ```dart
/// final haptics = SurfaceHaptics();
/// haptics.play(FiberHapticTrigger.tap, facet: style.haptics);
/// ```
@internal
final class SurfaceHaptics {
  DateTime? _last;
  final List<Timer> _beats = <Timer>[];

  /// Plays what [facet] gives for [trigger], when it gives anything.
  void play(FiberHapticTrigger trigger, {required FiberHapticsFacet? facet}) {
    if (facet == null) return;
    FiberHapticRule? rule;
    for (final candidate in facet.rules ?? const <FiberHapticRule>[]) {
      if (candidate.trigger == trigger) {
        rule = candidate;
        break;
      }
    }
    if (rule == null) return;
    final now = clock.now();
    final last = _last;
    final minInterval = facet.minInterval;
    if (last != null && minInterval != null && now.difference(last) < minInterval) return;
    _last = now;
    final pattern = facet.pattern;
    if (pattern == null) {
      unawaited(rule.kind.play());
    } else {
      for (final event in pattern.events) {
        if (event.time <= Duration.zero) {
          unawaited(event.kind.play());
        } else {
          _beats.add(Timer(event.time, () => unawaited(event.kind.play())));
        }
      }
    }
    final sound = facet.sound;
    if (sound is FiberSystemSoundRef) unawaited(sound.sound.play());
  }

  /// Stops the beats of a pattern still to play.
  void dispose() {
    for (final beat in _beats) {
      beat.cancel();
    }
    _beats.clear();
  }
}
