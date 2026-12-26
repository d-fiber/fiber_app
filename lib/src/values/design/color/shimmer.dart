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

import 'package:fiber_app/src/values/design/color/shimmer_mode.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The light that sweeps over a placeholder, or the pulse that fades it, while its content loads.
///
/// ```dart
/// Shimmer(baseColor: Theme.colors.skeleton.base, highlightColor: Theme.colors.skeleton.highlight);
/// ```
final class Shimmer with Parity {
  /// The color of the placeholder.
  final Color? baseColor;

  /// The color of the light that sweeps over it, or that it pulses to.
  final Color? highlightColor;

  /// How long one sweep or one pulse takes.
  final Duration? period;

  /// Whether the light sweeps across or down, across when null.
  final Axis? direction;

  /// Whether the light sweeps from the end to the start.
  final bool? isReversed;

  /// Whether the light sweeps or the placeholder pulses, a sweep when null.
  final ShimmerMode? mode;

  /// Each value left unset unless given.
  const Shimmer({this.baseColor, this.highlightColor, this.period, this.direction, this.isReversed, this.mode});

  /// These values with those given changed; a function given sets its value, to null too.
  Shimmer copyWith({
    Color? Function()? baseColor,
    Color? Function()? highlightColor,
    Duration? Function()? period,
    Axis? Function()? direction,
    bool? Function()? isReversed,
    ShimmerMode? Function()? mode,
  }) => Shimmer(
    baseColor: baseColor == null ? this.baseColor : baseColor(),
    highlightColor: highlightColor == null ? this.highlightColor : highlightColor(),
    period: period == null ? this.period : period(),
    direction: direction == null ? this.direction : direction(),
    isReversed: isReversed == null ? this.isReversed : isReversed(),
    mode: mode == null ? this.mode : mode(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  Shimmer merge(Shimmer? other) => other == null
      ? this
      : Shimmer(
          baseColor: other.baseColor ?? baseColor,
          highlightColor: other.highlightColor ?? highlightColor,
          period: other.period ?? period,
          direction: other.direction ?? direction,
          isReversed: other.isReversed ?? isReversed,
          mode: other.mode ?? mode,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'baseColor', value: baseColor)
    ..value(name: 'highlightColor', value: highlightColor)
    ..value(name: 'period', value: period)
    ..value(name: 'direction', value: direction)
    ..value(name: 'isReversed', value: isReversed)
    ..value(name: 'mode', value: mode);
}
