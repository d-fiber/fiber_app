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

import 'package:fiber_app/src/testing/common/random_seed.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/outcome/model_outcome.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/outcome/model_run_failure.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/outcome/model_test_failure.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/outcome/model_test_result.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/play/model_runner.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/search/model_shrinker.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/step/step_source.dart';
import 'package:flutter/foundation.dart';

// Draws the length of a run apart from its steps, so that a replayed run
// draws the same steps.
const _lengthSeedSalt = 0x2545F491;

/// The runs of one model test, stopping at the first failure, which it
/// shortens.
@internal
final class ModelFailureSearch<T extends ChangeNotifier> {
  /// Plays each run.
  final ModelRunner<T> runner;

  /// The seed of the test, from which every run draws its own.
  final int seed;

  /// The most runs played.
  final int runs;

  /// The most sequences replayed to shorten a failure.
  final int maxShrinks;

  /// A search of up to [runs] runs played by [runner] from [seed].
  const ModelFailureSearch({required this.runner, required this.seed, required this.runs, required this.maxShrinks});

  /// Plays the runs of up to [maxSteps] steps each, and returns the result
  /// with the first failure, shortened.
  Future<ModelTestResult> run(int maxSteps) async {
    final master = math.Random(seed);
    var totalSteps = 0;
    for (var run = 1; run <= runs; run++) {
      final runSeed = nextSeed(master);
      final length = 1 + math.Random(runSeed ^ _lengthSeedSalt).nextInt(maxSteps);
      final outcome = await runner.execute(GeneratedSteps<T>(random: math.Random(runSeed), length: length));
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
    final isReproducible = replay.isFailed;
    final shrinker = ModelShrinker<T>(runner: runner, failing: outcome, maxReplays: maxShrinks);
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
      isShrinkExhausted: shrinker.isExhausted,
      isReproducible: isReproducible,
    );
  }
}
