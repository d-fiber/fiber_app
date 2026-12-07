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

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Every observer created, the first created first.
final List<_RecordingObserver> _created = [];

/// An observer that keeps the name of each screen pushed.
final class _RecordingObserver extends NavigatorObserver {
  final List<String> pushed = [];

  _RecordingObserver() {
    _created.add(this);
  }

  @override
  void didPush(Route<Object?> route, Route<Object?>? previousRoute) =>
      pushed.add(route.settings.name ?? '');
}

/// An observer of the app, given to one router only.
final class _OwnObserver extends NavigatorObserver {}

AppRouter _router([List<NavigatorObserver> observers = const []]) => AppRouter(
  initialLocation: '/home',
  observers: observers,
  routes: [
    ViewRoute(path: '/home', view: Text, build: (_) => const Text('home')),
  ],
);

void main() {
  setUp(_created.clear);
  tearDown(AppRouter.defaultObservers.clear);

  testWidgets('a default observer watches the navigator of a router', (
    tester,
  ) async {
    // Arrange
    AppRouter.defaultObservers.add(_RecordingObserver.new);
    final router = _router();
    addTearDown(router.dispose);

    // Act
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    // Assert
    expect(_created.single.pushed, ['/home']);
  });

  testWidgets('each router creates its own observer from a factory', (
    tester,
  ) async {
    // Arrange
    AppRouter.defaultObservers.add(_RecordingObserver.new);
    final first = _router();
    final second = _router();
    addTearDown(first.dispose);
    addTearDown(second.dispose);

    // Act
    await tester.pumpWidget(
      Row(
        textDirection: TextDirection.ltr,
        children: [
          Expanded(child: MaterialApp.router(routerConfig: first)),
          Expanded(child: MaterialApp.router(routerConfig: second)),
        ],
      ),
    );

    // Assert
    expect(_created, hasLength(2));
    expect(_created.first, isNot(same(_created.last)));
  });

  test('a factory added twice creates one observer', () {
    // Arrange
    AppRouter.defaultObservers
      ..add(_RecordingObserver.new)
      ..add(_RecordingObserver.new);

    // Act
    final observers = AppRouter.defaultObservers.create();

    // Assert
    expect(observers, hasLength(1));
    expect(AppRouter.defaultObservers.factories, hasLength(1));
  });

  test('a removed factory creates nothing', () {
    // Arrange
    AppRouter.defaultObservers.add(_RecordingObserver.new);

    // Act
    AppRouter.defaultObservers.remove(_RecordingObserver.new);

    // Assert
    expect(AppRouter.defaultObservers.create(), isEmpty);
  });

  testWidgets('the observers of a router follow the default ones', (
    tester,
  ) async {
    // Arrange
    AppRouter.defaultObservers.add(_RecordingObserver.new);
    final own = _OwnObserver();
    final router = _router([own]);
    addTearDown(router.dispose);

    // Act
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));

    // Assert
    final navigator = tester.widget<Navigator>(find.byType(Navigator));
    expect(navigator.observers.first, same(_created.single));
    expect(navigator.observers[1], same(own));
  });
}
