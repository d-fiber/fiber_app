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

import 'package:fiber_app/src/testing/notifiers/model_test/find_notifier_model_failure.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/outcome/model_test_result.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/spec/notifier_action.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/spec/notifier_invariant.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/spec/notifier_snapshot.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

/// Declares a test that runs random sequences of [actions] on a notifier
/// and checks the [invariants] after each step.
///
/// Example-based tests check the sequences someone thought of. A model test
/// tries hundreds of others and finds the order of calls that breaks a
/// notifier, such as a total not reset by `clear` once the cart has two
/// items. On a failure, the sequence is shortened to the fewest steps that
/// still fail, and printed with the seed and the values each step drew.
///
/// ```dart
/// notifierModelTest<CartVM>(
///   'cart invariants',
///   build: CartVM.new,
///   actions: [
///     NotifierAction(
///       name: 'add',
///       run: (notifier, random) =>
///           notifier.add(random.pick(catalog)),
///     ),
///     NotifierAction(
///       name: 'toggle',
///       run: (notifier, random) =>
///           notifier.toggle(random.index(notifier.state.items.length)),
///       when: (provider) => provider.state.items.isNotEmpty,
///     ),
///   ],
///   invariants: [
///     (provider) => expect(provider.state.total, provider.state.items.length),
///   ],
///   runs: 200,
///   maxSteps: 50,
///   seed: 1,
/// );
/// ```
///
/// Each of the [runs] builds a notifier and plays up to [maxSteps] actions.
/// The same [seed] replays the same runs; without one, a random seed is
/// chosen and printed. At most [maxShrinks] sequences are replayed to
/// shorten a failure.
///
/// Besides the [invariants], a run fails when:
///
/// - an action or an invariant throws;
/// - [isCheckingUnhandledErrors]: an error is reported to `FlutterError`, or a
///   `Future` nobody awaits fails;
/// - [isCheckingNotifyAfterDispose]: the notifier notifies after its dispose, from
///   an async method or a subscription still running;
/// - [uselessNotifySnapshot]: the value it reads did not change across a
///   notify. Return a copy or immutable values, such as
///   `(provider) => [provider.state.title, ...provider.state.items]`;
/// - [isCheckingPendingTimers], with [isFakeAsync]: a timer is still active after
///   dispose;
/// - [isCheckingLeaks], off by default: a `ProviderNotifier` created during the
///   run is not disposed, or still holds subscriptions after its dispose.
///
/// With [isFakeAsync], the clock is fake: delays and debounces complete at
/// once, in order, and after each step a random duration up to [maxElapse]
/// passes, to let a debounce fire or not. A step waiting for something that
/// never comes then fails instead of hanging. Without [isFakeAsync], real time
/// is used and [maxElapse] must be `null`.
///
/// [skip], [tags] and [timeout] are passed to `test`.
void notifierModelTest<T extends ChangeNotifier>(
  String description, {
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
  Object? skip,
  Object? tags,
  Timeout? timeout,
}) {
  test(
    description,
    () => runNotifierModelTest<T>(
      build: build,
      actions: actions,
      invariants: invariants,
      runs: runs,
      maxSteps: maxSteps,
      seed: seed,
      isFakeAsync: isFakeAsync,
      maxElapse: maxElapse,
      isCheckingNotifyAfterDispose: isCheckingNotifyAfterDispose,
      isCheckingUnhandledErrors: isCheckingUnhandledErrors,
      isCheckingPendingTimers: isCheckingPendingTimers,
      isCheckingLeaks: isCheckingLeaks,
      uselessNotifySnapshot: uselessNotifySnapshot,
      maxShrinks: maxShrinks,
    ),
    skip: skip,
    tags: tags,
    timeout: timeout,
  );
}

/// Runs the checks of [notifierModelTest] inside a `test` you already wrote,
/// not a `testWidgets`, and returns the result of the runs.
///
/// Fails the test with the message of `ModelTestFailure.describe`.
Future<ModelTestResult> runNotifierModelTest<T extends ChangeNotifier>({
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
  final result = await findNotifierModelFailure<T>(
    build: build,
    actions: actions,
    invariants: invariants,
    runs: runs,
    maxSteps: maxSteps,
    seed: seed,
    isFakeAsync: isFakeAsync,
    maxElapse: maxElapse,
    isCheckingNotifyAfterDispose: isCheckingNotifyAfterDispose,
    isCheckingUnhandledErrors: isCheckingUnhandledErrors,
    isCheckingPendingTimers: isCheckingPendingTimers,
    isCheckingLeaks: isCheckingLeaks,
    uselessNotifySnapshot: uselessNotifySnapshot,
    maxShrinks: maxShrinks,
  );
  if (result.failure case final failure?) {
    fail(failure.describe());
  }
  return result;
}
