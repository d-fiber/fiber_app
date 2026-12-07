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

import 'package:fiber_app/src/provider/notifier/hooks/notifier_hooks.dart';
import 'package:fiber_app/src/provider/propagation/scope/notifier_source.dart';
import 'package:fiber_app/src/provider/propagation/scope/notifier_source_holder.dart';
import 'package:fiber_app/src/provider/scope/create.dart';
import 'package:fiber_app/src/provider/scope/provider_setup_error.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The number of `create` functions running, in debug mode.
int _debugCreateDepth = 0;

/// Whether a `create` of a `Provider` or a `ProviderStateNotifier` is
/// running, or the first hooks of the notifier it created, where
/// `context.read` is allowed during a build. Always false in release mode.
@internal
bool get debugIsCreatingNotifier => _debugCreateDepth > 0;

/// The element of a `NotifierScope`: owns the notifier it exposes.
///
/// A created notifier is created once, gets its lifecycle hooks, and is
/// disposed with the element. A given value gets no hooks and is never
/// disposed here: its owner does it.
@internal
final class NotifierScopeElement<P extends ChangeNotifier>
    extends InheritedElement {
  /// The notifier created by `create`, `null` before the first read or with
  /// `NotifierScope.value`.
  P? _created;

  /// The hooks of [_created], `null` when it is not a `ProviderNotifier`.
  NotifierHooks? _hooks;

  /// The notifier handed out to dependents, `null` until one reads it.
  P? _exposed;

  /// Whether `create` is running, to report a `create` that reads its own
  /// type.
  bool _isCreating = false;

  /// The element of [widget], a `NotifierScope`.
  NotifierScopeElement(super.widget);

  NotifierSourceHolder<P> get _scope => widget as NotifierSourceHolder<P>;

  /// The exposed notifier, created now if it was not yet.
  P get notifier => _exposed = _current();

  P _current() => switch (_scope.source) {
    GivenNotifier<P>(:final value) => value,
    CreatedNotifier<P>(:final create) => _created ?? _create(create),
  };

  /// Creates the notifier with [create] and attaches its hooks.
  ///
  /// Throws a [ProviderSelfReadError] when [create] reads its own type.
  P _create(Create<P> create) {
    if (_isCreating) {
      throw ProviderSelfReadError(P);
    }
    _isCreating = true;
    assert(() {
      _debugCreateDepth++;
      return true;
    }());
    try {
      final P created;
      try {
        created = create(this);
      } finally {
        _isCreating = false;
      }
      _created = created;
      _hooks = NotifierHooks.attach(notifier: created, context: this);
      return created;
    } finally {
      assert(() {
        _debugCreateDepth--;
        return true;
      }());
    }
  }

  void _detachHooks() {
    _hooks?.detach();
    _hooks = null;
  }

  @override
  Widget build() {
    if (_scope.source case CreatedNotifier<P>(isLazy: false)) {
      _current();
    }
    return super.build();
  }

  @override
  void activate() {
    super.activate();
    // Moved with a GlobalKey: maybe under another TickerMode.
    _hooks?.moved();
  }

  @override
  void updated(InheritedWidget oldWidget) {
    super.updated(oldWidget);
    // A created notifier replaced by a given value is disposed after the
    // dependents moved on.
    final stale = _scope.source is GivenNotifier<P> ? _created : null;
    if (stale != null) {
      _created = null;
      _detachHooks();
    }
    final previous = _exposed;
    if (previous != null) {
      final current = _current();
      if (!identical(previous, current)) {
        _exposed = current;
        notifyClients(oldWidget);
      }
    }
    _disposeReportingErrors(stale);
  }

  @override
  void unmount() {
    final created = _created;
    _created = null;
    _exposed = null;
    _detachHooks();
    super.unmount();
    _disposeReportingErrors(created);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
      DiagnosticsProperty<P>('notifier', switch (_scope.source) {
        GivenNotifier<P>(:final value) => value,
        CreatedNotifier<P>() => _created,
      }, ifNull: 'not created yet'),
    );
  }
}

/// Disposes [notifier], reporting what its `dispose` throws: thrown during
/// the unmount, it would stop the other scopes of the tree from disposing
/// their notifiers.
void _disposeReportingErrors(ChangeNotifier? notifier) {
  if (notifier == null) return;
  try {
    notifier.dispose();
  } on Object catch (error, stack) {
    FlutterError.reportError(
      FlutterErrorDetails(
        exception: error,
        stack: stack,
        library: 'provider',
        context: ErrorDescription(
          'while disposing ${objectRuntimeType(notifier, 'ChangeNotifier')}',
        ),
      ),
    );
  }
}
