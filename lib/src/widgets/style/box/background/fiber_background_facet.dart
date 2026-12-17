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

import 'package:fiber_app/src/widgets/style/box/background/fiber_paint_area.dart';
import 'package:fiber_app/src/widgets/style/context/fiber_states.dart';
import 'package:fiber_app/src/widgets/style/values/color/fiber_fill.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// What a widget is painted with under its content, per state: a color, a gradient, an image or several of them.
///
/// ```dart
/// FiberBackgroundFacet(fill: FiberStates<FiberFill>(normal: FiberFill.color(primary), disabled: FiberFill.color(muted)));
/// ```
final class FiberBackgroundFacet with Parity {
  /// What the background is painted with, per state.
  final FiberStates<FiberFill>? fill;

  /// How the background blends with what lies behind the widget.
  final BlendMode? blendMode;

  /// How far the background reaches: under the border, up to it, or within the padding.
  final FiberPaintArea? area;

  /// Whether the blends inside the widget stay inside it, rather than mixing with what lies behind.
  final bool? isIsolated;

  /// Whether the background stays still while the widget scrolls, so that it runs on from one card to the next.
  final bool? isFixedToViewport;

  /// Each value left unset unless given.
  const FiberBackgroundFacet({this.fill, this.blendMode, this.area, this.isIsolated, this.isFixedToViewport});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberBackgroundFacet copyWith({
    FiberStates<FiberFill>? Function()? fill,
    BlendMode? Function()? blendMode,
    FiberPaintArea? Function()? area,
    bool? Function()? isIsolated,
    bool? Function()? isFixedToViewport,
  }) => FiberBackgroundFacet(
    fill: fill == null ? this.fill : fill(),
    blendMode: blendMode == null ? this.blendMode : blendMode(),
    area: area == null ? this.area : area(),
    isIsolated: isIsolated == null ? this.isIsolated : isIsolated(),
    isFixedToViewport: isFixedToViewport == null ? this.isFixedToViewport : isFixedToViewport(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberBackgroundFacet merge(FiberBackgroundFacet? other) => other == null
      ? this
      : FiberBackgroundFacet(
          fill: other.fill ?? fill,
          blendMode: other.blendMode ?? blendMode,
          area: other.area ?? area,
          isIsolated: other.isIsolated ?? isIsolated,
          isFixedToViewport: other.isFixedToViewport ?? isFixedToViewport,
        );

  @override
  void props(ParityProps props) => props
    ..value('fill', fill)
    ..value('blendMode', blendMode)
    ..value('area', area)
    ..value('isIsolated', isIsolated)
    ..value('isFixedToViewport', isFixedToViewport);
}
