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

import 'package:fiber_app/src/state/debug/provider_debug.dart' show ProviderDebug;
import 'package:fiber_app/src/state/notifier/provider_notifier.dart' show ProviderNotifier;
import 'package:fiber_app/src/testing/common/failure_text.dart';
import 'package:fiber_app/src/testing/notifiers/lifecycle/notifier_leaks.dart';
import 'package:fiber_app/src/testing/notifiers/lifecycle/run_listeners.dart';
import 'package:fiber_app/src/testing/performance/stats/tracking_session.dart';
import 'package:flutter/foundation.dart';

/// Collects what goes wrong while the monkey plays, between [start] and
/// [stop]: errors reported to `FlutterError` or uncaught, notifies after
/// dispose, notifiers created (with [isCheckingLeaks]) and useless notifies
/// (with [isCheckingUselessNotifies]).
@internal
final class MonkeyObserver {
  /// Whether a notify after dispose is a problem.
  final bool isCheckingNotifyAfterDispose;

  /// Whether a useless notify is a problem.
  final bool isCheckingUselessNotifies;

  /// Whether a notifier left undisposed or holding subscriptions is a
  /// problem.
  final bool isCheckingLeaks;
  final List<FlutterErrorDetails> _errors = [];
  final List<String> _warnings = [];
  final List<ProviderNotifier<Object?>> _created = [];
  late final RunListeners _listeners;
  final TrackingSession _tracking = TrackingSession();
  int _uselessNotifiesBefore = 0;

  /// An observer running the checks of `monkeyTest` of the same names.
  MonkeyObserver({
    required this.isCheckingNotifyAfterDispose,
    required this.isCheckingUselessNotifies,
    required this.isCheckingLeaks,
  }) {
    _listeners = RunListeners(
      onError: _errors.add,
      onNotifyAfterDispose: _warnings.add,
      onCreated: isCheckingLeaks ? _created.add : null,
    );
  }

  /// Starts collecting.
  void start() {
    _listeners.start();
    if (isCheckingUselessNotifies) {
      _tracking.start();
      _uselessNotifiesBefore = ProviderDebug.stats.uselessNotifies;
    }
  }

  /// Stops collecting and restores what [start] changed.
  void stop() {
    _listeners.stop();
    if (isCheckingUselessNotifies) {
      _tracking.stop();
    }
  }

  /// Records an asynchronous error of the screen that nothing caught.
  void reportUncaught({required Object error, required StackTrace stack}) => _errors.add(
    FlutterErrorDetails(
      exception: error,
      stack: stack,
      library: 'monkeyTest',
      context: ErrorDescription('uncaught asynchronous error'),
    ),
  );

  /// The problems collected so far, one entry each.
  ///
  /// Leaks are judged only at the end of the test ([isEndOfTest]), and a
  /// notifier never disposed only once the screen was removed
  /// ([isScreenRemoved]).
  List<String> problems({required bool isEndOfTest, required bool isScreenRemoved}) => [
    for (final error in _errors) error.toString(),
    if (isCheckingNotifyAfterDispose) ..._warnings,
    if (isCheckingLeaks && isEndOfTest) ?_describeLeaks(isScreenRemoved),
    if (isCheckingUselessNotifies) ?_describeUselessNotifies(),
  ];

  String? _describeLeaks(bool isDisposeRequired) {
    final leaks = describeLeaks(notifiers: _created, isDisposeRequired: isDisposeRequired);
    if (leaks.isEmpty) return null;
    return 'Leaks (isCheckingLeaks):\n${indentLines(lines: leaks, indent: '  ')}';
  }

  String? _describeUselessNotifies() {
    final stats = ProviderDebug.stats;
    if (stats.uselessNotifies <= _uselessNotifiesBefore) return null;
    final sites = [
      for (final notifier in stats.notifiers)
        for (final site in notifier.uselessSites) '${notifier.label}: x${site.count} from ${site.origin}',
    ];
    return 'Useless notifyListeners():\n${indentLines(lines: sites, indent: '  ')}';
  }
}
