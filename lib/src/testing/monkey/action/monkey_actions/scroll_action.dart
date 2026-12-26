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

part of '../monkey_action.dart';

/// A drag of a hit-testable `Scrollable` along its axis, by up to 400
/// pixels either way.
@internal
final class ScrollAction extends MonkeyAction {
  /// The scroll action.
  const ScrollAction();

  @override
  int weightIn(MonkeyWeights weights) => weights.scroll;

  @override
  bool hasTargetIn(MonkeyTargets targets) => targets.scrollable.isNotEmpty;

  @override
  Future<void> perform({
    required MonkeyActionContext context,
    required MonkeyTargets targets,
    required String prefix,
  }) async {
    final target = context.pick(targets.scrollable);
    final scrollable = target.widget as Scrollable;
    final distance = (context.random.nextDouble() * 800 - 400).roundToDouble();
    final offset = switch (axisDirectionToAxis(scrollable.axisDirection)) {
      Axis.vertical => Offset(0, distance),
      Axis.horizontal => Offset(distance, 0),
    };
    final center = centerOf(target);
    context.log.add(
      '$prefix drag ${describeTarget(target)} at ${describePoint(center)} by '
      '${describePoint(offset)}',
    );
    await context.tester.dragFrom(center, offset);
  }
}
