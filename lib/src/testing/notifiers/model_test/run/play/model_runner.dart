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

import 'package:fiber_app/src/testing/notifiers/lifecycle/run_listeners.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/outcome/model_outcome.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/play/model_run.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/play/model_run_mode.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/play/model_settings.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/step/step_source.dart';
import 'package:flutter/foundation.dart';

/// Runs sequences of actions on fresh notifiers, with the settings of one
/// `notifierModelTest`.
///
/// Each [execute] builds a notifier, plays the steps, checks the invariants
/// and the built-in checks, disposes the notifier and returns what
/// happened. The errors reported to `FlutterError`, uncaught in the zone or
/// made by a notify after dispose are collected meanwhile.
@internal
final class ModelRunner<T extends ChangeNotifier> {
  /// The settings of every run.
  final ModelSettings<T> settings;

  /// How the runs treat time, fake or real.
  final ModelRunMode mode;

  /// A runner of runs with [settings], treating time as [mode] does.
  const ModelRunner({required this.settings, required this.mode});

  /// Runs the steps of [source] on a new notifier.
  Future<ModelOutcome<T>> execute(StepSource<T> source) async {
    final run = ModelRun<T>(settings: settings, source: source);
    final listeners = RunListeners(
      onError: (details) => run.checks.errors.add(details.toString()),
      onNotifyAfterDispose: run.checks.warnings.add,
      onCreated: settings.isCheckingLeaks ? run.onCreated : null,
    )..start();
    try {
      await mode.execute(run);
    } finally {
      listeners.stop();
    }
    return run.outcome;
  }
}
