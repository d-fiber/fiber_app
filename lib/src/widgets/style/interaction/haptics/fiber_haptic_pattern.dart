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

import 'package:fiber_app/src/widgets/style/interaction/haptics/fiber_haptic_event.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// A haptic signature of the app: beats played one after the other.
///
/// Until the haptic channel of Fiber plays it, each beat plays the nearest vibration Flutter has, at its time:
///
/// ```dart
/// FiberHapticPattern(events: <FiberHapticEvent>[
///   FiberHapticEvent(time: Duration.zero, kind: FiberHapticKind.light),
///   FiberHapticEvent(time: Duration(milliseconds: 90), kind: FiberHapticKind.heavy),
/// ]);
/// ```
final class FiberHapticPattern with Parity {
  /// The beats, in the order of their time.
  final List<FiberHapticEvent> events;

  /// The values given, the others left unset.
  const FiberHapticPattern({required this.events});

  /// How long the pattern lasts: the time of its last beat.
  Duration get duration =>
      events.fold<Duration>(Duration.zero, (longest, event) => event.time > longest ? event.time : longest);

  /// These values with those given changed; a function given sets its value, to null too.
  FiberHapticPattern copyWith({List<FiberHapticEvent>? events}) => FiberHapticPattern(events: events ?? this.events);

  /// These values, with each value [other] sets taking the place of the one here.
  FiberHapticPattern merge(FiberHapticPattern? other) =>
      other == null ? this : FiberHapticPattern(events: other.events);

  @override
  void props(ParityProps props) => props..value('events', events);
}
