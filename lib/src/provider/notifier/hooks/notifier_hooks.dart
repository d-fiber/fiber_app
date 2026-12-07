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

import 'package:fiber_app/src/provider/navigation/provider_route_observer.dart';
import 'package:fiber_app/src/provider/navigation/route_subscribers.dart';
import 'package:fiber_app/src/provider/notifier/hooks/notifier_hook.dart';
import 'package:fiber_app/src/provider/notifier/provider_notifier.dart';
import 'package:fiber_app/src/provider/notifier/ticker/provider_ticker_mixin.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// Runs the lifecycle methods of a created [ProviderNotifier] until
/// [detach]: `initState`, `ready`, `lifeCycle`, `hidden` and `visible`.
@internal
final class NotifierHooks with WidgetsBindingObserver {
  /// The scope that created the notifier.
  final BuildContext _context;
  final ProviderNotifier<Object?> _notifier;

  /// The route of the screen, `null` when the scope is above any navigator.
  final ModalRoute<Object?>? _route;

  /// The observer of the navigator of [_route], `null` when that navigator
  /// has no `ProviderRouteObserver`.
  final ProviderRouteObserver? _routeObserver;

  /// Whether the screen was the top one at the last change.
  bool _isVisible;

  /// Whether [detach] was not called yet.
  bool _isAttached = true;

  // A WidgetsBindingObserver rather than an AppLifecycleListener, which
  // asserts on transitions the notifier must receive as they are.
  NotifierHooks._({
    required this._context,
    required this._notifier,
    required ModalRoute<Object?>? route,
    required this._routeObserver,
  }) : _route = route,
       _isVisible = route?.isCurrent ?? true;

  /// Calls `initState` on [notifier] if it is a [ProviderNotifier], then runs
  /// its other hooks until [detach]. Returns `null` for any other
  /// [ChangeNotifier].
  static NotifierHooks? attach({
    required ChangeNotifier notifier,
    required BuildContext context,
  }) {
    if (notifier is! ProviderNotifier<Object?>) return null;
    followTickerMode(notifier: notifier, context: context);
    runNotifierHook(
      notifier: notifier,
      context: context,
      hook: const InitStateHook(),
    );
    final route = ModalRoute.of(context);
    final hooks = NotifierHooks._(
      context: context,
      notifier: notifier,
      route: route,
      routeObserver: _observerOf(route),
    );
    WidgetsBinding.instance.addObserver(hooks);
    if (hooks._routeObserver case final observer?) {
      routeSubscribersOf(observer).add(hooks.topRouteChanged);
    }
    SchedulerBinding.instance
      ..addPostFrameCallback(
        hooks._firstFrameDone,
        debugLabel: 'provider ready',
      )
      ..ensureVisualUpdate();
    return hooks;
  }

  static ProviderRouteObserver? _observerOf(ModalRoute<Object?>? route) {
    final observers = route?.navigator?.widget.observers;
    return observers?.whereType<ProviderRouteObserver>().firstOrNull;
  }

  /// Stops every hook. Called before the notifier is disposed.
  void detach() {
    _isAttached = false;
    WidgetsBinding.instance.removeObserver(this);
    if (_routeObserver case final observer?) {
      routeSubscribersOf(observer).remove(topRouteChanged);
    }
  }

  /// Follows the [TickerMode] above the new place of the scope, after it
  /// moved in the tree with a `GlobalKey`.
  void moved() => followTickerMode(notifier: _notifier, context: _context);

  /// Whether the notifier still receives its hooks: attached, not
  /// disposed, and its scope still mounted.
  bool get _isActive => _isAttached && !_notifier.disposed && _context.mounted;

  void _firstFrameDone(Duration _) {
    if (_isActive) {
      runNotifierHook(
        notifier: _notifier,
        context: _context,
        hook: const ReadyHook(),
      );
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_isActive) {
      runNotifierHook(
        notifier: _notifier,
        context: _context,
        hook: LifeCycleHook(state),
      );
    }
  }

  /// Applies a change of the top route of the navigator.
  ///
  /// Called twice per change, first with [isHidingPass] true, so that the
  /// screen that leaves is told before the one that comes back.
  void topRouteChanged(bool isHidingPass) {
    final route = _route;
    if (route == null || !_isActive) return;
    final isVisible = route.isCurrent;
    if (isVisible == _isVisible || isVisible == isHidingPass) return;
    _isVisible = isVisible;
    if (isVisible) {
      runNotifierHook(
        notifier: _notifier,
        context: _context,
        hook: const VisibleHook(),
      );
    } else {
      runNotifierHook(
        notifier: _notifier,
        context: _context,
        hook: const HiddenHook(),
      );
    }
  }
}
