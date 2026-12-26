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

part of '../model_run_mode.dart';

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
      (error, stack) => run.reportUncaught(error: error, stack: stack),
    );
    run.failOnUnhandledErrors('unhandled error after dispose');
  }

  void _play<T extends ChangeNotifier>({required ModelRun<T> run, required FakeAsync async}) {
    var isDone = false;
    unawaited(run.play().whenComplete(() => isDone = true));
    try {
      async.flushTimers(flushPeriodicTimers: false);
    } on Object catch (error) {
      // flushTimers throws a StateError when timers keep coming for an hour
      // of fake time.
      run.outcome.recordFailure(
        failure: ModelRunFailure(reason: 'timers did not settle within an hour of fake time', details: '$error'),
      );
      return;
    }
    if (!isDone) {
      run.outcome.recordFailure(
        failure: const ModelRunFailure(reason: 'a step never completed (awaiting a future that never completes?)'),
      );
      return;
    }
    if (run.outcome.isFailed) return;
    // Periodic timers fire once after dispose, so that one still running is
    // seen as pending.
    async
      ..elapse(const Duration(minutes: 1))
      ..flushMicrotasks();
    run.checkAfterDispose(
      run.settings.isCheckingPendingTimers && run.isDisposedByRun
          ? async.pendingTimers.map((timer) => timer.debugString).toList()
          : const [],
    );
  }
}
