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
import 'package:fiber_app/src/state/propagation/scope/create.dart';
import 'package:fiber_app/src/state/scope/provider_state_notifier.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The signature of [Provider.builder].
typedef ProviderWidgetBuilder<T> = Widget Function(BuildContext context, T provider, Widget? child);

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
///
/// Each constructor builds its own kind of scope, so a [Provider] always
/// holds exactly one of a factory or an existing notifier, never both.
sealed class Provider<T extends ChangeNotifier> extends StatelessWidget {
  /// Builds the screen. Never rebuilt by `notifyListeners()`.
  final ProviderWidgetBuilder<T> builder;

  /// An optional widget passed back to [builder].
  final Widget? child;

  /// Creates the notifier with [create] and disposes it when this widget is
  /// removed from the tree.
  const factory Provider({
    Key? key,
    required Create<T> create,
    required ProviderWidgetBuilder<T> builder,
    Widget? child,
  }) = _CreatingProvider<T>;

  /// Exposes an existing [value]. It is not disposed when this widget is
  /// removed from the tree.
  const factory Provider.value({Key? key, required T value, required ProviderWidgetBuilder<T> builder, Widget? child}) =
      _ValueProvider<T>;

  /// Gives [builder] and [child] to both kinds of scope.
  const Provider._({super.key, required this.builder, required this.child});

  /// The screen below the scope of the notifier, built once.
  Widget _screen(BuildContext context, Widget? child) => _ProviderScreen<T>(builder: builder, child: child);
}

/// A [Provider] that creates its notifier and disposes it.
final class _CreatingProvider<T extends ChangeNotifier> extends Provider<T> {
  final Create<T> create;

  const _CreatingProvider({super.key, required this.create, required super.builder, super.child}) : super._();

  @override
  Widget build(BuildContext context) => ProviderStateNotifier<T>(create: create, builder: _screen, child: child);

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(FlagProperty('create', value: true, ifTrue: 'create'));
  }
}

/// A [Provider] that exposes a notifier owned elsewhere.
final class _ValueProvider<T extends ChangeNotifier> extends Provider<T> {
  final T value;

  const _ValueProvider({super.key, required this.value, required super.builder, super.child}) : super._();

  @override
  Widget build(BuildContext context) => ProviderStateNotifier<T>.value(value: value, builder: _screen, child: child);

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<T>('value', value));
  }
}

/// The screen of a [Provider], below the scope of its notifier.
final class _ProviderScreen<T extends ChangeNotifier> extends StatelessWidget {
  final ProviderWidgetBuilder<T> builder;
  final Widget? child;

  const _ProviderScreen({required this.builder, required this.child});

  @override
  Widget build(BuildContext context) => builder(context, findNotifier<T>(context), child);
}
