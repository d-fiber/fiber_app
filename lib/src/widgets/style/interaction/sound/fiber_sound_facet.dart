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

import 'package:fiber_app/src/widgets/style/interaction/sound/fiber_sound_rule.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// The sounds a widget plays, such as a click on a toggle.
///
/// ```dart
/// FiberSoundFacet(rules: <FiberSoundRule>[
///   FiberSoundRule(trigger: FiberSoundTrigger.toggleOn, sound: FiberSoundRef.system(FiberSystemSound.click)),
/// ]);
/// ```
final class FiberSoundFacet with Parity {
  /// The sound played at each moment.
  final List<FiberSoundRule>? rules;

  /// The volume of the sounds, from 0 to 1.
  final double? volume;

  /// Whether the sounds stay quiet while the device is set to silent.
  ///
  /// Until Fiber reads the silent mode of the system, the sounds play anyway.
  final bool? isSilentModeRespected;

  /// Each value left unset unless given.
  const FiberSoundFacet({this.rules, this.volume, this.isSilentModeRespected});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberSoundFacet copyWith({
    List<FiberSoundRule>? Function()? rules,
    double? Function()? volume,
    bool? Function()? isSilentModeRespected,
  }) => FiberSoundFacet(
    rules: rules == null ? this.rules : rules(),
    volume: volume == null ? this.volume : volume(),
    isSilentModeRespected: isSilentModeRespected == null ? this.isSilentModeRespected : isSilentModeRespected(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberSoundFacet merge(FiberSoundFacet? other) => other == null
      ? this
      : FiberSoundFacet(
          rules: other.rules ?? rules,
          volume: other.volume ?? volume,
          isSilentModeRespected: other.isSilentModeRespected ?? isSilentModeRespected,
        );

  @override
  void props(ParityProps props) => props
    ..value('rules', rules)
    ..value('volume', volume)
    ..value('isSilentModeRespected', isSilentModeRespected);
}
