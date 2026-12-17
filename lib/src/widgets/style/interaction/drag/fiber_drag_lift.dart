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

import 'package:fiber_app/src/widgets/style/values/shadow/fiber_shadow_layers.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// How a widget looks while it is lifted to be dragged.
///
/// ```dart
/// FiberDragLift(scale: 1.05, shadow: FiberShadowLayers(elevation: 8));
/// ```
final class FiberDragLift with Parity {
  /// The size of the lifted widget, 1 being its own size.
  final double? scale;

  /// The shadows of the lifted widget.
  final FiberShadowLayers? shadow;

  /// The opacity of the lifted widget.
  final double? opacity;

  /// Each value left unset unless given.
  const FiberDragLift({this.scale, this.shadow, this.opacity});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberDragLift copyWith({
    double? Function()? scale,
    FiberShadowLayers? Function()? shadow,
    double? Function()? opacity,
  }) => FiberDragLift(
    scale: scale == null ? this.scale : scale(),
    shadow: shadow == null ? this.shadow : shadow(),
    opacity: opacity == null ? this.opacity : opacity(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberDragLift merge(FiberDragLift? other) => other == null
      ? this
      : FiberDragLift(scale: other.scale ?? scale, shadow: other.shadow ?? shadow, opacity: other.opacity ?? opacity);

  @override
  void props(ParityProps props) => props
    ..value('scale', scale)
    ..value('shadow', shadow)
    ..value('opacity', opacity);
}
