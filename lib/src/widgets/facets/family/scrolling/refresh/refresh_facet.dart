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

import 'package:fiber_app/src/widgets/facets/family/scrolling/refresh/refresh_kind.dart';
import 'package:fiber_app/src/widgets/facets/family/scrolling/refresh/refresh_trigger_mode.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The pull to refresh of a list.
///
/// ```dart
/// RefreshFacet(kind: RefreshKind.material, color: Theme.colors.action.primary);
/// ```
final class RefreshFacet with Parity {
  /// The look of the indicator.
  final RefreshKind? kind;

  /// The color of the indicator.
  final Color? color;

  /// The color behind the indicator.
  final Color? backgroundColor;

  /// How far down the indicator rests while the list refreshes.
  final double? displacement;

  /// How far from the top the indicator starts.
  final double? edgeOffset;

  /// How far the list is pulled before it refreshes.
  final double? triggerDistance;

  /// The width of the line of the indicator.
  final double? strokeWidth;

  /// Where the pull may start.
  final RefreshTriggerMode? triggerMode;

  /// Each value left unset unless given.
  const RefreshFacet({
    this.kind,
    this.color,
    this.backgroundColor,
    this.displacement,
    this.edgeOffset,
    this.triggerDistance,
    this.strokeWidth,
    this.triggerMode,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  RefreshFacet copyWith({
    RefreshKind? Function()? kind,
    Color? Function()? color,
    Color? Function()? backgroundColor,
    double? Function()? displacement,
    double? Function()? edgeOffset,
    double? Function()? triggerDistance,
    double? Function()? strokeWidth,
    RefreshTriggerMode? Function()? triggerMode,
  }) => RefreshFacet(
    kind: kind == null ? this.kind : kind(),
    color: color == null ? this.color : color(),
    backgroundColor: backgroundColor == null ? this.backgroundColor : backgroundColor(),
    displacement: displacement == null ? this.displacement : displacement(),
    edgeOffset: edgeOffset == null ? this.edgeOffset : edgeOffset(),
    triggerDistance: triggerDistance == null ? this.triggerDistance : triggerDistance(),
    strokeWidth: strokeWidth == null ? this.strokeWidth : strokeWidth(),
    triggerMode: triggerMode == null ? this.triggerMode : triggerMode(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  RefreshFacet merge(RefreshFacet? other) => other == null
      ? this
      : RefreshFacet(
          kind: other.kind ?? kind,
          color: other.color ?? color,
          backgroundColor: other.backgroundColor ?? backgroundColor,
          displacement: other.displacement ?? displacement,
          edgeOffset: other.edgeOffset ?? edgeOffset,
          triggerDistance: other.triggerDistance ?? triggerDistance,
          strokeWidth: other.strokeWidth ?? strokeWidth,
          triggerMode: other.triggerMode ?? triggerMode,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'kind', value: kind)
    ..value(name: 'color', value: color)
    ..value(name: 'backgroundColor', value: backgroundColor)
    ..value(name: 'displacement', value: displacement)
    ..value(name: 'edgeOffset', value: edgeOffset)
    ..value(name: 'triggerDistance', value: triggerDistance)
    ..value(name: 'strokeWidth', value: strokeWidth)
    ..value(name: 'triggerMode', value: triggerMode);
}
