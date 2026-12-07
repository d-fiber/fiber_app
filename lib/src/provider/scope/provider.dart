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
import 'package:fiber_app/src/provider/scope/create.dart';
import 'package:fiber_app/src/provider/scope/provider_state_notifier.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The signature of [Provider.builder].
typedef ProviderWidgetBuilder<T> = Widget Function(
  BuildContext context,
  T provider,
  Widget? child,
);

/// Creates the view model of a screen and builds the screen once.
///
/// A screen that listens to its view model as a whole rebuilds entirely on
/// every change. Here [builder] runs once; wrap the parts that show the
/// state in a `ProviderBuilder`, so that only those parts rebuild:
///
/// ```dart
/// Provider(
///   create: (_) => ProviderMyView(),
///   builder: (context, provider, child) => Scaffold(
///     body: ProviderBuilder<ProviderMyView>(
///       builder: (p) => Text(p.state.title),
///     ),
///   ),
/// )
/// ```
///
/// Use [Provider.value] to show a notifier owned elsewhere.
final class Provider<T extends ChangeNotifier> extends StatelessWidget {
  /// Creates the notifier, once. `null` with [Provider.value].
  final Create<T>? create;

  /// The existing notifier given to [Provider.value], `null` with the
  /// default constructor.
  final T? value;

  /// Builds the screen. Never rebuilt by `notifyListeners()`.
  final ProviderWidgetBuilder<T> builder;

  /// An optional widget passed back to [builder].
  final Widget? child;

  /// Creates the notifier with [create] and disposes it when this widget is
  /// removed from the tree.
  const Provider({
    super.key,
    required Create<T> this.create,
    required this.builder,
    this.child,
  }) : value = null;

  /// Exposes an existing [value]. It is not disposed when this widget is
  /// removed from the tree.
  const Provider.value({
    super.key,
    required T this.value,
    required this.builder,
    this.child,
  }) : create = null;

  @override
  Widget build(BuildContext context) {
    return switch (this) {
      Provider<T>(:final value?) => ProviderStateNotifier<T>.value(
        value: value,
        builder: (context, child) =>
            _ProviderScreen<T>(builder: builder, child: child),
        child: child,
      ),
      Provider<T>(:final create!) => ProviderStateNotifier<T>(
        create: create,
        builder: (context, child) =>
            _ProviderScreen<T>(builder: builder, child: child),
        child: child,
      ),
    };
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty<T>('value', value, defaultValue: null))
      ..add(FlagProperty('create', value: create != null, ifTrue: 'create'));
  }
}

/// The screen of a [Provider], below the scope of its notifier.
final class _ProviderScreen<T extends ChangeNotifier> extends StatelessWidget {
  final ProviderWidgetBuilder<T> builder;
  final Widget? child;

  const _ProviderScreen({required this.builder, required this.child});

  @override
  Widget build(BuildContext context) =>
      builder(context, findNotifier<T>(context), child);
}
