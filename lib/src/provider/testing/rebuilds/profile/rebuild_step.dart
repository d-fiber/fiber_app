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
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

/// One step of `expectRebuildProfile`: an action whose rebuilds are saved in
/// the profile under [name].
///
/// ```dart
/// RebuildStep(
///   name: 'toggle',
///   action: (tester) => provider.toggle(0),
///   budget: const Budget(maxBuilds: 1),
/// );
/// ```
@immutable
final class RebuildStep {
  /// The name of this step in the profile, unique in it, such as `'toggle'`.
  final String name;

  /// What this step does, such as `(tester) => provider.toggle(0)`.
  final FutureOr<void> Function(WidgetTester tester) action;

  /// Whether frames are pumped after [action] until the screen is idle.
  final bool pump;

  /// The caps on the cost of this step, or `null` for none.
  ///
  /// Checked on every run, `--update-goldens` included: unlike the profile,
  /// a budget is never rewritten. The clock does not advance after the
  /// action, so an animation counts at most 10 frames.
  final Budget? budget;

  /// A step named [name] that runs [action], then pumps frames unless
  /// [pump] is `false`, and checks [budget] if given.
  const RebuildStep({
    required this.name,
    required this.action,
    this.pump = true,
    this.budget,
  });
}
