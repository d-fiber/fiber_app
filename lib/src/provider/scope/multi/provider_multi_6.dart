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

import 'package:fiber_app/src/provider/propagation/lookup/notifier_lookup.dart';
import 'package:fiber_app/src/provider/scope/multi/provider_multi.dart';
import 'package:fiber_app/src/provider/scope/multi/provider_multi_slot.dart';
import 'package:flutter/widgets.dart';

/// A screen built once with six notifiers, created with it and disposed
/// when it leaves the tree.
///
/// Use it when a screen needs several view models, such as one of its own
/// next to a shared one, instead of nesting `Provider`s. The types are
/// inferred from the `create` functions, and the parts that change are
/// wrapped in `ProviderBuilder<P1>(...)`:
///
/// ```dart
/// ProviderMulti6(
///   create1: Provider1.new,
///   create2: Provider2.new,
///   create3: Provider3.new,
///   create4: Provider4.new,
///   create5: Provider5.new,
///   create6: Provider6.new,
///   builder: (context, provider1, provider2, provider3, provider4, provider5, provider6) => ...,
/// );
/// ```
///
/// Each notifier can also be read lower in the tree with
/// `context.read<P1>()`. The six types must be different.
final class ProviderMulti6<
  P1 extends ChangeNotifier,
  P2 extends ChangeNotifier,
  P3 extends ChangeNotifier,
  P4 extends ChangeNotifier,
  P5 extends ChangeNotifier,
  P6 extends ChangeNotifier
>
    extends ProviderMulti {
  /// Creates notifier 1, once.
  final P1 Function() create1;

  /// Creates notifier 2, once.
  final P2 Function() create2;

  /// Creates notifier 3, once.
  final P3 Function() create3;

  /// Creates notifier 4, once.
  final P4 Function() create4;

  /// Creates notifier 5, once.
  final P5 Function() create5;

  /// Creates notifier 6, once.
  final P6 Function() create6;

  /// Builds the screen once. Never rebuilt by `notifyListeners()`.
  final Widget Function(
    BuildContext context,
    P1 provider1,
    P2 provider2,
    P3 provider3,
    P4 provider4,
    P5 provider5,
    P6 provider6,
  )
  builder;

  /// The notifiers created by the `create` functions, given to [builder].
  const ProviderMulti6({
    super.key,
    required this.create1,
    required this.create2,
    required this.create3,
    required this.create4,
    required this.create5,
    required this.create6,
    required this.builder,
  });

  @override
  List<ProviderMultiSlot<ChangeNotifier>> get slots => [
    ProviderMultiSlot<P1>(create1),
    ProviderMultiSlot<P2>(create2),
    ProviderMultiSlot<P3>(create3),
    ProviderMultiSlot<P4>(create4),
    ProviderMultiSlot<P5>(create5),
    ProviderMultiSlot<P6>(create6),
  ];

  @override
  Widget buildScreen(BuildContext context) => builder(
    context,
    findNotifier<P1>(context),
    findNotifier<P2>(context),
    findNotifier<P3>(context),
    findNotifier<P4>(context),
    findNotifier<P5>(context),
    findNotifier<P6>(context),
  );
}
