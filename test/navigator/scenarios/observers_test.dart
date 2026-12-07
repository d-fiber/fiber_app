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

import 'dart:async';

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/sample_app.dart';

/// An observer that writes down each push and pop by the name of the page.
final class _Journal extends NavigatorObserver {
  final List<String> events = [];

  @override
  void didPush(Route<Object?> route, Route<Object?>? previousRoute) =>
      events.add('push ${route.settings.name}');

  @override
  void didPop(Route<Object?> route, Route<Object?>? previousRoute) =>
      events.add('pop ${route.settings.name}');

  @override
  void didRemove(Route<Object?> route, Route<Object?>? previousRoute) =>
      events.add('remove ${route.settings.name}');
}

/// An observer that keeps the arguments of each route pushed.
final class _Arguments extends NavigatorObserver {
  final List<Object?> pushed = [];

  @override
  void didPush(Route<Object?> route, Route<Object?>? previousRoute) =>
      pushed.add(route.settings.arguments);
}

void main() {
  tearDown(AppRouter.defaultObservers.clear);

  testWidgets('an observer reads the route state of each screen from its '
      'settings', (tester) async {
    // Arrange
    final arguments = _Arguments();
    final router = await pumpRouter(
      tester: tester,
      router: sampleRouter(observers: [arguments]),
    );

    // Act
    unawaited(router.push<void>(location: '/item/42?tab=2'));
    await tester.pumpAndSettle();

    // Assert
    final state = arguments.pushed.last! as RouteState;
    expect(state.pattern?.path, '/item/:id');
    expect(state.path('id'), '42');
    expect(state.query('tab'), '2');
    expect(state.uri.toString(), '/item/42?tab=2');
  });

  testWidgets('an observer sees each screen opened and closed, whichever '
      'way it closes', (tester) async {
    // Arrange
    final journal = _Journal();
    final router = await pumpRouter(
      tester: tester,
      router: sampleRouter(observers: [journal]),
    );

    // Act
    unawaited(router.push<void>(location: '/a'));
    await tester.pumpAndSettle();
    router.pop();
    await tester.pumpAndSettle();
    unawaited(router.push<void>(location: '/b'));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    // Assert
    expect(journal.events, [
      'push /home',
      'push /a',
      'pop /a',
      'push /b',
      'pop /b',
    ]);
  });

  testWidgets('a router created before a factory is added gets its '
      'observer', (tester) async {
    // Arrange
    final created = <_Journal>[];
    NavigatorObserver factory() {
      final journal = _Journal();
      created.add(journal);
      return journal;
    }

    final router = sampleRouter();

    // Act
    AppRouter.defaultObservers.add(factory);
    await pumpRouter(tester: tester, router: router);

    // Assert
    expect(created.single.events, ['push /home']);
  });

  testWidgets('a router created after a factory is added gets its '
      'observer', (tester) async {
    // Arrange
    final created = <_Journal>[];
    NavigatorObserver factory() {
      final journal = _Journal();
      created.add(journal);
      return journal;
    }

    AppRouter.defaultObservers.add(factory);

    // Act
    final router = await pumpRouter(tester: tester, router: sampleRouter());
    unawaited(router.push<void>(location: '/a'));
    await tester.pumpAndSettle();

    // Assert
    expect(created.single.events, ['push /home', 'push /a']);
  });

  testWidgets('a navigator that rebuilds keeps one observer per factory', (
    tester,
  ) async {
    // Arrange
    final created = <_Journal>[];
    NavigatorObserver factory() {
      final journal = _Journal();
      created.add(journal);
      return journal;
    }

    AppRouter.defaultObservers.add(factory);
    final router = await pumpRouter(tester: tester, router: sampleRouter());

    // Act
    unawaited(router.push<void>(location: '/a'));
    await tester.pumpAndSettle();
    router.pop();
    await tester.pumpAndSettle();
    unawaited(router.push<void>(location: '/b'));
    await tester.pumpAndSettle();

    // Assert
    expect(created, hasLength(1));
    expect(created.single.events, [
      'push /home',
      'push /a',
      'pop /a',
      'push /b',
    ]);
  });

  testWidgets('a factory added while the app runs reaches the navigator at '
      'its next build', (tester) async {
    // Arrange
    final created = <_Journal>[];
    NavigatorObserver factory() {
      final journal = _Journal();
      created.add(journal);
      return journal;
    }

    final router = await pumpRouter(tester: tester, router: sampleRouter());

    // Act
    AppRouter.defaultObservers.add(factory);
    unawaited(router.push<void>(location: '/a'));
    await tester.pumpAndSettle();

    // Assert
    expect(created.single.events, ['push /a']);
  });

  testWidgets('removing a factory drops its observer at the next build of '
      'the navigator', (tester) async {
    // Arrange
    final created = <_Journal>[];
    NavigatorObserver factory() {
      final journal = _Journal();
      created.add(journal);
      return journal;
    }

    AppRouter.defaultObservers.add(factory);
    final router = await pumpRouter(tester: tester, router: sampleRouter());

    // Act
    AppRouter.defaultObservers.remove(factory);
    unawaited(router.push<void>(location: '/a'));
    await tester.pumpAndSettle();
    unawaited(router.push<void>(location: '/b'));
    await tester.pumpAndSettle();

    // Assert
    expect(created.single.events, ['push /home']);
    expect(created.single.navigator, isNull);
  });

  testWidgets('two routers at once each watch their own navigator', (
    tester,
  ) async {
    // Arrange
    final created = <_Journal>[];
    NavigatorObserver factory() {
      final journal = _Journal();
      created.add(journal);
      return journal;
    }

    AppRouter.defaultObservers.add(factory);
    final left = sampleRouter();
    final right = sampleRouter(initialLocation: '/a');

    // Act
    await tester.pumpWidget(
      Row(
        textDirection: TextDirection.ltr,
        children: [
          Expanded(child: MaterialApp.router(routerConfig: left)),
          Expanded(child: MaterialApp.router(routerConfig: right)),
        ],
      ),
    );
    await tester.pumpAndSettle();

    // Assert
    expect(created, hasLength(2));
    expect(created.first.events, ['push /home']);
    expect(created.last.events, ['push /a']);
  });
}
