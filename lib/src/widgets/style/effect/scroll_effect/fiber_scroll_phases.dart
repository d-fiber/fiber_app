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

import 'package:fiber_app/src/widgets/style/values/motion/fiber_transition_values.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// How a widget looks as it crosses the viewport: at the top, in the middle and at the bottom.
///
/// ```dart
/// FiberScrollPhases(top: FiberTransitionValues(opacity: 0, scale: 0.9), center: FiberTransitionValues(opacity: 1, scale: 1));
/// ```
final class FiberScrollPhases with Parity {
  /// The look at the top of the viewport.
  final FiberTransitionValues? top;

  /// The look in the middle of the viewport.
  final FiberTransitionValues? center;

  /// The look at the bottom of the viewport.
  final FiberTransitionValues? bottom;

  /// Each value left unset unless given.
  const FiberScrollPhases({this.top, this.center, this.bottom});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberScrollPhases copyWith({
    FiberTransitionValues? Function()? top,
    FiberTransitionValues? Function()? center,
    FiberTransitionValues? Function()? bottom,
  }) => FiberScrollPhases(
    top: top == null ? this.top : top(),
    center: center == null ? this.center : center(),
    bottom: bottom == null ? this.bottom : bottom(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberScrollPhases merge(FiberScrollPhases? other) => other == null
      ? this
      : FiberScrollPhases(top: other.top ?? top, center: other.center ?? center, bottom: other.bottom ?? bottom);

  @override
  void props(ParityProps props) => props
    ..value('top', top)
    ..value('center', center)
    ..value('bottom', bottom);
}
