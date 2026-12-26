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

/// The tests of a Fiber app in one import.
///
/// An app imports this library in its tests, and lists no test package in
/// its pubspec. It gives `testWidgets`, `expect` and `find`, and the tests
/// of ViewModels: `notifierTest`, `expectRebuilds`, `expectNoUselessNotifies`,
/// `expectRebuildProfile`, `expectBudget`, `notifierModelTest` and
/// `monkeyTest`, `startNetworkImageCacheForTest`, which starts the cache of
/// `NetworkImageView` on a fake client and a folder of the test, and
/// `tester.pumpApp`, which starts the root of the app as `runApp` does:
///
/// ```dart
/// import 'package:fiber_app/mobile.dart';
/// import 'package:fiber_app/testing.dart';
///
/// void main() {
///   setUp(resetProviderStats);
///   notifierTest<CartViewModel>(
///     'adding a product notifies once',
///     build: CartViewModel.new,
///     act: (cart) => cart.add(product),
///     expectNotifies: 1,
///   );
/// }
/// ```
///
/// It also gives the hooks of the debug protocol, `debugProviderPostEvent`, `debugExplainRebuildsExtension` and
/// `debugRebuildOverlayExtension`, which a test of a DevTools extension records or calls instead of a running app.
///
/// Import it from the `test` folder only, never from `lib`.
library;

export 'package:fiber_app/src/state/debug/provider_debug.dart'
    show debugExplainRebuildsExtension, debugProviderPostEvent, debugRebuildOverlayExtension;
export 'package:fiber_app/src/testing/monkey/monkey_report.dart' show MonkeyReport;
export 'package:fiber_app/src/testing/monkey/monkey_test.dart' show monkeyTest;
export 'package:fiber_app/src/testing/monkey/settings/monkey_weights.dart' show MonkeyWeights;
export 'package:fiber_app/src/testing/notifiers/model_test/find_notifier_model_failure.dart'
    show findNotifierModelFailure;
export 'package:fiber_app/src/testing/notifiers/model_test/notifier_model_test.dart'
    show notifierModelTest, runNotifierModelTest;
export 'package:fiber_app/src/testing/notifiers/model_test/run/outcome/model_test_failure.dart' show ModelTestFailure;
export 'package:fiber_app/src/testing/notifiers/model_test/run/outcome/model_test_result.dart' show ModelTestResult;
export 'package:fiber_app/src/testing/notifiers/model_test/spec/model_random.dart' show ModelRandom;
export 'package:fiber_app/src/testing/notifiers/model_test/spec/notifier_action.dart' show NotifierAction;
export 'package:fiber_app/src/testing/notifiers/model_test/spec/notifier_invariant.dart' show NotifierInvariant;
export 'package:fiber_app/src/testing/notifiers/model_test/spec/notifier_snapshot.dart' show NotifierSnapshot;
export 'package:fiber_app/src/testing/notifiers/notifier_test/notifier_test.dart' show notifierTest, runNotifierTest;
export 'package:fiber_app/src/testing/performance/budget/budget.dart' show Budget;
export 'package:fiber_app/src/testing/performance/budget/budget_report.dart' show BudgetReport;
export 'package:fiber_app/src/testing/performance/budget/expect_budget.dart' show expectBudget;
export 'package:fiber_app/src/testing/performance/rebuilds/expect_rebuilds.dart' show expectRebuilds;
export 'package:fiber_app/src/testing/performance/rebuilds/profile/expect_rebuild_profile.dart'
    show expectRebuildProfile;
export 'package:fiber_app/src/testing/performance/rebuilds/profile/rebuild_step.dart' show RebuildStep;
export 'package:fiber_app/src/testing/performance/rebuilds/rebuild_recording.dart' show defaultMaxFrames;
export 'package:fiber_app/src/testing/performance/stats/expect_no_useless_notifies.dart' show expectNoUselessNotifies;
export 'package:fiber_app/src/testing/performance/stats/reset_provider_stats.dart' show resetProviderStats;
export 'package:fiber_app/src/testing/tester/app_tester.dart';
export 'package:fiber_app_network_media/testing.dart';
export 'package:flutter_test/flutter_test.dart';
