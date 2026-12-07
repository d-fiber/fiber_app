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

import 'package:fiber_app/src/provider/testing/model_test/model_random.dart';
import 'package:flutter/foundation.dart';

/// One action of `notifierModelTest`: [run] calls methods of the notifier
/// with arguments drawn from a [ModelRandom].
///
/// The test chains actions at random. The [name] is printed in the failing
/// sequence, [when] keeps an action out while it makes no sense, and
/// [weight] makes it come up more often.
///
/// ```dart
/// NotifierAction<CartVM>(
///   name: 'toggle',
///   run: (notifier, random) =>
///       notifier.toggle(random.index(notifier.state.items.length)),
///   when: (provider) => provider.state.items.isNotEmpty,
///   weight: 3,
/// );
/// ```
@immutable
final class NotifierAction<T> {
  /// The name printed in the failing sequence, unique among the actions of a
  /// test.
  final String name;

  /// What the action does. May be async: it is awaited.
  final FutureOr<void> Function(T notifier, ModelRandom random) run;

  /// The precondition of the action, such as "the cart is not empty", or
  /// `null` when it is always possible.
  ///
  /// A replayed step whose precondition is false is skipped.
  final bool Function(T notifier)? when;

  /// How often this action is chosen relative to the others, at least 1.
  final int weight;

  /// An action named [name] running [run], chosen only when [when] returns
  /// `true`, [weight] times more often than an action of weight 1.
  const NotifierAction({
    required this.name,
    required this.run,
    this.when,
    this.weight = 1,
  }) : assert(weight > 0, 'weight must be positive');

  @override
  String toString() => 'NotifierAction($name)';
}
