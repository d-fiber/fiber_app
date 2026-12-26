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

/// A pump of a random duration, from 0 to the longest pump.
///
/// Always possible and of weight at least 1, so that the monkey has something
/// to do on a screen without targets.
@internal
final class PumpAction extends MonkeyAction {
  /// The pump action.
  const PumpAction();

  @override
  int weightIn(MonkeyWeights weights) => math.max(weights.pump, 1);

  @override
  bool hasTargetIn(MonkeyTargets targets) => true;

  @override
  Future<void> perform({
    required MonkeyActionContext context,
    required MonkeyTargets targets,
    required String prefix,
  }) async {
    final maxPump = context.maxPump;
    final durations = [
      Duration.zero,
      const Duration(milliseconds: 16),
      const Duration(milliseconds: 100),
      const Duration(milliseconds: 300),
      const Duration(seconds: 1),
      maxPump,
    ].where((duration) => duration <= maxPump).toList();
    final duration = context.pick(durations);
    context.log.add('$prefix pump ${formatMilliseconds(duration)}');
    await context.tester.pump(duration);
  }
}
