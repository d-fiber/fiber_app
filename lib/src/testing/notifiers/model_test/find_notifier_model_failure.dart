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

import 'package:fiber_app/src/testing/common/random_seed.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/outcome/model_test_result.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/play/model_run_mode.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/play/model_runner.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/play/model_settings.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/search/model_failure_search.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/spec/notifier_action.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/spec/notifier_invariant.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/spec/notifier_snapshot.dart';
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
  bool isFakeAsync = false,
  Duration? maxElapse,
  bool isCheckingNotifyAfterDispose = true,
  bool isCheckingUnhandledErrors = true,
  bool isCheckingPendingTimers = true,
  bool isCheckingLeaks = false,
  NotifierSnapshot<T>? uselessNotifySnapshot,
  int maxShrinks = 2000,
}) async {
  assert(actions.isNotEmpty, 'notifierModelTest: no actions');
  assert(
    actions.every((action) => actions.where((other) => other.name == action.name).length == 1),
    'notifierModelTest: action names must be unique',
  );
  assert(maxElapse == null || isFakeAsync, 'notifierModelTest: maxElapse needs isFakeAsync: true');
  assert(runs > 0 && maxSteps > 0, 'runs and maxSteps must be positive');
  final actualSeed = seed ?? newRandomSeed();
  final mode = ModelRunMode.of(isFakeAsync: isFakeAsync, maxElapse: maxElapse);
  final search = ModelFailureSearch<T>(
    runner: ModelRunner<T>(
      settings: ModelSettings<T>(
        build: build,
        actions: actions,
        invariants: invariants,
        maxElapse: mode.maxElapse,
        isCheckingNotifyAfterDispose: isCheckingNotifyAfterDispose,
        isCheckingUnhandledErrors: isCheckingUnhandledErrors,
        isCheckingPendingTimers: isCheckingPendingTimers,
        isCheckingLeaks: isCheckingLeaks,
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
