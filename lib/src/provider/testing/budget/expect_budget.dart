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

import 'package:fiber_app/src/provider/testing/budget/budget.dart';
import 'package:fiber_app/src/provider/testing/budget/budget_meter.dart';
import 'package:fiber_app/src/provider/testing/budget/budget_report.dart';
import 'package:fiber_app/src/provider/testing/failed_check.dart';
import 'package:flutter_test/flutter_test.dart';

/// Runs [action] and fails if it cost more than the given caps (see
/// [Budget]). Returns what it cost.
///
/// Use it to catch a screen getting slower: everything is counted, nothing
/// is timed, so the result is the same on every machine.
///
/// After [action], frames are pumped like `pumpAndSettle`, [frameInterval]
/// apart: an animation of 300 ms costs about 19 frames. With
/// `frameInterval: Duration.zero` the clock does not move and a running
/// animation never ends. The test fails if the screen is still not idle
/// after [frameLimit] frames. With [pump] `false`, only the frames pumped
/// by [action] are counted. [reason] is added to the failure message.
///
/// ```dart
/// await expectBudget(
///   tester: tester,
///   action: () => tester.tap(find.text('Add')),
///   maxBuilds: 2,
///   maxSelectEvaluations: 6,
///   maxFrames: 30,
/// );
/// ```
Future<BudgetReport> expectBudget({
  required WidgetTester tester,
  required FutureOr<void> Function() action,
  int? maxBuilds,
  int? maxSelectEvaluations,
  int? maxFrames,
  int? maxWidgetBuilds,
  int? maxNotifies,
  bool pump = true,
  Duration frameInterval = const Duration(milliseconds: 16),
  int frameLimit = 1000,
  String? reason,
}) async {
  final budget = Budget(
    maxBuilds: maxBuilds,
    maxSelectEvaluations: maxSelectEvaluations,
    maxFrames: maxFrames,
    maxWidgetBuilds: maxWidgetBuilds,
    maxNotifies: maxNotifies,
  );
  final meter = BudgetMeter()..start();
  var isSettled = true;
  try {
    await action();
    if (pump) {
      isSettled = await _pumpUntilSettled(
        tester: tester,
        frameInterval: frameInterval,
        frameLimit: frameLimit,
      );
    }
  } finally {
    meter.stop();
  }
  final report = meter.report();
  final errors = [
    if (!isSettled) '$_unsettled: $frameLimit frames',
    ...budget.violations(report),
  ];
  if (errors.isNotEmpty) {
    fail(_describeOverBudget(errors: errors, meter: meter, reason: reason));
  }
  return report;
}

const _unsettled =
    'frames were still scheduled after the frame limit (an endless '
    'animation?)';

/// Whether no frame was scheduled any more before [frameLimit] frames.
Future<bool> _pumpUntilSettled({
  required WidgetTester tester,
  required Duration frameInterval,
  required int frameLimit,
}) async {
  var frames = 0;
  while (tester.binding.hasScheduledFrame) {
    if (frames >= frameLimit) return false;
    await tester.pump(frameInterval);
    frames++;
  }
  return true;
}

String _describeOverBudget({
  required List<String> errors,
  required BudgetMeter meter,
  required String? reason,
}) {
  final buffer = describeFailedCheck(
    check: 'expectBudget',
    errors: errors,
    reason: reason,
  );
  buffer
    ..writeln('Cost: ${meter.report()}')
    ..writeln('Builds during the action:')
    ..write(meter.describeBuilds('  '));
  return buffer.toString();
}
