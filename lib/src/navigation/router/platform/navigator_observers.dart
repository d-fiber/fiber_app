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

import 'package:fiber_app/src/navigation/router/platform/navigator_observer_factory.dart';
import 'package:fiber_app/src/navigation/router/platform/navigator_observer_registry.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The observers of the navigator of one router: one per factory of the
/// defaults as they are when the navigator builds, then the own observers
/// of the router.
@internal
final class NavigatorObservers {
  final NavigatorObserverRegistry _defaults;
  final List<NavigatorObserver> _own;
  final Map<NavigatorObserverFactory, NavigatorObserver> _created = {};
  List<NavigatorObserver> _current = const [];

  /// The observers made from the factories of `defaults`, followed by
  /// `own`.
  NavigatorObservers({required this._defaults, required this._own});

  /// The observers to give the navigator now.
  ///
  /// An observer made for a factory is kept for as long as the factory
  /// stays, so that a rebuild never makes a second one, and the list stays
  /// the same object while nothing changed, so that the navigator keeps its
  /// observers attached.
  List<NavigatorObserver> current() {
    final factories = _defaults.factories;
    _created.removeWhere((factory, _) => !factories.contains(factory));
    final observers = [for (final factory in factories) _created[factory] ??= factory(), ..._own];
    if (!listEquals(observers, _current)) {
      _current = observers;
    }
    return _current;
  }
}
