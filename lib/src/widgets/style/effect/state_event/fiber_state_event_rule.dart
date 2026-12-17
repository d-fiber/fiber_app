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

import 'package:fiber_app/src/widgets/style/effect/state_event/fiber_state_event_effect.dart';
import 'package:fiber_app/src/widgets/style/state/fiber_state_event.dart';
import 'package:fiber_app/src/widgets/style/values/haptic/fiber_haptic_kind.dart';
import 'package:fiber_app/src/widgets/style/values/sound/fiber_sound_ref.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// What a widget plays once on an event: an effect, a vibration, a sound, or several.
///
/// ```dart
/// FiberStateEventRule(event: FiberStateEvent.actionSucceeded, effect: FiberStateEventEffect.checkmark, haptic: FiberHapticKind.success);
/// ```
final class FiberStateEventRule with Parity {
  /// The event.
  final FiberStateEvent event;

  /// The effect the widget plays.
  final FiberStateEventEffect? effect;

  /// How the device vibrates.
  final FiberHapticKind? haptic;

  /// The sound the widget plays.
  final FiberSoundRef? sound;

  /// The values given, the others left unset.
  const FiberStateEventRule({required this.event, this.effect, this.haptic, this.sound});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberStateEventRule copyWith({
    FiberStateEvent? event,
    FiberStateEventEffect? Function()? effect,
    FiberHapticKind? Function()? haptic,
    FiberSoundRef? Function()? sound,
  }) => FiberStateEventRule(
    event: event ?? this.event,
    effect: effect == null ? this.effect : effect(),
    haptic: haptic == null ? this.haptic : haptic(),
    sound: sound == null ? this.sound : sound(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberStateEventRule merge(FiberStateEventRule? other) => other == null
      ? this
      : FiberStateEventRule(
          event: other.event,
          effect: other.effect ?? effect,
          haptic: other.haptic ?? haptic,
          sound: other.sound ?? sound,
        );

  @override
  void props(ParityProps props) => props
    ..value('event', event)
    ..value('effect', effect)
    ..value('haptic', haptic)
    ..value('sound', sound);
}
