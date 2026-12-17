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
import 'package:fiber_app/src/widgets/style/values/shape/fiber_shape.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// The outline of a widget, which may change with the state and morphs from one to the next.
///
/// The outline also cuts the content, draws the border and the focus ring, and answers a touch:
///
/// ```dart
/// FiberShapeFacet(shape: FiberStates<FiberShape>.all(FiberRoundedShape(radius: BorderRadius.circular(Theme.radii.medium))));
/// ```
final class FiberShapeFacet with Parity {
  /// The outline, per state.
  final FiberStates<FiberShape>? shape;

  /// Each value left unset unless given.
  const FiberShapeFacet({this.shape});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberShapeFacet copyWith({FiberStates<FiberShape>? Function()? shape}) =>
      FiberShapeFacet(shape: shape == null ? this.shape : shape());

  /// These values, with each value [other] sets taking the place of the one here.
  FiberShapeFacet merge(FiberShapeFacet? other) => other == null ? this : FiberShapeFacet(shape: other.shape ?? shape);

  @override
  void props(ParityProps props) => props..value('shape', shape);
}
