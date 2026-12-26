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

import 'package:fiber_app/src/testing/notifiers/model_test/spec/notifier_action.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/spec/notifier_invariant.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/spec/notifier_snapshot.dart';
import 'package:flutter/foundation.dart';

/// The settings of the runs of one `notifierModelTest`, read by each run
/// and its checks.
@internal
final class ModelSettings<T extends ChangeNotifier> {
  /// Creates the notifier of a run.
  final T Function() build;

  /// The actions a generated step chooses from.
  final List<NotifierAction<T>> actions;

  /// The invariants checked after the build and after each step.
  final List<NotifierInvariant<T>> invariants;

  /// The longest fake time elapsed after a step, or `null` for none.
  final Duration? maxElapse;

  /// Whether a notify after dispose fails the run.
  final bool isCheckingNotifyAfterDispose;

  /// Whether an error reported to `FlutterError` or uncaught fails the run.
  final bool isCheckingUnhandledErrors;

  /// Whether a timer still active after dispose fails the run.
  final bool isCheckingPendingTimers;

  /// Whether a notifier created by the run and leaking fails the run.
  final bool isCheckingLeaks;

  /// The value compared before and after each notify, or `null` not to
  /// check useless notifies.
  final NotifierSnapshot<T>? uselessNotifySnapshot;

  /// The settings of `notifierModelTest` of the same names.
  const ModelSettings({
    required this.build,
    required this.actions,
    required this.invariants,
    required this.maxElapse,
    required this.isCheckingNotifyAfterDispose,
    required this.isCheckingUnhandledErrors,
    required this.isCheckingPendingTimers,
    required this.isCheckingLeaks,
    required this.uselessNotifySnapshot,
  });
}
