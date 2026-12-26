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

part of '../easing.dart';

/// Jumps from 0 to 1 in steps.
final class StepsEasing extends Easing {
  /// The number of steps, 1 or more.
  final int count;

  /// Where the jumps fall, at the end of each step when null.
  final StepJump? jump;

  /// [count] steps.
  const StepsEasing({required this.count, this.jump}) : assert(count >= 1, 'A stepped curve has 1 step or more.');

  @override
  double transform(double t) => transformInternal(t);

  @override
  double transformInternal(double t) {
    final jump = this.jump ?? StepJump.end;
    final jumps = switch (jump) {
      StepJump.none => count - 1,
      StepJump.start || StepJump.end => count,
      StepJump.both => count + 1,
    };
    if (jumps <= 0) return t < 1 ? 0 : 1;
    var step = (t * count).floor();
    if (jump == StepJump.start || jump == StepJump.both) step += 1;
    if (step < 0) step = 0;
    if (step > jumps) step = jumps;
    return step / jumps;
  }

  /// This curve with the values given changed; a function given sets its
  /// value, to null too.
  StepsEasing copyWith({int? count, StepJump? Function()? jump}) =>
      StepsEasing(count: count ?? this.count, jump: jump == null ? this.jump : jump());

  @override
  void props(ParityProps props) => props
    ..value(name: 'count', value: count)
    ..value(name: 'jump', value: jump);
}
