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

import 'package:fiber_app/src/widgets/facets/effect/feedback/feedback_effect.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// The feedback a widget draws while it is touched, as a list of effects that combine; an empty list draws
/// none.
///
/// ```dart
/// FeedbackFacet(effects: <FeedbackEffect>[ScaleFeedback(scale: 0.96)]);
/// ```
final class FeedbackFacet with Parity {
  /// The effects, drawn together.
  final List<FeedbackEffect>? effects;

  /// Each value left unset unless given.
  const FeedbackFacet({this.effects});

  /// These values with those given changed; a function given sets its value, to null too.
  FeedbackFacet copyWith({List<FeedbackEffect>? Function()? effects}) =>
      FeedbackFacet(effects: effects == null ? this.effects : effects());

  /// These values, with each value [other] sets taking the place of the one here.
  FeedbackFacet merge(FeedbackFacet? other) => other == null ? this : FeedbackFacet(effects: other.effects ?? effects);

  @override
  void props(ParityProps props) => props..value(name: 'effects', value: effects);
}
