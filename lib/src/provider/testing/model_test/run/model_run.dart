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

import 'package:fiber_app/src/provider/notifier/provider_notifier.dart'
    show ProviderNotifier;
import 'package:fiber_app/src/provider/testing/lifecycle/disposed_notifier.dart';
import 'package:fiber_app/src/provider/testing/model_test/model_random.dart';
import 'package:fiber_app/src/provider/testing/model_test/notifier_action.dart';
import 'package:fiber_app/src/provider/testing/model_test/run/model_outcome.dart';
import 'package:fiber_app/src/provider/testing/model_test/run/model_run_checks.dart';
import 'package:fiber_app/src/provider/testing/model_test/run/model_run_failure.dart';
import 'package:fiber_app/src/provider/testing/model_test/run/model_settings.dart';
import 'package:fiber_app/src/provider/testing/model_test/step/model_step.dart';
import 'package:fiber_app/src/provider/testing/model_test/step/step_log.dart';
import 'package:fiber_app/src/provider/testing/model_test/step/step_player.dart';
import 'package:fiber_app/src/provider/testing/model_test/step/step_source.dart';
import 'package:flutter/foundation.dart';

/// One execution of a sequence of steps by a `ModelRunner`: builds the
/// notifier, plays [source], checks after each step, then disposes it.
///
/// The first failure is recorded in [outcome]; the run stops there.
@internal
final class ModelRun<T extends ChangeNotifier> implements StepPlayer<T> {
  /// The settings of the run.
  final ModelSettings<T> settings;

  /// The steps to play.
  final StepSource<T> source;

  /// What the run did.
  final ModelOutcome<T> outcome = ModelOutcome<T>();

  /// The problems collected during the run, and their checks.
  final ModelRunChecks<T> checks;
  bool _isDisposedByRun = false;

  /// A run of [source] with [settings].
  ModelRun({required this.settings, required this.source})
    : checks = ModelRunChecks(settings);

  /// Whether this run disposed the notifier, rather than an action.
  bool get isDisposedByRun => _isDisposedByRun;

  /// Records a notifier created during the run.
  void onCreated(ProviderNotifier<Object?> notifier) =>
      checks.created.add(notifier);

  /// Records an error uncaught in the zone of the run.
  void reportUncaught(Object error, StackTrace stack) =>
      checks.errors.add('Uncaught error: $error\n$stack');

  /// Plays the steps; any error escaping them is recorded as the failure.
  Future<void> play() async {
    try {
      await _playSteps();
    } on Object catch (error, stack) {
      outcome.recordFailure(
        failure: ModelRunFailure(
          reason: 'unexpected error',
          details: '$error\n$stack',
        ),
      );
    }
  }

  /// Records the first problem seen once the notifier is disposed and the
  /// pending work flushed: a notify after dispose, an unhandled error, one
  /// of [pendingTimers], or a leak.
  void checkAfterDispose(List<String> pendingTimers) {
    final at = outcome.steps.length;
    final failure = checks.problemAfterDispose(pendingTimers);
    if (failure != null) {
      outcome.recordFailure(failure: failure, at: at);
    }
  }

  /// Records the unhandled errors as a failure for [reason] after dispose,
  /// unless the run already failed.
  void failOnUnhandledErrors(String reason) {
    if (checks.unhandledErrors(reason) case final failure?) {
      outcome.recordFailure(failure: failure, at: outcome.steps.length);
    }
  }

  @override
  bool isEnabled({required NotifierAction<T> action, required T notifier}) =>
      action.when?.call(notifier) ?? true;

  @override
  List<NotifierAction<T>> enabledActions(T notifier) => [
    for (final action in settings.actions)
      if (isEnabled(action: action, notifier: notifier)) action,
  ];

  @override
  void skip({required ModelStep<T> step, required NotifierAction<T> action}) =>
      outcome.add(step: step, stepLog: SkippedStepLog(action.name));

  /// Runs [action] on [notifier] as [step], then checks the notifier, and
  /// again after the fake time elapsed, if any.
  ///
  /// Throws a [ModelRunFailure] when the action or a check fails.
  @override
  Future<void> playAction({
    required T notifier,
    required NotifierAction<T> action,
    required ModelStep<T> step,
  }) async {
    final number = outcome.steps.length + 1;
    final stepLog = PlayedStepLog(action.name);
    outcome.add(step: step, stepLog: stepLog);
    final random = ModelRandom(step.seed);
    try {
      await action.run(notifier, random);
    } on Object catch (error, stack) {
      throw ModelRunFailure(
        reason: 'step $number (${action.name}) threw',
        details: '$error\n$stack',
      );
    } finally {
      stepLog.draws = random.draws;
    }
    final where = 'after step $number (${action.name})';
    await checks.check(notifier: notifier, where: where);
    if (_elapseAfter(step) case final elapse?) {
      stepLog.elapsed = elapse;
      if (elapse > Duration.zero) {
        await Future<void>.delayed(elapse);
        await checks.check(
          notifier: notifier,
          where: '$where, ${elapse.inMilliseconds}ms later',
        );
      }
    }
  }

  Future<void> _playSteps() async {
    final T notifier;
    try {
      notifier = settings.build();
    } on Object catch (error, stack) {
      outcome.recordFailure(
        failure: ModelRunFailure(
          reason: 'build threw',
          details: '$error\n$stack',
        ),
        at: -1,
      );
      return;
    }
    checks.watchUselessNotifies(notifier);
    try {
      await checks.check(notifier: notifier, where: 'after build');
      for (var i = 0; i < source.length; i++) {
        final hasPlayed = await source.playStep(
          run: this,
          notifier: notifier,
          index: i,
        );
        if (!hasPlayed) break;
      }
    } on ModelRunFailure catch (failure) {
      outcome.recordFailure(failure: failure);
      return;
    } finally {
      if (!isDisposedNotifier(notifier)) {
        checks.stopWatchingUselessNotifies();
      }
    }
    _dispose(notifier);
  }

  /// The fake time to let elapse after [step]: zero half of the time, or a
  /// random duration up to `maxElapse`; `null` without `maxElapse`.
  ///
  /// It draws from its own generator, so the values drawn by the action do
  /// not change it.
  Duration? _elapseAfter(ModelStep<T> step) {
    final maxElapse = settings.maxElapse;
    if (maxElapse == null) return null;
    final random = math.Random(step.seed ^ 0x5bd1e995);
    if (random.nextBool()) return Duration.zero;
    return Duration(
      microseconds: (random.nextDouble() * maxElapse.inMicroseconds).round(),
    );
  }

  void _dispose(T notifier) {
    if (isDisposedNotifier(notifier)) return;
    try {
      notifier.dispose();
      _isDisposedByRun = true;
    } on Object catch (error, stack) {
      outcome.recordFailure(
        failure: ModelRunFailure(
          reason: 'dispose threw',
          details: '$error\n$stack',
        ),
        at: outcome.steps.length,
      );
    }
  }
}
