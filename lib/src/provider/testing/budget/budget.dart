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

import 'package:fiber_app/src/provider/testing/budget/budget_report.dart';
import 'package:flutter/foundation.dart';

/// Caps on what an action may cost, counted rather than timed.
///
/// Use it to keep a screen fast: a `select` removed or a notify added makes
/// the test fail. A timed budget fails on a busy machine; counts are the same
/// on every run, so a budget written once raises no false alarm.
///
/// A `null` cap is not checked. Give it to a `RebuildStep` of
/// `expectRebuildProfile`, or pass the same caps to `expectBudget`.
///
/// ```dart
/// RebuildStep(
///   name: 'toggle',
///   action: (tester) => provider.toggle(0),
///   budget: const Budget(maxBuilds: 1, maxSelectEvaluations: 3),
/// );
/// ```
@immutable
final class Budget {
  /// The most builds of `ProviderBuilder`s allowed (the builds
  /// `expectRebuilds` counts).
  final int? maxBuilds;

  /// The most runs of the `select` of the `ProviderBuilder`s allowed: each
  /// notify runs the `select` of every builder listening to it.
  final int? maxSelectEvaluations;

  /// The most frames allowed, those of the action and those until the screen
  /// is idle.
  final int? maxFrames;

  /// The most builds of widgets allowed, every widget counted,
  /// `ProviderBuilder`s included.
  ///
  /// The count may vary by one or two with what earlier tests of the file
  /// left behind (focus, hover): leave some slack.
  final int? maxWidgetBuilds;

  /// The most `notifyListeners()` calls allowed, on the notifiers a
  /// `ProviderBuilder` listens to.
  final int? maxNotifies;

  /// A budget with the given caps; the ones left `null` are not checked.
  const Budget({
    this.maxBuilds,
    this.maxSelectEvaluations,
    this.maxFrames,
    this.maxWidgetBuilds,
    this.maxNotifies,
  });

  /// The caps exceeded by [report], one line each such as `builds: 3 > 1`,
  /// empty when [report] is within this budget.
  List<String> violations(BudgetReport report) => [
    if (maxBuilds case final max? when report.builds > max)
      'builds: ${report.builds} > $max',
    if (maxSelectEvaluations case final max?
        when report.selectEvaluations > max)
      'select evaluations: ${report.selectEvaluations} > $max',
    if (maxFrames case final max? when report.frames > max)
      'frames: ${report.frames} > $max',
    if (maxWidgetBuilds case final max? when report.widgetBuilds > max)
      'widget builds: ${report.widgetBuilds} > $max',
    if (maxNotifies case final max? when report.notifies > max)
      'notifies: ${report.notifies} > $max',
  ];

  @override
  String toString() {
    final caps = [
      if (maxBuilds != null) 'maxBuilds: $maxBuilds',
      if (maxSelectEvaluations != null)
        'maxSelectEvaluations: $maxSelectEvaluations',
      if (maxFrames != null) 'maxFrames: $maxFrames',
      if (maxWidgetBuilds != null) 'maxWidgetBuilds: $maxWidgetBuilds',
      if (maxNotifies != null) 'maxNotifies: $maxNotifies',
    ];
    return 'Budget(${caps.join(', ')})';
  }
}
