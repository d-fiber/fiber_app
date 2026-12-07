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

import 'package:flutter/widgets.dart';

/// Creates a new [NavigatorObserver], for one [Navigator].
typedef NavigatorObserverFactory = NavigatorObserver Function();

/// The observers every `AppRouter` gives its [Navigator], kept as
/// factories: an observer watches one navigator only, so each router
/// creates its own instances.
///
/// `AppRouter.defaultObservers` is the registry the routers read. A
/// package that follows every screen of the app, such as the logs or the
/// analytics, adds its observer once at startup, before the app shows:
///
/// ```dart
/// final appRouter = router();
/// AppRouter.defaultObservers.add(LoganNavigatorObserver.new);
/// runApp(MaterialApp.router(routerConfig: appRouter));
/// ```
///
/// A router reads the registry each time it builds its navigator, so the
/// router may be created before or after the factory is added. It keeps
/// the observer of a factory across its rebuilds, and drops it at the
/// next rebuild once the factory is removed. A `MaterialApp` without an
/// `AppRouter` does not read this registry: the app gives its observers to
/// `navigatorObservers` itself.
final class NavigatorObserverRegistry {
  final List<NavigatorObserverFactory> _factories = [];

  /// The factories added, in their order.
  List<NavigatorObserverFactory> get factories => List.unmodifiable(_factories);

  /// Adds [factory], after the factories already added.
  ///
  /// Adding a factory already there does nothing, so that a startup run
  /// twice does not watch each screen twice. A constructor tear-off such
  /// as `LoganNavigatorObserver.new` is the same factory each time.
  void add(NavigatorObserverFactory factory) {
    if (!_factories.contains(factory)) {
      _factories.add(factory);
    }
  }

  /// Removes [factory]. Does nothing when it was not added.
  void remove(NavigatorObserverFactory factory) => _factories.remove(factory);

  /// Removes every factory.
  void clear() => _factories.clear();

  /// A new observer from each factory, in their order, for one navigator.
  List<NavigatorObserver> create() => [
    for (final factory in _factories) factory(),
  ];
}
