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

import 'package:fiber_app/src/widgets/style/interaction/haptics/fiber_haptic_trigger.dart';
import 'package:fiber_app/src/widgets/style/values/haptic/fiber_haptic_kind.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// How a widget vibrates at one moment, such as a light tap when it is pressed.
///
/// ```dart
/// FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light);
/// ```
final class FiberHapticRule with Parity {
  /// The moment the device vibrates.
  final FiberHapticTrigger trigger;

  /// How it vibrates.
  final FiberHapticKind kind;

  /// How strong the vibration is, from 0 to 1, where the system lets it be set.
  final double? intensity;

  /// The values given, the others left unset.
  const FiberHapticRule({required this.trigger, required this.kind, this.intensity});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberHapticRule copyWith({FiberHapticTrigger? trigger, FiberHapticKind? kind, double? Function()? intensity}) =>
      FiberHapticRule(
        trigger: trigger ?? this.trigger,
        kind: kind ?? this.kind,
        intensity: intensity == null ? this.intensity : intensity(),
      );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberHapticRule merge(FiberHapticRule? other) => other == null
      ? this
      : FiberHapticRule(trigger: other.trigger, kind: other.kind, intensity: other.intensity ?? intensity);

  @override
  void props(ParityProps props) => props
    ..value('trigger', trigger)
    ..value('kind', kind)
    ..value('intensity', intensity);
}
