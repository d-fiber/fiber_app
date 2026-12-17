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

import 'package:fiber_app/src/widgets/style/interaction/haptics/fiber_haptic_pattern.dart';
import 'package:fiber_app/src/widgets/style/interaction/haptics/fiber_haptic_rule.dart';
import 'package:fiber_app/src/widgets/style/values/sound/fiber_sound_ref.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// How a widget makes the device vibrate, on a phone and on the trackpad of a Mac.
///
/// Fiber plays the exact kind where the system has it, and the nearest one elsewhere:
///
/// ```dart
/// FiberHapticsFacet(rules: <FiberHapticRule>[FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light)]);
/// ```
final class FiberHapticsFacet with Parity {
  /// How the device vibrates at each moment.
  final List<FiberHapticRule>? rules;

  /// The sound played with the vibration, such as the click of the system.
  final FiberSoundRef? sound;

  /// The least time between two vibrations, so that a fast scroll does not buzz.
  final Duration? minInterval;

  /// A pattern of vibrations played in place of the kind, such as the signature of a brand.
  final FiberHapticPattern? pattern;

  /// Each value left unset unless given.
  const FiberHapticsFacet({this.rules, this.sound, this.minInterval, this.pattern});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberHapticsFacet copyWith({
    List<FiberHapticRule>? Function()? rules,
    FiberSoundRef? Function()? sound,
    Duration? Function()? minInterval,
    FiberHapticPattern? Function()? pattern,
  }) => FiberHapticsFacet(
    rules: rules == null ? this.rules : rules(),
    sound: sound == null ? this.sound : sound(),
    minInterval: minInterval == null ? this.minInterval : minInterval(),
    pattern: pattern == null ? this.pattern : pattern(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberHapticsFacet merge(FiberHapticsFacet? other) => other == null
      ? this
      : FiberHapticsFacet(
          rules: other.rules ?? rules,
          sound: other.sound ?? sound,
          minInterval: other.minInterval ?? minInterval,
          pattern: other.pattern ?? pattern,
        );

  @override
  void props(ParityProps props) => props
    ..value('rules', rules)
    ..value('sound', sound)
    ..value('minInterval', minInterval)
    ..value('pattern', pattern);
}
