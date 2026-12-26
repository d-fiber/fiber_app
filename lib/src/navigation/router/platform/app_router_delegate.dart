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

import 'package:fiber_app/src/navigation/router/platform/navigator_observer_registry.dart';
import 'package:fiber_app/src/navigation/router/platform/navigator_observers.dart';
import 'package:fiber_app/src/navigation/stack/pages/entry_page.dart';
import 'package:fiber_app/src/navigation/stack/route_stack.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Builds the [Navigator] of the stack, and follows the screens the user
/// closes (back button, swipe, `Navigator.pop`).
@internal
final class AppRouterDelegate extends RouterDelegate<RouteStack>
    with ChangeNotifier, PopNavigatorRouterDelegateMixin<RouteStack> {
  final Widget Function(Widget navigator) _scope;
  final NavigatorObservers _observers;
  RouteStack _stack = RouteStack.empty;
  @override
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  /// The delegate whose navigator reports to an observer of each factory
  /// of [defaults], then to [observers], and is wrapped in `scope`, which
  /// gives the router to the screens.
  AppRouterDelegate({
    required this._scope,
    required NavigatorObserverRegistry defaults,
    required List<NavigatorObserver> observers,
  }) : _observers = NavigatorObservers(defaults: defaults, own: observers);

  @override
  RouteStack get currentConfiguration => _stack;

  /// Whether something can be closed: a screen under the top one, or a
  /// dialog or a sheet above the screens.
  bool get isPoppable => _stack.entries.length > 1 || (_navigator?.canPop() ?? false);

  NavigatorState? get _navigator => navigatorKey.currentState;

  @override
  Future<void> setNewRoutePath(RouteStack configuration) {
    final kept = configuration.entries;
    for (final entry in _stack.entries) {
      if (!kept.contains(entry)) {
        entry.complete(null);
      }
    }
    _stack = configuration;
    notifyListeners();
    return SynchronousFuture(null);
  }

  @override
  Widget build(BuildContext context) {
    final entries = _stack.entries;
    return _scope(
      Navigator(
        key: navigatorKey,
        observers: _observers.current(),
        pages: [
          for (var index = 0; index < entries.length; index++)
            EntryPage(entry: entries[index], isCovered: index < entries.length - 1),
        ],
        onDidRemovePage: _onDidRemovePage,
      ),
    );
  }

  /// Closes what is on top, giving [result] to whoever opened it: a dialog
  /// or a sheet shown above the screens first, else the screen on top
  /// ([_removeTop]).
  void pop(Object? result) {
    final navigator = _navigator;
    if (navigator != null && _hasRouteAboveScreens(navigator)) {
      navigator.pop(result);
      return;
    }
    _removeTop(result);
  }

  /// Closes the dialogs and sheets shown above the screens.
  void closeRoutesAboveScreens() => _navigator?.popUntil((route) => route.settings is EntryPage);

  /// Closes every screen above the first [count] ones, each completed with
  /// `null`. At least the first screen stays.
  void keep(int count) {
    final entries = _stack.entries;
    final kept = count < 1 ? 1 : count;
    if (entries.length <= kept) return;
    for (final entry in entries.skip(kept)) {
      entry.complete(null);
    }
    _stack = RouteStack(entries.take(kept).toList());
    notifyListeners();
  }

  /// Closes the screen on top, giving [result] to whoever opened it. Does
  /// nothing on the first screen, which the navigator cannot lose.
  ///
  /// A screen opened in the same frame, not shown yet, is the one closed.
  void _removeTop(Object? result) {
    final entries = _stack.entries;
    if (entries.length < 2) return;
    final top = entries.last..complete(result);
    _stack = _stack.without(top);
    notifyListeners();
  }

  void _onDidRemovePage(Page<Object?> page) {
    if (page is! EntryPage) return;
    final entry = page.entry..complete(null);
    if (_stack.entries.contains(entry)) {
      _stack = _stack.without(entry);
      notifyListeners();
    }
  }

  /// Whether a route that is not a screen of the stack, such as a dialog,
  /// is on top of [navigator].
  static bool _hasRouteAboveScreens(NavigatorState navigator) {
    Route<Object?>? top;
    navigator.popUntil((route) {
      top = route;
      return true;
    });
    return top != null && top?.settings is! EntryPage;
  }
}
