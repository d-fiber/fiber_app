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

part of '../feedback_effect.dart';

/// The widget stretches along the drag of the finger, as soft glass does.
final class SquishFeedback extends FeedbackEffect {
  /// How far the widget stretches, from 0 to 1.
  final double? amount;

  /// How the widget stretches and comes back.
  final MotionSpec? motion;

  /// The values given, the others left unset.
  const SquishFeedback({this.amount, this.motion});

  /// These values with those given changed; a function given sets its value, to null too.
  SquishFeedback copyWith({double? Function()? amount, MotionSpec? Function()? motion}) =>
      SquishFeedback(amount: amount == null ? this.amount : amount(), motion: motion == null ? this.motion : motion());

  @override
  void props(ParityProps props) => props
    ..value(name: 'amount', value: amount)
    ..value(name: 'motion', value: motion);
}
