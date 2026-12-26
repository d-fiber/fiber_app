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

import 'package:fiber_app/src/values/design/geometry/adaptive_offset.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// How a widget looks when it starts to appear or ends disappearing: faded, smaller, moved, blurred or turned.
///
/// ```dart
/// TransitionValues(opacity: 0, scale: 0.9, offset: AdaptiveOffset(dx: 0, dy: 0.1, isFractional: true));
/// ```
final class TransitionValues with Parity {
  /// The opacity, from 0, invisible, to 1, as it is.
  final double? opacity;

  /// The size as a factor.
  final double? scale;

  /// The move, in logical pixels or as a share of the size.
  final AdaptiveOffset? offset;

  /// The blur, in logical pixels.
  final double? blur;

  /// The turn, in turns clockwise.
  final double? rotationTurns;

  /// Each value left unset unless given.
  const TransitionValues({this.opacity, this.scale, this.offset, this.blur, this.rotationTurns});

  /// These values with those given changed; a function given sets its value, to null too.
  TransitionValues copyWith({
    double? Function()? opacity,
    double? Function()? scale,
    AdaptiveOffset? Function()? offset,
    double? Function()? blur,
    double? Function()? rotationTurns,
  }) => TransitionValues(
    opacity: opacity == null ? this.opacity : opacity(),
    scale: scale == null ? this.scale : scale(),
    offset: offset == null ? this.offset : offset(),
    blur: blur == null ? this.blur : blur(),
    rotationTurns: rotationTurns == null ? this.rotationTurns : rotationTurns(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  TransitionValues merge(TransitionValues? other) => other == null
      ? this
      : TransitionValues(
          opacity: other.opacity ?? opacity,
          scale: other.scale ?? scale,
          offset: other.offset ?? offset,
          blur: other.blur ?? blur,
          rotationTurns: other.rotationTurns ?? rotationTurns,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'opacity', value: opacity)
    ..value(name: 'scale', value: scale)
    ..value(name: 'offset', value: offset)
    ..value(name: 'blur', value: blur)
    ..value(name: 'rotationTurns', value: rotationTurns);
}
