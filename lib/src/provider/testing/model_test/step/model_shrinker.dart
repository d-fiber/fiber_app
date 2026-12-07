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

import 'package:fiber_app/src/provider/testing/model_test/run/model_outcome.dart';
import 'package:fiber_app/src/provider/testing/model_test/run/model_runner.dart';
import 'package:fiber_app/src/provider/testing/model_test/step/model_step.dart';
import 'package:fiber_app/src/provider/testing/model_test/step/step_log.dart';
import 'package:fiber_app/src/provider/testing/model_test/step/step_source.dart';
import 'package:flutter/foundation.dart';

/// Shrinks a failing sequence to a minimal one that still fails.
///
/// A random sequence of 30 steps rarely says what went wrong; the 3 steps
/// that matter do. [shrink] removes chunks of steps (halves, quarters, down
/// to single steps) while the sequence still fails, then drops the skipped
/// steps, replaying at most [maxReplays] sequences.
@internal
final class ModelShrinker<T extends ChangeNotifier> {
  final ModelRunner<T> _runner;

  /// The most sequences replayed before giving up.
  final int maxReplays;
  ModelOutcome<T> _best;
  List<ModelStep<T>> _current;
  int _replays = 0;
  bool _isExhausted = false;

  /// A shrinker of [failing], replaying with [_runner].
  ModelShrinker({
    required this._runner,
    required ModelOutcome<T> failing,
    required this.maxReplays,
  }) : _best = failing,
       _current = failing.relevantSteps;

  /// The shortest failing run found so far.
  ModelOutcome<T> get best => _best;

  /// The number of sequences replayed so far.
  int get replays => _replays;

  /// Whether shrinking stopped at [maxReplays].
  bool get isExhausted => _isExhausted;

  /// Shrinks the failing sequence into [best].
  Future<void> shrink() async {
    var chunk = math.max(1, _current.length ~/ 2);
    // A sequence of length 0 may fail too (build and dispose alone).
    if (_current.isNotEmpty) {
      await _attempt(const []);
    }
    while (_current.isNotEmpty && !_isExhausted) {
      final hasRemoved = await _removeChunks(chunk);
      if (chunk == 1 && !hasRemoved) break;
      chunk = hasRemoved
          ? math.max(1, math.min(chunk, _current.length ~/ 2))
          : math.max(1, chunk ~/ 2);
    }
    await _dropSkippedSteps();
  }

  /// Removes every chunk of [chunk] steps whose removal still fails;
  /// returns whether one was removed.
  Future<bool> _removeChunks(int chunk) async {
    var hasRemoved = false;
    var i = 0;
    while (i < _current.length && !_isExhausted) {
      final candidate = [..._current.take(i), ..._current.skip(i + chunk)];
      if (await _attempt(candidate)) {
        hasRemoved = true;
      } else {
        i += chunk;
      }
    }
    return hasRemoved;
  }

  /// Drops the skipped steps, which did nothing, if the sequence still
  /// fails without them.
  Future<void> _dropSkippedSteps() async {
    if (_isExhausted || !_best.log.any((log) => log is SkippedStepLog)) return;
    await _attempt([
      for (var i = 0; i < _best.steps.length; i++)
        if (_best.log[i] is! SkippedStepLog) _best.steps[i],
    ]);
  }

  /// Replays [candidate]; keeps it and returns `true` if it fails.
  Future<bool> _attempt(List<ModelStep<T>> candidate) async {
    if (_replays >= maxReplays) {
      _isExhausted = true;
      return false;
    }
    _replays++;
    final outcome = await _runner.execute(ReplayedSteps<T>(candidate));
    if (!outcome.hasFailed) return false;
    _best = outcome;
    _current = outcome.relevantSteps;
    return true;
  }
}
