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

import 'package:fiber_app/src/widgets/facets/effect/attention/attention_kind.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// A motion that draws the eye to a widget, such as the ping of a new badge.
///
/// A motion that does not stop is hard to bear: it stops after a while unless it is essential:
///
/// ```dart
/// AttentionFacet(kind: AttentionKind.ping, interval: Duration(seconds: 2), stopAfter: Duration(seconds: 5));
/// ```
final class AttentionFacet with Parity {
  /// The motion.
  final AttentionKind? kind;

  /// The time between two plays of the motion.
  final Duration? interval;

  /// How many times the motion plays, until it stops when null.
  final int? repeatCount;

  /// How long the motion goes on before it stops.
  final Duration? stopAfter;

  /// Whether the motion stays when the system asks for less.
  final bool? isEssential;

  /// Each value left unset unless given.
  const AttentionFacet({this.kind, this.interval, this.repeatCount, this.stopAfter, this.isEssential});

  /// These values with those given changed; a function given sets its value, to null too.
  AttentionFacet copyWith({
    AttentionKind? Function()? kind,
    Duration? Function()? interval,
    int? Function()? repeatCount,
    Duration? Function()? stopAfter,
    bool? Function()? isEssential,
  }) => AttentionFacet(
    kind: kind == null ? this.kind : kind(),
    interval: interval == null ? this.interval : interval(),
    repeatCount: repeatCount == null ? this.repeatCount : repeatCount(),
    stopAfter: stopAfter == null ? this.stopAfter : stopAfter(),
    isEssential: isEssential == null ? this.isEssential : isEssential(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  AttentionFacet merge(AttentionFacet? other) => other == null
      ? this
      : AttentionFacet(
          kind: other.kind ?? kind,
          interval: other.interval ?? interval,
          repeatCount: other.repeatCount ?? repeatCount,
          stopAfter: other.stopAfter ?? stopAfter,
          isEssential: other.isEssential ?? isEssential,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'kind', value: kind)
    ..value(name: 'interval', value: interval)
    ..value(name: 'repeatCount', value: repeatCount)
    ..value(name: 'stopAfter', value: stopAfter)
    ..value(name: 'isEssential', value: isEssential);
}
