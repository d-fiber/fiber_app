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
import 'package:fiber_app/src/provider/testing/model_test/step/model_step.dart';
import 'package:fiber_app/src/provider/testing/model_test/step/step_log.dart';
import 'package:flutter/foundation.dart';

/// What a model test run did: its steps, their logs, and its first failure.
@internal
final class ModelOutcome<T extends ChangeNotifier> {
  /// The steps run, generated or replayed, skipped ones included.
  final List<ModelStep<T>> steps = [];

  /// The log of each step of [steps], at the same index.
  final List<StepLog> log = [];
  ModelRunFailure? _failure;
  int _failedAt = -1;

  /// The first failure of the run, or `null` if it passed.
  ModelRunFailure? get failure => _failure;

  /// Whether the run failed.
  bool get hasFailed => _failure != null;

  /// The steps up to the failing one: the later steps cannot have caused
  /// the failure, so shrinking starts from these.
  ///
  /// Empty for a failure of the build, all the steps for a failure after
  /// dispose.
  List<ModelStep<T>> get relevantSteps => _failedAt >= steps.length
      ? List.of(steps)
      : steps.sublist(0, _failedAt + 1);

  /// Adds [step], logged by [stepLog].
  void add({required ModelStep<T> step, required StepLog stepLog}) {
    steps.add(step);
    log.add(stepLog);
  }

  /// Records [failure] unless the run already failed.
  ///
  /// [at] is the index in [steps] of the step after which it failed: `-1`
  /// before any step, `steps.length` after dispose, and the last step when
  /// `null`.
  void recordFailure({required ModelRunFailure failure, int? at}) {
    if (hasFailed) return;
    _failure = failure;
    _failedAt = at ?? steps.length - 1;
  }
}
