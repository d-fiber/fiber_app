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

import 'package:fiber_app/src/provider/testing/model_test/run/model_run_failure.dart';
import 'package:fiber_app/src/provider/testing/model_test/step/step_log.dart';
import 'package:flutter/foundation.dart';

/// A failing run of a model test, shortened to the fewest steps that still
/// fail.
///
/// [describe] gives the message the test fails with: what failed, the seed
/// and the steps with the values they drew, enough to replay it.
///
/// ```
/// notifierModelTest failed: invariant #1 failed after step 3 (clear)
///   Expected: <0>  Actual: <3>
/// Seed: 1 (run 4 of 200). Shrunk from 17 to 3 steps (41 replays):
///   1. add [pick=1]
///   2. add [pick=2]
///   3. clear
/// Re-run with seed: 1 to reproduce.
/// ```
@immutable
final class ModelTestFailure {
  /// Whether replaying the failing sequence failed again.
  ///
  /// If not, the notifier depends on something else than the actions (time,
  /// global state), and the sequence is not shortened.
  final bool reproducible;

  /// The seed of the test, to pass as `seed:` to replay it.
  final int seed;

  /// The failing run, from 1.
  final int run;

  /// The runs the test was asked for.
  final int runs;

  /// The number of steps of the failing run before it was shortened.
  final int originalLength;

  /// The number of sequences replayed to shorten it.
  final int replays;

  /// Whether shortening stopped at `maxShrinks` replays, so that a shorter
  /// failing sequence may exist.
  final bool shrinkExhausted;
  final ModelRunFailure _failure;
  final List<StepLog> _log;

  /// The failure of [run] made by the kit, shrunk to [_log].
  @internal
  const ModelTestFailure.fromRun({
    required this.seed,
    required this.run,
    required this.runs,
    required this.originalLength,
    required this.replays,
    required this._failure,
    required this._log,
    required this.shrinkExhausted,
    required this.reproducible,
  });

  /// The minimal failing sequence: the names of its actions, skipped steps
  /// excluded.
  List<String> get sequence => [
    for (final step in _log)
      if (step is PlayedStepLog) step.action,
  ];

  /// The minimal failing sequence, one line per step with its random draws.
  List<String> get steps => [for (final step in _log) step.describe()];

  /// What failed, such as `invariant #1 failed after step 3 (toggle)`.
  String get reason => _failure.reason;

  /// The error and its details (an `expect` message, a stack trace), empty
  /// when there are none.
  String get details => _failure.details ?? '';

  /// The message the test fails with (see the example on the class).
  String describe() {
    final buffer = StringBuffer('notifierModelTest failed: $reason\n');
    if (details.isNotEmpty) {
      buffer.writeln(_indent(text: details.trimRight(), indent: '  '));
    }
    buffer.writeln(_describeSequence());
    if (_log.isEmpty) {
      buffer.writeln('  (no step: build / dispose alone)');
    }
    for (var i = 0; i < _log.length; i++) {
      buffer.writeln('  ${i + 1}. ${_log[i].describe()}');
    }
    buffer.write('Re-run with seed: $seed to reproduce.');
    return buffer.toString();
  }

  @override
  String toString() => describe();

  String _describeSequence() {
    final origin = 'Seed: $seed (run $run of $runs).';
    if (!reproducible) {
      return '$origin Not shrunk: replaying the sequence did not fail again '
          '(a notifier depending on something else than the actions: time, '
          'global state...). The $originalLength steps:';
    }
    final length = sequence.length;
    return '$origin Shrunk from $originalLength to '
        '$length step${length == 1 ? '' : 's'} '
        '($replays replays${shrinkExhausted ? ', stopped at maxShrinks' : ''}):';
  }
}

String _indent({required String text, required String indent}) =>
    text.split('\n').map((line) => '$indent$line').join('\n');
