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
import 'package:fiber_app/src/testing/notifiers/model_test/run/outcome/model_run_failure.dart';
import 'package:fiber_app/src/testing/notifiers/model_test/run/play/model_run.dart';
import 'package:flutter/foundation.dart';

part 'model_run_modes/fake_async_mode.dart';
part 'model_run_modes/real_async_mode.dart';

/// How the runs of a model test treat time: in a `FakeAsync` zone, or with
/// the real clock.
@internal
sealed class ModelRunMode {
  const ModelRunMode();

  /// The mode of `notifierModelTest(fakeAsync:, maxElapse:)`.
  factory ModelRunMode.of({required bool isFakeAsync, required Duration? maxElapse}) =>
      isFakeAsync ? FakeAsyncMode(maxElapse) : const RealAsyncMode();

  /// The longest fake time elapsed after a step, or `null` for none.
  Duration? get maxElapse;

  /// Plays [run] to its end in this mode, checks after dispose included.
  Future<void> execute<T extends ChangeNotifier>(ModelRun<T> run);
}

/// Lets the `await something; notifyListeners();` continuations left by the
/// last steps run before the checks after dispose.
Future<void> _letContinuationsRun() async {
  for (var i = 0; i < 10; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}
