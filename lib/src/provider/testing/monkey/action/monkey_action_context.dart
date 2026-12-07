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

import 'dart:math' as math;

import 'package:fiber_app/src/provider/testing/monkey/target/target_description.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// What a `MonkeyAction` acts with: the tester, the generator of the run,
/// the settings of the actions and the log the action writes its line to.
@internal
final class MonkeyActionContext {
  /// The tester of the screen.
  final WidgetTester tester;

  /// The generator of the test.
  final math.Random random;

  /// The texts entered in text fields.
  final List<String> texts;

  /// The longest pump.
  final Duration maxPump;

  /// The actions done, one line each.
  final List<String> log;

  /// A context drawing from [random], logged in [log].
  const MonkeyActionContext({
    required this.tester,
    required this.random,
    required this.texts,
    required this.maxPump,
    required this.log,
  });

  /// One of [targets], which must not be empty, drawn from [random].
  Element pick(List<Element> targets) =>
      targets[random.nextInt(targets.length)];
}

/// [duration] in milliseconds, e.g. `300ms`.
@internal
String formatMilliseconds(Duration duration) => '${duration.inMilliseconds}ms';

/// The global position of the center of [element]; throws a [StateError]
/// when it has no `RenderBox`.
@internal
Offset centerOf(Element element) {
  final box = element.renderObject;
  if (box is! RenderBox) {
    throw StateError('${describeTarget(element)} has no RenderBox');
  }
  return box.localToGlobal(box.size.center(Offset.zero));
}

/// [offset] as the monkey log shows it, e.g. `(400.0, 300.0)`.
@internal
String describePoint(Offset offset) =>
    '(${offset.dx.toStringAsFixed(1)}, ${offset.dy.toStringAsFixed(1)})';
