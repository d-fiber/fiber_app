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

/// A screen showing its location, with a button that closes it with
/// [result].
final class _Screen extends StatelessWidget {
  final String label;
  final int? result;

  const _Screen({required this.label, this.result});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Column(
      children: [
        Text(label),
        TextButton(
          onPressed: () => AppRouter.of(context).pop(result),
          child: const Text('close'),
        ),
      ],
    ),
  );
}

AppRouter _router() => AppRouter(
  initialLocation: '/home',
  routes: [
    ViewRoute(
      path: '/home',
      view: _Screen,
      build: (_) => const _Screen(label: 'home'),
    ),
    ViewRoute(
      path: '/product/:id',
      view: _Screen,
      build: (state) => switch (parseRouteInt(state.path('id'))) {
        final id? => _Screen(
          label: 'product $id ${state.query('tab')}',
          result: id,
        ),
        null => null,
      },
    ),
  ],
);

Future<AppRouter> _pumpApp(WidgetTester tester) async {
  final router = _router();
  addTearDown(router.dispose);
  await tester.pumpWidget(MaterialApp.router(routerConfig: router));
  await tester.pumpAndSettle();
  return router;
}

void main() {
  testWidgets('starts on the initial location', (tester) async {
    // Arrange
    final router = _router();
    addTearDown(router.dispose);

    // Act
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('push opens a screen with its parameters', (tester) async {
    // Arrange
    final router = await _pumpApp(tester);

    // Act
    unawaited(router.push<int>(location: '/product/42?tab=2'));
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('product 42 2'), findsOneWidget);
    expect(router.canPop.value, isTrue);
  });

  testWidgets('pop gives the result back to push', (tester) async {
    // Arrange
    final router = await _pumpApp(tester);
    final result = router.push<int>(location: '/product/42?tab=2');
    await tester.pumpAndSettle();

    // Act
    await tester.tap(find.text('close'));
    await tester.pumpAndSettle();

    // Assert
    expect(await result, 42);
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('the system back button closes the top screen with no '
      'result', (tester) async {
    // Arrange
    final router = await _pumpApp(tester);
    final result = router.push<int>(location: '/product/7');
    await tester.pumpAndSettle();

    // Act
    final handled = await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    // Assert
    expect(handled, isTrue);
    expect(await result, isNull);
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('go replaces the whole stack', (tester) async {
    // Arrange
    final router = await _pumpApp(tester);

    // Act
    router.go(location: '/product/3');
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('product 3 null'), findsOneWidget);
    expect(router.canPop.value, isFalse);
  });

  testWidgets('a location the platform opens is shown (deep link)', (
    tester,
  ) async {
    // Arrange
    await _pumpApp(tester);

    // Act
    await tester.binding.handlePushRoute('/product/9');
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('product 9 null'), findsOneWidget);
  });

  testWidgets('an unreadable path parameter shows the not found screen', (
    tester,
  ) async {
    // Arrange
    final router = await _pumpApp(tester);

    // Act
    router.go(location: '/product/abc');
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('No screen at /product/abc'), findsOneWidget);
  });

  testWidgets('an unknown location shows the not found screen', (tester) async {
    // Arrange
    final router = await _pumpApp(tester);

    // Act
    router.go(location: '/nowhere');
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('No screen at /nowhere'), findsOneWidget);
  });

  testWidgets('of throws a MissingAppRouterError without a router above', (
    tester,
  ) async {
    // Arrange
    late BuildContext context;
    await tester.pumpWidget(
      Builder(
        builder: (inner) {
          context = inner;
          return const SizedBox();
        },
      ),
    );

    // Act
    AppRouter routerOf() => AppRouter.of(context);

    // Assert
    expect(routerOf, throwsA(isA<MissingAppRouterError>()));
  });

  testWidgets('a router is followed through its observables only', (
    tester,
  ) async {
    // Arrange
    final router = await _pumpApp(tester);
    final stacks = <int>[];
    final subscription = router.stack.stream.listen(
      (screens) => stacks.add(screens.length),
    );
    addTearDown(subscription.cancel);

    // Act
    unawaited(router.push<void>(location: '/product/1'));
    await tester.pumpAndSettle();

    // Assert
    expect(router, isNot(isA<Listenable>()));
    expect(stacks, <int>[1, 2]);
    expect(find.text('product 1 null'), findsOneWidget);
  });
}
