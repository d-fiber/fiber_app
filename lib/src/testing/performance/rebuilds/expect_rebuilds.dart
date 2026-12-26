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

import 'package:fiber_app/src/testing/common/failure_text.dart';
import 'package:fiber_app/src/testing/performance/budget/budget_meter.dart';
import 'package:fiber_app/src/testing/performance/rebuilds/rebuild_expectation.dart';
import 'package:fiber_app/src/testing/performance/rebuilds/rebuild_recording.dart';
import 'package:flutter_test/flutter_test.dart';

/// Runs [action] and checks which `ProviderBuilder`s rebuilt because of it.
///
/// Use it to prove that an action rebuilds only the part of the screen it
/// changes: a `select` forgotten or too wide shows up as builds of other
/// builders. A builder is named by its `debugLabel`, or else by the file and
/// line where it is built.
///
/// - [exactly]: the number of builds of each given label (`0` checks that it
///   did not build);
/// - [others]: the total builds of the labels not in [exactly];
/// - [max]: the total builds, all labels included.
///
/// After [action], frames are pumped until the screen is idle, at most
/// [maxFrames], or not at all if [isPumping] is `false`. Timers and animations
/// do not advance. Returns the builds per label. On failure, the message
/// adds [reason] and says why each builder rebuilt.
///
/// ```dart
/// await expectRebuilds(
///   tester: tester,
///   action: () => provider.toggle(0),
///   exactly: {'row 0': 1, 'total': 1},
///   others: 0,
/// );
/// ```
Future<Map<String, int>> expectRebuilds({
  required WidgetTester tester,
  required FutureOr<void> Function() action,
  Map<String, int>? exactly,
  int? others,
  int? max,
  bool isPumping = true,
  int maxFrames = defaultMaxFrames,
  String? reason,
}) async {
  final recording = await recordRebuilds(tester: tester, action: action, isPumping: isPumping, maxFrames: maxFrames);
  final expectation = RebuildExpectation(exactly: exactly, others: others, max: max);
  final errors = expectation.errorsIn(recording);
  if (errors.isNotEmpty) {
    fail(_describeFailure(errors: errors, recording: recording, reason: reason));
  }
  return recording.counts;
}

String _describeFailure({required List<String> errors, required BudgetMeter recording, required String? reason}) {
  final buffer = describeFailedCheck(check: 'expectRebuilds', errors: errors, reason: reason);
  buffer
    ..writeln('Builds during the action:')
    ..write(recording.describeBuilds('  '));
  return buffer.toString();
}
