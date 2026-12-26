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

import 'package:fiber_app/src/state/notifier/provider_notifier.dart' show ProviderNotifier;
import 'package:fiber_app/src/testing/notifiers/lifecycle/notifier_leaks.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/outcome/model_run_failure.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/play/model_settings.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/play/useless_notify_watcher.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

/// The problems collected during one model test run, and the checks that
/// turn them into a [ModelRunFailure] with [settings].
@internal
final class ModelRunChecks<T extends ChangeNotifier> {
  /// The settings of the run.
  final ModelSettings<T> settings;

  /// The errors reported to `FlutterError` or uncaught, as text.
  final List<String> errors = [];

  /// The notifies after dispose, as text.
  final List<String> warnings = [];

  /// The `ProviderNotifier`s created during the run, recorded only with
  /// `isCheckingLeaks`.
  final List<ProviderNotifier<Object?>> created = [];
  UselessNotifyWatcher<T>? _uselessNotifies;

  /// The checks of a run with [settings].
  ModelRunChecks(this.settings);

  /// Starts watching the useless notifies of [notifier], if the settings have a
  /// snapshot to compare.
  void watchUselessNotifies(T notifier) {
    if (settings.uselessNotifySnapshot case final snapshot?) {
      _uselessNotifies = UselessNotifyWatcher(notifier: notifier, snapshot: snapshot);
    }
  }

  /// Stops watching the useless notifies.
  void stopWatchingUselessNotifies() => _uselessNotifies?.stop();

  /// Throws the first problem seen [where]: an unhandled error, a notify
  /// after dispose, a useless notify or a broken invariant.
  Future<void> check({required T notifier, required String where}) async {
    final problem =
        unhandledErrors('unhandled error $where') ??
        _notifiesAfterDispose('notifyListeners() after dispose $where') ??
        _uselessNotifiesSeen(where);
    if (problem != null) throw problem;
    await _checkInvariants(notifier: notifier, where: where);
  }

  /// The first problem seen once the notifier is disposed and the pending
  /// work flushed: a notify after dispose, an unhandled error, one of
  /// [pendingTimers], or a leak; `null` when there is none.
  ModelRunFailure? problemAfterDispose(List<String> pendingTimers) =>
      _notifiesAfterDispose('notifyListeners() after dispose') ??
      unhandledErrors('unhandled error after the last step') ??
      _timersStillPending(pendingTimers) ??
      _leaksSeen();

  /// The unhandled errors as a failure for [reason], or `null` when there
  /// are none or they are not checked.
  ModelRunFailure? unhandledErrors(String reason) {
    if (!settings.isCheckingUnhandledErrors || errors.isEmpty) return null;
    return ModelRunFailure(reason: reason, details: errors.join('\n'));
  }

  /// The notifies after dispose as a failure for [reason], or `null` when
  /// there are none or they are not checked.
  ModelRunFailure? _notifiesAfterDispose(String reason) {
    if (!settings.isCheckingNotifyAfterDispose || warnings.isEmpty) return null;
    return ModelRunFailure(reason: reason, details: warnings.join('\n'));
  }

  /// The useless notifies seen [where], or `null` when there are none or
  /// they are not checked.
  ModelRunFailure? _uselessNotifiesSeen(String where) {
    final origins = _uselessNotifies?.origins ?? const [];
    if (origins.isEmpty) return null;
    return ModelRunFailure(
      reason: 'useless notifyListeners() $where (uselessNotifySnapshot did not change)',
      details: origins.map((origin) => 'from $origin').join('\n'),
    );
  }

  /// The [pendingTimers] as a failure, or `null` when there are none.
  ModelRunFailure? _timersStillPending(List<String> pendingTimers) {
    if (pendingTimers.isEmpty) return null;
    return ModelRunFailure(
      reason:
          '${pendingTimers.length} timer(s) still active after dispose (a '
          'periodic timer or a subscription not cancelled)',
      details: pendingTimers.join('\n'),
    );
  }

  /// The notifiers created by the run and leaking, as a failure, or `null`
  /// when there are none or leaks are not checked.
  ModelRunFailure? _leaksSeen() {
    if (!settings.isCheckingLeaks) return null;
    final leaks = describeLeaks(notifiers: created, isDisposeRequired: true);
    if (leaks.isEmpty) return null;
    return ModelRunFailure(reason: 'leak after dispose (isCheckingLeaks)', details: leaks.join('\n'));
  }

  Future<void> _checkInvariants({required T notifier, required String where}) async {
    final invariants = settings.invariants;
    for (var i = 0; i < invariants.length; i++) {
      try {
        await invariants[i](notifier);
      } on TestFailure catch (failure) {
        throw ModelRunFailure(reason: 'invariant #${i + 1} failed $where', details: failure.message);
      } on Object catch (error, stack) {
        throw ModelRunFailure.thrown(reason: 'invariant #${i + 1} threw $where', error: error, stack: stack);
      }
    }
  }
}
