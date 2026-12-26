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

/// A bounce: the widget shrinks while it is held and springs back, played whole even for a short tap.
final class ScaleFeedback extends FeedbackEffect {
  /// The size the widget shrinks to, 1 being its own size.
  final double? scale;

  /// How the widget shrinks and springs back.
  final MotionSpec? motion;

  /// The values given, the others left unset.
  const ScaleFeedback({this.scale, this.motion});

  /// These values with those given changed; a function given sets its value, to null too.
  ScaleFeedback copyWith({double? Function()? scale, MotionSpec? Function()? motion}) =>
      ScaleFeedback(scale: scale == null ? this.scale : scale(), motion: motion == null ? this.motion : motion());

  @override
  void props(ParityProps props) => props
    ..value(name: 'scale', value: scale)
    ..value(name: 'motion', value: motion);
}
