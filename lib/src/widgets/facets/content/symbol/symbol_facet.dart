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

import 'package:fiber_app/src/widgets/facets/content/symbol/symbol_effect.dart';
import 'package:fiber_app/src/widgets/facets/content/symbol/symbol_trigger.dart';
import 'package:fiber_app/src/widgets/facets/content/symbol/symbol_variant.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// How the icons of a widget move and which form they take.
///
/// ```dart
/// SymbolFacet(effect: SymbolEffect.bounce, effectTrigger: SymbolTrigger.onValueChange);
/// ```
final class SymbolFacet with Parity {
  /// The animation the icons play.
  final SymbolEffect? effect;

  /// When the icons play it.
  final SymbolTrigger? effectTrigger;

  /// How many times the animation plays each time, once when null.
  final int? repeatCount;

  /// The form of the icons, such as filled.
  final SymbolVariant? variant;

  /// Each value left unset unless given.
  const SymbolFacet({this.effect, this.effectTrigger, this.repeatCount, this.variant});

  /// These values with those given changed; a function given sets its value, to null too.
  SymbolFacet copyWith({
    SymbolEffect? Function()? effect,
    SymbolTrigger? Function()? effectTrigger,
    int? Function()? repeatCount,
    SymbolVariant? Function()? variant,
  }) => SymbolFacet(
    effect: effect == null ? this.effect : effect(),
    effectTrigger: effectTrigger == null ? this.effectTrigger : effectTrigger(),
    repeatCount: repeatCount == null ? this.repeatCount : repeatCount(),
    variant: variant == null ? this.variant : variant(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  SymbolFacet merge(SymbolFacet? other) => other == null
      ? this
      : SymbolFacet(
          effect: other.effect ?? effect,
          effectTrigger: other.effectTrigger ?? effectTrigger,
          repeatCount: other.repeatCount ?? repeatCount,
          variant: other.variant ?? variant,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'effect', value: effect)
    ..value(name: 'effectTrigger', value: effectTrigger)
    ..value(name: 'repeatCount', value: repeatCount)
    ..value(name: 'variant', value: variant);
}
