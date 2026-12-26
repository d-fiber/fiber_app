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

part of '../step_source.dart';

/// Steps drawn with [random] among the actions enabled at each step.
///
/// The run stops early when no action is enabled.
@internal
final class GeneratedSteps<T extends ChangeNotifier> extends StepSource<T> {
  /// The generator choosing the actions and the seed of each step.
  final math.Random random;
  @override
  final int length;

  /// Up to [length] steps drawn with [random].
  const GeneratedSteps({required this.random, required this.length});

  @override
  Future<bool> playStep({required StepPlayer<T> run, required T notifier, required int index}) async {
    final enabled = run.enabledActions(notifier);
    if (enabled.isEmpty) return false;
    final action = pickWeighted(random: random, choices: enabled, weightOf: (action) => action.weight);
    final step = ModelStep<T>(action: action, seed: nextSeed(random));
    await run.playAction(notifier: notifier, action: action, step: step);
    return true;
  }
}
