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

import 'package:fiber_app/src/testing/common/failure_text.dart';
import 'package:flutter/foundation.dart';

/// What a step of a model test run did, printed in the failing sequence.
@internal
sealed class StepLog {
  /// The name of the action of the step.
  final String action;

  StepLog(this.action);

  /// The step on one line, e.g. `toggle [index(3)=1] +120ms`.
  String describe();
}

/// A replayed step skipped because the precondition of its action was
/// false.
@internal
final class SkippedStepLog extends StepLog {
  /// The skipped step of [action].
  SkippedStepLog(super.action);

  @override
  String describe() => '$action (skipped: when() is false)';
}

/// A step whose action ran.
@internal
final class PlayedStepLog extends StepLog {
  /// The values the action drew from its `ModelRandom`.
  List<String> draws = const [];

  /// The fake time elapsed after the action, or `null` without `maxElapse`.
  Duration? elapsed;

  /// The step of [action], before it runs.
  PlayedStepLog(super.action);

  @override
  String describe() => [
    action,
    if (draws.isNotEmpty) '[${draws.join(', ')}]',
    if (elapsed case final elapsed? when elapsed > Duration.zero) '+${formatMilliseconds(elapsed)}',
  ].join(' ');
}
