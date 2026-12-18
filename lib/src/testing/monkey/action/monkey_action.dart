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

/// A press at the center of a hit-testable gesture detector: the
/// subclasses choose the gesture.
@internal
sealed class PressAction extends MonkeyAction {
  const PressAction();

  /// The gesture as the log names it, e.g. `long press`.
  String get gesture;

  @override
  bool hasTargetIn(MonkeyTargets targets) => targets.tappable.isNotEmpty;

  @override
  Future<void> perform({
    required MonkeyActionContext context,
    required MonkeyTargets targets,
    required String prefix,
  }) async {
    final target = context.pick(targets.tappable);
    final center = centerOf(target);
    context.log.add('$prefix $gesture ${describeTarget(target)} at ${describePoint(center)}');
    await press(tester: context.tester, position: center);
  }

  /// Presses [position] with [tester].
  Future<void> press({required WidgetTester tester, required Offset position});
}

/// A tap at the center of a hit-testable gesture detector.
@internal
final class TapAction extends PressAction {
  /// The tap action.
  const TapAction();

  @override
  String get gesture => 'tap';

  @override
  int weightIn(MonkeyWeights weights) => weights.tap;

  @override
  Future<void> press({required WidgetTester tester, required Offset position}) => tester.tapAt(position);
}

/// A long press at the center of a hit-testable gesture detector.
@internal
final class LongPressAction extends PressAction {
  /// The long press action.
  const LongPressAction();

  @override
  String get gesture => 'long press';

  @override
  int weightIn(MonkeyWeights weights) => weights.longPress;

  @override
  Future<void> press({required WidgetTester tester, required Offset position}) => tester.longPressAt(position);
}

/// A drag of a hit-testable `Scrollable` along its axis, by up to 400
/// pixels either way.
@internal
final class ScrollAction extends MonkeyAction {
  /// The scroll action.
  const ScrollAction();

  @override
  int weightIn(MonkeyWeights weights) => weights.scroll;

  @override
  bool hasTargetIn(MonkeyTargets targets) => targets.scrollable.isNotEmpty;

  @override
  Future<void> perform({
    required MonkeyActionContext context,
    required MonkeyTargets targets,
    required String prefix,
  }) async {
    final target = context.pick(targets.scrollable);
    final scrollable = target.widget as Scrollable;
    final distance = (context.random.nextDouble() * 800 - 400).roundToDouble();
    final offset = switch (axisDirectionToAxis(scrollable.axisDirection)) {
      Axis.vertical => Offset(0, distance),
      Axis.horizontal => Offset(distance, 0),
    };
    final center = centerOf(target);
    context.log.add(
      '$prefix drag ${describeTarget(target)} at ${describePoint(center)} by '
      '${describePoint(offset)}',
    );
    await context.tester.dragFrom(center, offset);
  }
}

/// A random text entered in an editable text field, followed by the "done"
/// action one time out of three.
@internal
final class EnterTextAction extends MonkeyAction {
  /// The text entry action.
  const EnterTextAction();

  @override
  int weightIn(MonkeyWeights weights) => weights.enterText;

  @override
  bool hasTargetIn(MonkeyTargets targets) => targets.editable.isNotEmpty;

  @override
  Future<void> perform({
    required MonkeyActionContext context,
    required MonkeyTargets targets,
    required String prefix,
  }) async {
    final target = context.pick(targets.editable);
    final text = context.pick(context.texts);
    final isDone = context.random.nextInt(3) == 0;
    context.log.add(
      "$prefix enter '$text' in ${describeTarget(target)}"
      '${isDone ? ' + done' : ''}',
    );
    await context.tester.enterText(find.byElementPredicate((element) => identical(element, target)), text);
    if (isDone) {
      await context.tester.testTextInput.receiveAction(TextInputAction.done);
    }
  }
}

/// A pop of the innermost navigator (`Navigator.maybePop`), the back button.
@internal
final class BackAction extends MonkeyAction {
  /// The back action.
  const BackAction();

  @override
  int weightIn(MonkeyWeights weights) => weights.back;

  @override
  bool hasTargetIn(MonkeyTargets targets) => targets.navigators.isNotEmpty;

  @override
  Future<void> perform({
    required MonkeyActionContext context,
    required MonkeyTargets targets,
    required String prefix,
  }) async {
    context.log.add('$prefix back (Navigator.maybePop)');
    unawaited(targets.navigators.last.maybePop());
  }
}

/// A pump of a random duration, from 0 to the longest pump.
///
/// Always possible and of weight at least 1, so that the monkey has something
/// to do on a screen without targets.
@internal
final class PumpAction extends MonkeyAction {
  /// The pump action.
  const PumpAction();

  @override
  int weightIn(MonkeyWeights weights) => math.max(weights.pump, 1);

  @override
  bool hasTargetIn(MonkeyTargets targets) => true;

  @override
  Future<void> perform({
    required MonkeyActionContext context,
    required MonkeyTargets targets,
    required String prefix,
  }) async {
    final maxPump = context.maxPump;
    final durations = [
      Duration.zero,
      const Duration(milliseconds: 16),
      const Duration(milliseconds: 100),
      const Duration(milliseconds: 300),
      const Duration(seconds: 1),
      maxPump,
    ].where((duration) => duration <= maxPump).toList();
    final duration = context.pick(durations);
    context.log.add('$prefix pump ${formatMilliseconds(duration)}');
    await context.tester.pump(duration);
  }
}
