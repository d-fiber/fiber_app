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

import 'package:fiber_app/src/provider/propagation/scope/notifier_scope.dart';
import 'package:fiber_app/src/provider/propagation/scope/notifier_source.dart';
import 'package:fiber_app/src/provider/scope/create.dart';
import 'package:fiber_app/src/provider/scope/provider_setup_error.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Provides a `ProviderNotifier`, or any [ChangeNotifier], to the widgets
/// below, without building a screen.
///
/// Use it for a notifier shared by several screens, above `MaterialApp`, or
/// when the content below is not a screen built once; for a screen, prefer
/// `Provider`. The widgets below find it with `ProviderBuilder<P>` and
/// `context.read<P>()`, and this widget itself never rebuilds on a notify.
///
/// ```dart
/// ProviderStateNotifier<ProviderAuth>(
///   create: (_) => ProviderAuth(),
///   child: const MaterialApp(home: HomePage()),
/// )
/// ```
///
/// With `create`, the notifier is created once, at the first read when
/// `lazy` is true (the default) or at the first build otherwise, and
/// disposed when this widget leaves the tree. With
/// [ProviderStateNotifier.value], it is never disposed here: its owner does
/// it.
final class ProviderStateNotifier<P extends ChangeNotifier>
    extends StatelessWidget {
  final NotifierSource<P> _source;
  final TransitionBuilder? _builder;
  final Widget? _child;

  /// Creates the notifier with [create], once, and disposes it when this
  /// widget leaves the tree.
  ProviderStateNotifier({
    super.key,
    required Create<P> create,
    bool? lazy,
    this._builder,
    this._child,
  }) : _source = CreatedNotifier<P>(create: create, isLazy: lazy ?? true);

  /// Provides an existing [value]. It is not disposed when this widget leaves
  /// the tree.
  ProviderStateNotifier.value({
    super.key,
    required P value,
    this._builder,
    this._child,
  }) : _source = GivenNotifier<P>(value);

  @override
  Widget build(BuildContext context) {
    assert(
      P != ChangeNotifier,
      'ProviderStateNotifier<ChangeNotifier>: the type argument is missing or '
      'was inferred as ChangeNotifier, so ProviderBuilder<ProviderMy> could '
      'not find it (the lookup is by exact type). Write the type of the '
      'notifier: Provider<ProviderMy>(...).',
    );
    return NotifierScope<P>(source: _source, child: _content());
  }

  /// Throws a [ProviderMissingContentError] when there is neither a child
  /// nor a builder.
  Widget _content() {
    final builder = _builder;
    final child = _child;
    if (builder != null) {
      return Builder(builder: (context) => builder(context, child));
    }
    if (child != null) return child;
    throw ProviderMissingContentError(P);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(_source.toDiagnosticsNode());
  }
}
