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

import 'package:flutter/foundation.dart';

/// What an action cost, returned by `expectBudget`.
///
/// Each count matches the cap of the same name in `Budget`: print the report
/// of a first run to get the numbers to write in the budget.
///
/// ```dart
/// final report = await expectBudget(tester: tester, action: addItem);
/// debugPrint('$report');
/// ```
@immutable
final class BudgetReport {
  /// The builds of `ProviderBuilder`s (see `Budget.maxBuilds`).
  final int builds;

  /// The `select` evaluations (see `Budget.maxSelectEvaluations`).
  final int selectEvaluations;

  /// The frames pumped (see `Budget.maxFrames`).
  final int frames;

  /// The builds of all widgets (see `Budget.maxWidgetBuilds`).
  final int widgetBuilds;

  /// The `notifyListeners()` calls (see `Budget.maxNotifies`).
  final int notifies;

  /// [builds] per `ProviderBuilder` label, adding up to [builds].
  final Map<String, int> buildsByLabel;

  /// A report of the given counts.
  const BudgetReport({
    required this.builds,
    required this.selectEvaluations,
    required this.frames,
    required this.widgetBuilds,
    required this.notifies,
    this.buildsByLabel = const {},
  });

  @override
  String toString() =>
      'builds: $builds, select evaluations: $selectEvaluations, '
      'frames: $frames, widget builds: $widgetBuilds, notifies: $notifies';
}
