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

import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:fiber_app/src/provider/testing/model_test/run/model_run.dart';
import 'package:fiber_app/src/provider/testing/model_test/run/model_run_failure.dart';
import 'package:flutter/foundation.dart';

/// How the runs of a model test treat time: in a `FakeAsync` zone, or with
/// the real clock.
@internal
sealed class ModelRunMode {
  const ModelRunMode();

  /// The mode of `notifierModelTest(fakeAsync:, maxElapse:)`.
  factory ModelRunMode.of({
    required bool fakeAsync,
    required Duration? maxElapse,
  }) => fakeAsync ? FakeAsyncMode(maxElapse) : const RealAsyncMode();

  /// The longest fake time elapsed after a step, or `null` for none.
  Duration? get maxElapse;

  /// Plays [run] to its end in this mode, checks after dispose included.
  Future<void> execute<T extends ChangeNotifier>(ModelRun<T> run);
}

/// Runs in a `FakeAsync` zone: the clock advances only as needed, a step
/// that never completes fails instead of hanging, and the timers still
/// pending after dispose are seen.
@internal
final class FakeAsyncMode extends ModelRunMode {
  @override
  final Duration? maxElapse;

  /// The fake async mode, letting up to [maxElapse] elapse after each step.
  const FakeAsyncMode(this.maxElapse);

  @override
  Future<void> execute<T extends ChangeNotifier>(ModelRun<T> run) async {
    runZonedGuarded(
      () => FakeAsync().run((async) => _play(run: run, async: async)),
      run.reportUncaught,
    );
    run.failOnUnhandledErrors('unhandled error after dispose');
  }

  void _play<T extends ChangeNotifier>({
    required ModelRun<T> run,
    required FakeAsync async,
  }) {
    var isDone = false;
    unawaited(run.play().whenComplete(() => isDone = true));
    try {
      async.flushTimers(flushPeriodicTimers: false);
    } on Object catch (error) {
      // flushTimers throws a StateError when timers keep coming for an hour
      // of fake time.
      run.outcome.recordFailure(
        failure: ModelRunFailure(
          reason: 'timers did not settle within an hour of fake time',
          details: '$error',
        ),
      );
      return;
    }
    if (!isDone) {
      run.outcome.recordFailure(
        failure: const ModelRunFailure(
          reason: 'a step never completed (awaiting a future that never completes?)',
        ),
      );
      return;
    }
    if (run.outcome.hasFailed) return;
    // Periodic timers fire once after dispose, so that one still running is
    // seen as pending.
    async
      ..elapse(const Duration(minutes: 1))
      ..flushMicrotasks();
    run.checkAfterDispose(
      run.settings.checkPendingTimers && run.isDisposedByRun
          ? [for (final timer in async.pendingTimers) timer.debugString]
          : const [],
    );
  }
}

/// Runs with the real clock; no time elapses between the steps.
@internal
final class RealAsyncMode extends ModelRunMode {
  /// The real async mode.
  const RealAsyncMode();

  @override
  Duration? get maxElapse => null;

  @override
  Future<void> execute<T extends ChangeNotifier>(ModelRun<T> run) async {
    final done = Completer<void>();
    unawaited(
      runZonedGuarded(() async {
        try {
          await run.play();
          if (!run.outcome.hasFailed) {
            await _letContinuationsRun();
            run.checkAfterDispose(const []);
          }
        } finally {
          done.complete();
        }
      }, run.reportUncaught),
    );
    await done.future;
    run.failOnUnhandledErrors('unhandled error');
  }
}

/// Lets the `await something; notifyListeners();` continuations left by the
/// last steps run before the checks after dispose.
Future<void> _letContinuationsRun() async {
  for (var i = 0; i < 10; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}
