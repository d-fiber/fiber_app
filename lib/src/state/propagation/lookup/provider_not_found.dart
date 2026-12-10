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

import 'package:fiber_app/src/state/debug/support/visit_element_tree.dart';
import 'package:fiber_app/src/state/propagation/scope/notifier_scope.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The error thrown when no notifier `T` is found above [context].
///
/// In debug mode, it names the likely cause and its fix: a missing type
/// argument, the context of the widget that creates the `Provider` used
/// instead of the one of its builder, a `Provider<T>` in another route, or
/// a Provider of a subtype or a supertype of `T`.
@internal
FlutterError providerNotFoundError<T extends ChangeNotifier>(BuildContext context) {
  final asking = context.widget.runtimeType;
  if (kReleaseMode) return FlutterError('No Provider<$T> found above $asking.');
  return FlutterError.fromParts([
    ErrorSummary('No Provider<$T> found above this $asking widget.'),
    ErrorDescription(
      'ProviderBuilder<$T>, ProviderOpacity<$T>, ProviderPaint<$T> and '
      'context.read<$T>() use the nearest Provider<$T>, '
      'ProviderStateNotifier<$T> or ProviderMultiN creating a $T above the '
      'BuildContext they are given, matched by exact type.',
    ),
    ..._debugCauses<T>(context),
    context.describeElement('The context used was'),
  ]);
}

List<DiagnosticsNode> _debugCauses<T extends ChangeNotifier>(BuildContext context) {
  if (T == ChangeNotifier) {
    return [
      ErrorHint(
        'The type argument is ChangeNotifier: it is missing (for example '
        'ProviderBuilder(...) instead of ProviderBuilder<ProviderMy>(...)) '
        'or was inferred as ChangeNotifier. Write the type of the notifier '
        'explicitly.',
      ),
    ];
  }
  final ancestors = _ancestorsOf(context);
  final causes = [
    for (final scope in _scopesInTree())
      if (_hintFor<T>(scope: scope, context: context, ancestors: ancestors) case final hint?) hint,
  ];
  if (causes.isNotEmpty) return causes;
  return [
    ErrorHint(
      'No Provider<$T> is mounted. Add a Provider<$T> (or a '
      'ProviderMultiN creating a $T) above this widget. If it was just '
      'added above the root of the app, a hot reload does not run it: '
      'hot restart.',
    ),
  ];
}

/// Why [scope] did not answer the lookup of `T` from [context], or `null`
/// when it has nothing to do with it.
///
/// [ancestors] are the elements above [context].
DiagnosticsNode? _hintFor<T extends ChangeNotifier>({
  required Element scope,
  required BuildContext context,
  required List<Element> ancestors,
}) {
  final widget = scope.widget as NotifierScope<ChangeNotifier>;
  final exposed = widget.debugNotifierType;
  if (exposed == T) {
    return _isBelow(element: scope, context: context) ? _belowHint<T>() : _elsewhereHint<T>();
  }
  if (!ancestors.contains(scope)) return null;
  if (widget.debugExposesSubtypeOf<T>()) {
    return ErrorHint(
      'A Provider<$exposed> is above, and $exposed is a $T, but the '
      'lookup is by exact type: ask for $exposed '
      '(ProviderBuilder<$exposed>, context.read<$exposed>()).',
    );
  }
  if (widget.debugExposesSupertypeOf<T>()) {
    return ErrorHint(
      'A Provider<$exposed> is above: its type argument is $exposed, '
      'not $T, even if it creates a $T. Declare it as Provider<$T>, '
      'or ask for $exposed.',
    );
  }
  return null;
}

/// The hint of a `Provider<T>` created by the widget of the context used.
ErrorHint _belowHint<T>() => ErrorHint(
  'A Provider<$T> is below this context: the BuildContext '
  'used is the one of the widget that creates the Provider, '
  'which is above it. Use the context given to the builder of '
  'the Provider (builder: (context, provider, child) => ...), '
  'or move the code into a widget below it.',
);

/// The hint of a `Provider<T>` mounted out of the ancestors of the context
/// used, most likely in another route.
ErrorHint _elsewhereHint<T>() => ErrorHint(
  'A Provider<$T> exists elsewhere in the tree, but not above '
  'this context, most likely in another route: a Provider is '
  'only visible to its subtree, and a pushed route is not '
  'below the screen that pushed it. Move the Provider<$T> '
  'above the Navigator (above MaterialApp), or give the '
  'existing notifier to the new route with '
  'Provider<$T>.value(value: ...).',
);

/// The elements above [context], nearest first.
List<Element> _ancestorsOf(BuildContext context) {
  final ancestors = <Element>[];
  context.visitAncestorElements((element) {
    ancestors.add(element);
    return true;
  });
  return ancestors;
}

/// The mounted scopes of the whole tree.
List<Element> _scopesInTree() {
  final scopes = <Element>[];
  visitElementTree((element) {
    if (element.widget is NotifierScope) {
      scopes.add(element);
    }
  });
  return scopes;
}

/// Whether [element] is a descendant of [context].
bool _isBelow({required Element element, required BuildContext context}) {
  var isBelow = false;
  element.visitAncestorElements((ancestor) {
    isBelow = identical(ancestor, context);
    return !isBelow;
  });
  return isBelow;
}
