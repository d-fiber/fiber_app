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

import 'package:fiber_app/src/values/feedback/haptic/haptic_kind.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// One beat of a haptic pattern: when it plays, how and how strongly.
///
/// ```dart
/// HapticEvent(time: Duration(milliseconds: 80), kind: HapticKind.rigid, intensity: 0.6);
/// ```
final class HapticEvent with Parity {
  /// When the beat plays, from the start of the pattern.
  final Duration time;

  /// How the beat feels.
  final HapticKind kind;

  /// How strong the beat is, from 0 to 1.
  final double? intensity;

  /// How crisp the beat is, from 0, dull, to 1, sharp.
  final double? sharpness;

  /// The values given, the others left unset.
  const HapticEvent({required this.time, required this.kind, this.intensity, this.sharpness});

  /// These values with those given changed; a function given sets its value, to null too.
  HapticEvent copyWith({
    Duration? time,
    HapticKind? kind,
    double? Function()? intensity,
    double? Function()? sharpness,
  }) => HapticEvent(
    time: time ?? this.time,
    kind: kind ?? this.kind,
    intensity: intensity == null ? this.intensity : intensity(),
    sharpness: sharpness == null ? this.sharpness : sharpness(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  HapticEvent merge(HapticEvent? other) => other == null
      ? this
      : HapticEvent(
          time: other.time,
          kind: other.kind,
          intensity: other.intensity ?? intensity,
          sharpness: other.sharpness ?? sharpness,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'time', value: time)
    ..value(name: 'kind', value: kind)
    ..value(name: 'intensity', value: intensity)
    ..value(name: 'sharpness', value: sharpness);
}
