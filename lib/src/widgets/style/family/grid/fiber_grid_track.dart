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

import 'package:fiber_app/src/widgets/style/family/grid/fiber_grid_track_kind.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// The size of one column or one row of a grid.
///
/// ```dart
/// FiberGridFacet(columnTracks: <FiberGridTrack>[
///   FiberGridTrack(kind: FiberGridTrackKind.fixed, value: 72),
///   FiberGridTrack(kind: FiberGridTrackKind.fraction, value: 1),
/// ]);
/// ```
final class FiberGridTrack with Parity {
  /// How the track takes its size.
  final FiberGridTrackKind kind;

  /// The size in logical pixels, or the share for a fraction.
  final double? value;

  /// The smallest size of a min-max track, in logical pixels.
  final double? min;

  /// The share of the room left a min-max track takes at most.
  final double? max;

  /// The values given, the others left unset.
  const FiberGridTrack({required this.kind, this.value, this.min, this.max});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberGridTrack copyWith({
    FiberGridTrackKind? kind,
    double? Function()? value,
    double? Function()? min,
    double? Function()? max,
  }) => FiberGridTrack(
    kind: kind ?? this.kind,
    value: value == null ? this.value : value(),
    min: min == null ? this.min : min(),
    max: max == null ? this.max : max(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberGridTrack merge(FiberGridTrack? other) => other == null
      ? this
      : FiberGridTrack(kind: other.kind, value: other.value ?? value, min: other.min ?? min, max: other.max ?? max);

  @override
  void props(ParityProps props) => props
    ..value('kind', kind)
    ..value('value', value)
    ..value('min', min)
    ..value('max', max);
}
