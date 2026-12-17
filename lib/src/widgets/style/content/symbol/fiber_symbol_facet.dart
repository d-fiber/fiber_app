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

import 'package:fiber_app/src/widgets/style/content/symbol/fiber_symbol_effect.dart';
import 'package:fiber_app/src/widgets/style/content/symbol/fiber_symbol_trigger.dart';
import 'package:fiber_app/src/widgets/style/content/symbol/fiber_symbol_variant.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// How the icons of a widget move and which form they take.
///
/// ```dart
/// FiberSymbolFacet(effect: FiberSymbolEffect.bounce, effectTrigger: FiberSymbolTrigger.onValueChange);
/// ```
final class FiberSymbolFacet with Parity {
  /// The animation the icons play.
  final FiberSymbolEffect? effect;

  /// When the icons play it.
  final FiberSymbolTrigger? effectTrigger;

  /// How many times the animation plays each time, once when null.
  final int? repeatCount;

  /// The form of the icons, such as filled.
  final FiberSymbolVariant? variant;

  /// Each value left unset unless given.
  const FiberSymbolFacet({this.effect, this.effectTrigger, this.repeatCount, this.variant});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberSymbolFacet copyWith({
    FiberSymbolEffect? Function()? effect,
    FiberSymbolTrigger? Function()? effectTrigger,
    int? Function()? repeatCount,
    FiberSymbolVariant? Function()? variant,
  }) => FiberSymbolFacet(
    effect: effect == null ? this.effect : effect(),
    effectTrigger: effectTrigger == null ? this.effectTrigger : effectTrigger(),
    repeatCount: repeatCount == null ? this.repeatCount : repeatCount(),
    variant: variant == null ? this.variant : variant(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberSymbolFacet merge(FiberSymbolFacet? other) => other == null
      ? this
      : FiberSymbolFacet(
          effect: other.effect ?? effect,
          effectTrigger: other.effectTrigger ?? effectTrigger,
          repeatCount: other.repeatCount ?? repeatCount,
          variant: other.variant ?? variant,
        );

  @override
  void props(ParityProps props) => props
    ..value('effect', effect)
    ..value('effectTrigger', effectTrigger)
    ..value('repeatCount', repeatCount)
    ..value('variant', variant);
}
