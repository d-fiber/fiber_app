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

import 'package:fiber_app/src/widgets/style/context/fiber_states.dart';
import 'package:fiber_app/src/widgets/style/values/shadow/fiber_shadow_layers.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// The shadows of a widget, per state: outside of it, inside of it, or from an elevation.
///
/// ```dart
/// FiberShadowFacet(layers: FiberStates<FiberShadowLayers>(
///   normal: FiberShadowLayers(elevation: 2),
///   pressed: FiberShadowLayers(elevation: 0),
/// ));
/// ```
final class FiberShadowFacet with Parity {
  /// The shadows, per state.
  final FiberStates<FiberShadowLayers>? layers;

  /// Whether the shadows show only outside the widget, so that they do not darken a see-through widget.
  final bool? isKnockedOut;

  /// Each value left unset unless given.
  const FiberShadowFacet({this.layers, this.isKnockedOut});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberShadowFacet copyWith({FiberStates<FiberShadowLayers>? Function()? layers, bool? Function()? isKnockedOut}) =>
      FiberShadowFacet(
        layers: layers == null ? this.layers : layers(),
        isKnockedOut: isKnockedOut == null ? this.isKnockedOut : isKnockedOut(),
      );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberShadowFacet merge(FiberShadowFacet? other) => other == null
      ? this
      : FiberShadowFacet(layers: other.layers ?? layers, isKnockedOut: other.isKnockedOut ?? isKnockedOut);

  @override
  void props(ParityProps props) => props
    ..value('layers', layers)
    ..value('isKnockedOut', isKnockedOut);
}
