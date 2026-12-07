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

import 'dart:convert';

import 'package:fiber_app/src/provider/debug/explain/rebuild_explanation.dart'
    show RebuildExplanation;
import 'package:fiber_app/src/provider/testing/rebuilds/profile/profile_diff.dart';
import 'package:fiber_app/src/provider/testing/rebuilds/profile/profile_files_web.dart'
    if (dart.library.io) 'package:fiber_app/src/provider/testing/rebuilds/profile/profile_files.dart';
import 'package:fiber_app/src/provider/testing/rebuilds/profile/rebuild_step.dart';
import 'package:fiber_app/src/provider/testing/rebuilds/profile/step_profile.dart';
import 'package:fiber_app/src/provider/testing/rebuilds/rebuild_recording.dart';
import 'package:flutter_test/flutter_test.dart';

/// Runs [steps] and compares the rebuilds of each step with the file
/// `<directory>/<name>.rebuilds.json`.
///
/// Use it as a golden file of rebuilds: a change that makes a screen rebuild
/// more (a `select` removed, a `Provider` moved up) fails the test and shows
/// up in the review, without writing an `expectRebuilds` per step.
///
/// A relative [directory] is found next to the test file, like the paths of
/// `matchesGoldenFile`: for a test in `test/`, the file is
/// `test/goldens/<name>.rebuilds.json`.
///
/// `flutter test --update-goldens` writes the file. Otherwise, a missing
/// file or a different profile fails the test with a readable diff:
///
/// ```
/// Rebuild profile "cart" changed (test/goldens/cart.rebuilds.json):
///   toggle now rebuilds 14 builders (was 1)
///     row: 13 builds (was 0), e.g. notified (no select), after CartVM.toggle (cart_vm.dart:42:5)
/// ```
///
/// The [RebuildStep.budget] of each step is checked in both modes.
///
/// A builder without a `debugLabel` is named by its file only, so that the
/// profile does not change when code moves: give a `debugLabel` to the
/// builders that matter. Not supported on the web, which has no files.
///
/// ```dart
/// await expectRebuildProfile(
///   tester: tester,
///   name: 'cart',
///   steps: [
///     RebuildStep(
///       name: 'mount',
///       action: (tester) => tester.pumpWidget(const CartPage()),
///     ),
///     RebuildStep(name: 'toggle', action: (tester) => provider.toggle(0)),
///   ],
/// );
/// ```
Future<void> expectRebuildProfile({
  required WidgetTester tester,
  required String name,
  required List<RebuildStep> steps,
  String directory = 'goldens',
}) async {
  assert(
    steps.map((step) => step.name).toSet().length == steps.length,
    'expectRebuildProfile: step names must be unique',
  );
  if (!profileFilesSupported) {
    fail(
      'expectRebuildProfile is not supported on the web (rebuild profiles are '
      'files). Skip this test on the web (`skip: kIsWeb`), or use '
      'expectRebuilds.',
    );
  }
  final recorded = await _RecordedSteps.record(tester: tester, steps: steps);
  final path = '${resolveProfileDirectory(directory)}/$name.rebuilds.json';
  if (autoUpdateGoldenFiles) {
    writeProfile(
      path: path,
      content: _encodeProfile(name: name, profiles: recorded.profiles),
    );
    recorded.expectWithinBudget(name);
    return;
  }
  final expected = _readProfile(
    name: name,
    path: path,
    actual: recorded.profiles,
  );
  final diff = diffProfiles(expected: expected, actual: recorded.profiles);
  if (diff.isNotEmpty) {
    fail(
      'Rebuild profile "$name" changed ($path):\n'
      '${diff.join('\n')}\n'
      'Run `flutter test --update-goldens` to accept the new profile.'
      '${recorded.overBudget.isEmpty ? '' : '\nBudget exceeded:\n${recorded.overBudget.join('\n')}'}',
    );
  }
  recorded.expectWithinBudget(name);
}

/// The profile of each step, and the lines of the steps over budget.
final class _RecordedSteps {
  final List<StepProfile> profiles = [];
  final List<String> overBudget = [];

  _RecordedSteps._();

  static Future<_RecordedSteps> record({
    required WidgetTester tester,
    required List<RebuildStep> steps,
  }) async {
    final recorded = _RecordedSteps._();
    for (final step in steps) {
      await recorded._recordStep(tester: tester, step: step);
    }
    return recorded;
  }

  void expectWithinBudget(String name) {
    if (overBudget.isNotEmpty) {
      fail(
        'Rebuild profile "$name": budget exceeded:\n${overBudget.join('\n')}',
      );
    }
  }

  Future<void> _recordStep({
    required WidgetTester tester,
    required RebuildStep step,
  }) async {
    final recording = await recordRebuilds(
      label: _profileLabel,
      action: () async {
        await step.action(tester);
        if (step.pump) {
          await pumpUntilIdle(tester: tester, maxFrames: defaultMaxFrames);
        }
      },
    );
    profiles.add(
      StepProfile.fromRecording(name: step.name, recording: recording),
    );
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

String _profileLabel(RebuildExplanation explanation) =>
    explanation.label.replaceFirst(_lineAndColumn, '');

String _encodeProfile({
  required String name,
  required List<StepProfile> profiles,
}) {
  final json = const JsonEncoder.withIndent('  ').convert({
    'name': name,
    'steps': [for (final profile in profiles) profile.toJson()],
  });
  return '$json\n';
}

/// The steps saved at [path]; fails the test when the file is missing or
/// unreadable, showing the [actual] profile in the first case.
List<StepProfile> _readProfile({
  required String name,
  required String path,
  required List<StepProfile> actual,
}) {
  final content = readProfile(path);
  if (content == null) {
    fail(
      'No rebuild profile "$name" at $path.\n'
      'Run `flutter test --update-goldens` to create it. Current profile:\n'
      '${actual.map((step) => '  ${step.name}: ${step.summary}').join('\n')}',
    );
  }
  try {
    return switch (jsonDecode(content)) {
      {'steps': final List<Object?> steps} => [
        for (final step in steps) StepProfile.fromJson(step),
      ],
      final other => throw FormatException('No "steps" list in $other'),
    };
  } on FormatException catch (error) {
    fail(
      'Unreadable rebuild profile $path: $error\n'
      'Run `flutter test --update-goldens` to rewrite it.',
    );
  }
}
