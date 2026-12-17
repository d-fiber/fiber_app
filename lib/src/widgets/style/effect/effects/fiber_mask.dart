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

import 'package:fiber_app/src/widgets/style/effect/effects/fiber_mask_composite.dart';
import 'package:fiber_app/src/widgets/style/effect/effects/fiber_mask_mode.dart';
import 'package:fiber_app/src/widgets/style/values/color/fiber_fill.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// A mask that shows part of a widget and hides the rest: its fill decides how much shows at each point.
///
/// ```dart
/// FiberMask(fill: FiberFill.gradient(LinearGradient(colors: <Color>[opaque, clear])), mode: FiberMaskMode.alpha);
/// ```
final class FiberMask with Parity {
  /// The mask: a gradient for a fading edge, an image for a cut-out.
  final FiberFill fill;

  /// Whether the opacity or the lightness of the fill decides, the opacity when null.
  final FiberMaskMode? mode;

  /// How the mask joins the masks below it, added when null.
  final FiberMaskComposite? composite;

  /// The values given, the others left unset.
  const FiberMask({required this.fill, this.mode, this.composite});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberMask copyWith({FiberFill? fill, FiberMaskMode? Function()? mode, FiberMaskComposite? Function()? composite}) =>
      FiberMask(
        fill: fill ?? this.fill,
        mode: mode == null ? this.mode : mode(),
        composite: composite == null ? this.composite : composite(),
      );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberMask merge(FiberMask? other) => other == null
      ? this
      : FiberMask(fill: other.fill, mode: other.mode ?? mode, composite: other.composite ?? composite);

  @override
  void props(ParityProps props) => props
    ..value('fill', fill)
    ..value('mode', mode)
    ..value('composite', composite);
}
