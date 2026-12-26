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

import 'package:fiber_app/src/state/debug/stats/rebuild_explanation.dart' show RebuildExplanation;
import 'package:fiber_app/src/testing/performance/rebuilds/profile/rebuild_step.dart';
import 'package:fiber_app/src/testing/performance/rebuilds/profile/step_profile.dart';
import 'package:fiber_app/src/testing/performance/rebuilds/rebuild_recording.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

/// The profile of each step, and the lines of the steps over budget.
@internal
final class RecordedSteps {
  /// The profile of each step, in their order.
  final List<StepProfile> profiles = [];

  /// The lines describing the steps over their budget, empty when every
  /// step is within it.
  final List<String> overBudget = [];

  RecordedSteps._();

  /// Runs [steps] one after the other with [tester], recording each one.
  static Future<RecordedSteps> record({required WidgetTester tester, required List<RebuildStep> steps}) async {
    final recorded = RecordedSteps._();
    for (final step in steps) {
      await recorded._recordStep(tester: tester, step: step);
    }
    return recorded;
  }

  /// Fails the test of the profile [name] when a step is over its budget.
  void expectWithinBudget(String name) {
    if (overBudget.isNotEmpty) {
      fail('Rebuild profile "$name": budget exceeded:\n${overBudget.join('\n')}');
    }
  }

  Future<void> _recordStep({required WidgetTester tester, required RebuildStep step}) async {
    final recording = await recordRebuilds(
      tester: tester,
      action: () => step.action(tester),
      isPumping: step.isPumping,
      maxFrames: defaultMaxFrames,
      label: _profileLabel,
    );
    profiles.add(StepProfile.fromRecording(name: step.name, recording: recording));
    final budget = step.budget;
    final violations = budget?.violations(recording.report()) ?? const [];
    if (violations.isNotEmpty) {
      overBudget
        ..add('  ${step.name} is over budget ($budget):')
        ..addAll(violations.map((violation) => '    $violation'))
        ..add('    builds:')
        ..add(recording.describeBuilds('      ').trimRight());
    }
  }
}

final _lineAndColumn = RegExp(r':\d+:\d+$');

/// The label of the builder of [explanation] without its line and column,
/// so that the profile does not change when code moves.
String _profileLabel(RebuildExplanation explanation) => explanation.label.replaceFirst(_lineAndColumn, '');
