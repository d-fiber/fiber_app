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

import 'package:fiber_app/src/provider/testing/model_test/model_test_failure.dart';
import 'package:flutter/foundation.dart';

/// The result of `findNotifierModelFailure` and `runNotifierModelTest`.
///
/// ```dart
/// final result = await findNotifierModelFailure<CartVM>(...);
/// expect(result.failure?.sequence, ['add', 'add', 'clear']);
/// ```
@immutable
final class ModelTestResult {
  /// The seed used: the given one, or a random one.
  final int seed;

  /// The runs executed, up to the failing one.
  final int runs;

  /// The steps executed by all the runs, the replays of a failure not
  /// included.
  final int steps;

  /// The first failure, shortened, or `null` if every run passed.
  final ModelTestFailure? failure;

  /// The result of [runs] runs with [seed], made by the kit.
  @internal
  const ModelTestResult.fromRuns({
    required this.seed,
    required this.runs,
    required this.steps,
    this.failure,
  });
}
