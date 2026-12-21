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

import 'package:fiber_app/src/state/propagation/lookup/notifier_lookup.dart';
import 'package:fiber_app/src/state/scope/multi/provider_multi.dart';
import 'package:fiber_app/src/state/scope/multi/provider_multi_slot.dart';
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
  /// Creates notifier 1, once, or null when the screen is built with
  /// [ProviderMulti6.withContext].
  final P1 Function()? create1;

  final P1 Function(BuildContext context)? _create1WithContext;

  /// Creates notifier 2, once, or null when the screen is built with
  /// [ProviderMulti6.withContext].
  final P2 Function()? create2;

  final P2 Function(BuildContext context)? _create2WithContext;

  /// Creates notifier 3, once, or null when the screen is built with
  /// [ProviderMulti6.withContext].
  final P3 Function()? create3;

  final P3 Function(BuildContext context)? _create3WithContext;

  /// Creates notifier 4, once, or null when the screen is built with
  /// [ProviderMulti6.withContext].
  final P4 Function()? create4;

  final P4 Function(BuildContext context)? _create4WithContext;

  /// Creates notifier 5, once, or null when the screen is built with
  /// [ProviderMulti6.withContext].
  final P5 Function()? create5;

  final P5 Function(BuildContext context)? _create5WithContext;

  /// Creates notifier 6, once, or null when the screen is built with
  /// [ProviderMulti6.withContext].
  final P6 Function()? create6;

  final P6 Function(BuildContext context)? _create6WithContext;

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
    required P1 Function() this.create1,
    required P2 Function() this.create2,
    required P3 Function() this.create3,
    required P4 Function() this.create4,
    required P5 Function() this.create5,
    required P6 Function() this.create6,
    required this.builder,
  }) : _create1WithContext = null,
       _create2WithContext = null,
       _create3WithContext = null,
       _create4WithContext = null,
       _create5WithContext = null,
       _create6WithContext = null;

  /// The notifiers created by `create` functions that take the context
  /// of their scope: each one reads the notifiers created before it, so a
  /// notifier can depend on another one and listen to it.
  ///
  /// ```dart
  /// ProviderMulti6.withContext(
  ///   create1: (_) => Provider1(),
  ///   create2: (context) => Provider2(context.read<Provider1>()),
  ///   create3: (context) => Provider3(context.read<Provider2>()),
  ///   create4: (context) => Provider4(context.read<Provider3>()),
  ///   create5: (context) => Provider5(context.read<Provider4>()),
  ///   create6: (context) => Provider6(context.read<Provider5>()),
  ///   builder: (context, provider1, provider2, provider3, provider4, provider5, provider6) => ...,
  /// );
  /// ```
  const ProviderMulti6.withContext({
    super.key,
    required P1 Function(BuildContext context) create1,
    required P2 Function(BuildContext context) create2,
    required P3 Function(BuildContext context) create3,
    required P4 Function(BuildContext context) create4,
    required P5 Function(BuildContext context) create5,
    required P6 Function(BuildContext context) create6,
    required this.builder,
  }) : create1 = null,
       create2 = null,
       create3 = null,
       create4 = null,
       create5 = null,
       create6 = null,
       _create1WithContext = create1,
       _create2WithContext = create2,
       _create3WithContext = create3,
       _create4WithContext = create4,
       _create5WithContext = create5,
       _create6WithContext = create6;

  @override
  List<ProviderMultiSlot<ChangeNotifier>> get slots => [
    ProviderMultiSlot<P1>(_create1WithContext ?? (_) => create1!()),
    ProviderMultiSlot<P2>(_create2WithContext ?? (_) => create2!()),
    ProviderMultiSlot<P3>(_create3WithContext ?? (_) => create3!()),
    ProviderMultiSlot<P4>(_create4WithContext ?? (_) => create4!()),
    ProviderMultiSlot<P5>(_create5WithContext ?? (_) => create5!()),
    ProviderMultiSlot<P6>(_create6WithContext ?? (_) => create6!()),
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
