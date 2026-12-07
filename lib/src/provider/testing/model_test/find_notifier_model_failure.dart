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

import 'dart:math' as math;

import 'package:fiber_app/src/provider/testing/model_test/model_test_failure.dart';
import 'package:fiber_app/src/provider/testing/model_test/model_test_result.dart';
import 'package:fiber_app/src/provider/testing/model_test/notifier_action.dart';
import 'package:fiber_app/src/provider/testing/model_test/notifier_invariant.dart';
import 'package:fiber_app/src/provider/testing/model_test/notifier_snapshot.dart';
import 'package:fiber_app/src/provider/testing/model_test/run/model_outcome.dart';
import 'package:fiber_app/src/provider/testing/model_test/run/model_run_failure.dart';
import 'package:fiber_app/src/provider/testing/model_test/run/model_run_mode.dart';
import 'package:fiber_app/src/provider/testing/model_test/run/model_runner.dart';
import 'package:fiber_app/src/provider/testing/model_test/run/model_settings.dart';
import 'package:fiber_app/src/provider/testing/model_test/step/model_shrinker.dart';
import 'package:fiber_app/src/provider/testing/model_test/step/step_source.dart';
import 'package:flutter/foundation.dart';

/// Runs a model test like `runNotifierModelTest`, but returns the failure in
/// [ModelTestResult.failure] instead of failing the test.
///
/// Use it to test a model test itself: plant a bug in a notifier and check
/// the shortest sequence that finds it. The parameters are those of
/// `notifierModelTest`.
///
/// ```dart
/// final result = await findNotifierModelFailure<CartVM>(
///   build: () => CartVM(buggy: true),
///   actions: cartActions,
///   invariants: [totalInvariant],
///   seed: 1,
/// );
/// expect(result.failure?.sequence, ['add', 'add', 'clear']);
/// ```
Future<ModelTestResult> findNotifierModelFailure<T extends ChangeNotifier>({
  required T Function() build,
  required List<NotifierAction<T>> actions,
  List<NotifierInvariant<T>> invariants = const [],
  int runs = 100,
  int maxSteps = 30,
  int? seed,
  bool fakeAsync = false,
  Duration? maxElapse,
  bool checkNotifyAfterDispose = true,
  bool checkUnhandledErrors = true,
  bool checkPendingTimers = true,
  bool checkLeaks = false,
  NotifierSnapshot<T>? uselessNotifySnapshot,
  int maxShrinks = 2000,
}) async {
  assert(actions.isNotEmpty, 'notifierModelTest: no actions');
  assert(
    actions.map((action) => action.name).toSet().length == actions.length,
    'notifierModelTest: action names must be unique',
  );
  assert(
    maxElapse == null || fakeAsync,
    'notifierModelTest: maxElapse needs fakeAsync: true',
  );
  assert(runs > 0 && maxSteps > 0, 'runs and maxSteps must be positive');
  final actualSeed = seed ?? math.Random().nextInt(1 << 32);
  final mode = ModelRunMode.of(fakeAsync: fakeAsync, maxElapse: maxElapse);
  final search = _FailureSearch<T>(
    runner: ModelRunner<T>(
      settings: ModelSettings<T>(
        build: build,
        actions: actions,
        invariants: invariants,
        maxElapse: mode.maxElapse,
        checkNotifyAfterDispose: checkNotifyAfterDispose,
        checkUnhandledErrors: checkUnhandledErrors,
        checkPendingTimers: checkPendingTimers,
        checkLeaks: checkLeaks,
        uselessNotifySnapshot: uselessNotifySnapshot,
      ),
      mode: mode,
    ),
    seed: actualSeed,
    runs: runs,
    maxShrinks: maxShrinks,
  );
  return search.run(maxSteps);
}

// Draws the length of a run apart from its steps, so that a replayed run
// draws the same steps.
const _lengthSeedSalt = 0x2545F491;

/// The runs of one model test, stopping at the first failure.
final class _FailureSearch<T extends ChangeNotifier> {
  final ModelRunner<T> runner;
  final int seed;
  final int runs;
  final int maxShrinks;

  _FailureSearch({
    required this.runner,
    required this.seed,
    required this.runs,
    required this.maxShrinks,
  });

  Future<ModelTestResult> run(int maxSteps) async {
    final master = math.Random(seed);
    var totalSteps = 0;
    for (var run = 1; run <= runs; run++) {
      final runSeed = master.nextInt(1 << 32);
      final length =
          1 + math.Random(runSeed ^ _lengthSeedSalt).nextInt(maxSteps);
      final outcome = await runner.execute(
        GeneratedSteps<T>(random: math.Random(runSeed), length: length),
      );
      totalSteps += outcome.steps.length;
      if (outcome.failure case final failure?) {
        return ModelTestResult.fromRuns(
          seed: seed,
          runs: run,
          steps: totalSteps,
          failure: await _shrink(outcome: outcome, failure: failure, run: run),
        );
      }
    }
    return ModelTestResult.fromRuns(seed: seed, runs: runs, steps: totalSteps);
  }

  /// [outcome], the failure of [run], shortened if replaying it fails again.
  Future<ModelTestFailure> _shrink({
    required ModelOutcome<T> outcome,
    required ModelRunFailure failure,
    required int run,
  }) async {
    final replay = await runner.execute(ReplayedSteps<T>(outcome.steps));
    final isReproducible = replay.hasFailed;
    final shrinker = ModelShrinker<T>(
      runner: runner,
      failing: outcome,
      maxReplays: maxShrinks,
    );
    if (isReproducible) {
      await shrinker.shrink();
    }
    final shrunk = shrinker.best;
    return ModelTestFailure.fromRun(
      seed: seed,
      run: run,
      runs: runs,
      originalLength: outcome.steps.length,
      replays: isReproducible ? shrinker.replays : 1,
      failure: shrunk.failure ?? failure,
      log: shrunk.log,
      shrinkExhausted: shrinker.isExhausted,
      reproducible: isReproducible,
    );
  }
}
