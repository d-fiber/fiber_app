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

import 'package:fiber_app/src/provider/testing/model_test/notifier_action.dart';
import 'package:fiber_app/src/provider/testing/model_test/step/model_step.dart';
import 'package:flutter/foundation.dart';

/// What a step source asks of the run it plays its steps in.
///
/// The run implements it, so that the step sources do not depend on the
/// run.
@internal
abstract interface class StepPlayer<T extends ChangeNotifier> {
  /// Whether [action] may run on [notifier] now.
  bool isEnabled({required NotifierAction<T> action, required T notifier});

  /// The actions that may run on [notifier] now.
  List<NotifierAction<T>> enabledActions(T notifier);

  /// Logs [step] of [action] as skipped, its precondition being false.
  void skip({required ModelStep<T> step, required NotifierAction<T> action});

  /// Runs [action] on [notifier] as [step], then checks the notifier.
  ///
  /// Throws the `ModelRunFailure` of an action or a check that fails.
  Future<void> playAction({
    required T notifier,
    required NotifierAction<T> action,
    required ModelStep<T> step,
  });
}
