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

import 'package:fiber_app/src/provider/testing/monkey/monkey_weights.dart';
import 'package:fiber_app/src/provider/testing/monkey/target/monkey_target_filter.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// What the monkey can act on in the current tree, found before each step.
///
/// A list is left empty when the weights of its kinds are all 0, so that the
/// tree is not searched for nothing.
@internal
final class MonkeyTargets {
  /// The hit-testable gesture detectors.
  final List<Element> tappable;

  /// The hit-testable `Scrollable`s.
  final List<Element> scrollable;

  /// The hit-testable `EditableText`s that are not read-only.
  final List<Element> editable;

  /// Every navigator, the innermost last; not filtered.
  final List<NavigatorState> navigators;

  /// The targets of the current tree that [filter] allows.
  factory MonkeyTargets.find({
    required WidgetTester tester,
    required MonkeyWeights weights,
    required MonkeyTargetFilter filter,
  }) {
    List<Element> allowed(Finder finder) =>
        finder.hitTestable().evaluate().where(filter.allows).toList();
    return MonkeyTargets._(
      tappable: weights.tap > 0 || weights.longPress > 0
          ? allowed(find.byType(RawGestureDetector))
          : const [],
      scrollable: weights.scroll > 0
          ? allowed(find.byType(Scrollable))
          : const [],
      editable: weights.enterText > 0
          ? allowed(
              find.byWidgetPredicate(
                (widget) => widget is EditableText && !widget.readOnly,
              ),
            )
          : const [],
      navigators: weights.back > 0
          ? tester.stateList<NavigatorState>(find.byType(Navigator)).toList()
          : const [],
    );
  }

  const MonkeyTargets._({
    required this.tappable,
    required this.scrollable,
    required this.editable,
    required this.navigators,
  });
}
