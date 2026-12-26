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
import 'dart:math' as math;

import 'package:fiber_app/src/testing/common/failure_text.dart';
import 'package:fiber_app/src/testing/monkey/action/monkey_action_context.dart';
import 'package:fiber_app/src/testing/monkey/settings/monkey_weights.dart';
import 'package:fiber_app/src/testing/monkey/target/monkey_targets.dart';
import 'package:fiber_app/src/testing/monkey/target/target_description.dart';
import 'package:fiber_app/src/testing/monkey/target/target_position.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

part 'monkey_actions/back_action.dart';
part 'monkey_actions/enter_text_action.dart';
part 'monkey_actions/long_press_action.dart';
part 'monkey_actions/press_action.dart';
part 'monkey_actions/pump_action.dart';
part 'monkey_actions/scroll_action.dart';
part 'monkey_actions/tap_action.dart';

/// A kind of action of the monkey: its weight, whether the screen offers a
/// target for it, and how it is performed.
///
/// Every random value comes from the generator of the context, so that the
/// same seed does the same actions.
@internal
sealed class MonkeyAction {
  /// Every kind of action, in the order the choice is drawn in.
  static const List<MonkeyAction> all = [
    TapAction(),
    LongPressAction(),
    ScrollAction(),
    EnterTextAction(),
    BackAction(),
    PumpAction(),
  ];

  const MonkeyAction();

  /// The weight of this kind in [weights].
  int weightIn(MonkeyWeights weights);

  /// Whether [targets] holds something this kind can act on.
  bool hasTargetIn(MonkeyTargets targets);

  /// Whether the monkey may pick this kind: [weights] gives it a weight
  /// and [targets] something to act on.
  bool isPossible({required MonkeyTargets targets, required MonkeyWeights weights}) =>
      hasTargetIn(targets) && weightIn(weights) > 0;

  /// Performs this action on one of [targets] and logs it in [context]
  /// after [prefix] (the step number).
  Future<void> perform({required MonkeyActionContext context, required MonkeyTargets targets, required String prefix});
}
