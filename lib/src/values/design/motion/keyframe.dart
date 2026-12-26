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
import 'package:fiber_parity/fiber_parity.dart';

/// One step of a motion through keyframes: the value it reaches, its share of the time and how it gets there.
///
/// ```dart
/// MotionSpec.keyframes(keyframes: <Keyframe>[
///   Keyframe(value: 1.2, curve: Easing.easeOut),
///   Keyframe(value: 1, weight: 2),
/// ]);
/// ```
final class Keyframe with Parity {
  /// The value reached, where 0 is the start and 1 the end of the change; it may go past them.
  final double value;

  /// The share of the time this step takes, against the others; 1 when null.
  final double? weight;

  /// How the step moves, straight when null.
  final Easing? curve;

  /// The values given, the others left unset.
  const Keyframe({required this.value, this.weight, this.curve});

  /// These values with those given changed; a function given sets its value, to null too.
  Keyframe copyWith({double? value, double? Function()? weight, Easing? Function()? curve}) => Keyframe(
    value: value ?? this.value,
    weight: weight == null ? this.weight : weight(),
    curve: curve == null ? this.curve : curve(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  Keyframe merge(Keyframe? other) =>
      other == null ? this : Keyframe(value: other.value, weight: other.weight ?? weight, curve: other.curve ?? curve);

  @override
  void props(ParityProps props) => props
    ..value(name: 'value', value: value)
    ..value(name: 'weight', value: weight)
    ..value(name: 'curve', value: curve);
}
