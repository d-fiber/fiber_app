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
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// A screen showing [label], with a button that closes it with [result].
final class _Screen extends StatelessWidget {
  final String label;
  final int? result;

  const _Screen({required this.label, this.result});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Column(
      children: [
        Text(label),
        TextButton(onPressed: () => AppRouter.of(context).pop(result), child: const Text('close')),
      ],
    ),
  );
}

/// A router on `/home` that also knows `/first` and `/second`, which close
/// with 1 and 2.
Future<AppRouter> _pumpApp(WidgetTester tester) async {
  final router = AppRouter(
    initialLocation: '/home',
    routes: [
      ViewRoute(
        path: '/home',
        view: _Screen,
        build: (_) => const _Screen(label: 'home'),
      ),
      ViewRoute(
        path: '/first',
        view: _Screen,
        build: (_) => const _Screen(label: 'first', result: 1),
      ),
      ViewRoute(
        path: '/second',
        view: _Screen,
        build: (_) => const _Screen(label: 'second', result: 2),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(MaterialApp.router(routerConfig: router));
  await tester.pumpAndSettle();
  return router;
}

void main() {
  testWidgets('push opens the screen on top and completes with its result', (tester) async {
    // Arrange
    final router = await _pumpApp(tester);

    // Act
    final result = RouteMode.push.open<int>(router: router, location: '/first');
    await tester.pumpAndSettle();
    final depth = router.depth.value;
    await tester.tap(find.text('close'));
    await tester.pumpAndSettle();

    // Assert
    expect(depth, 2);
    expect(await result, 1);
  });

  testWidgets('replace opens the screen in place of the current one', (tester) async {
    // Arrange
    final router = await _pumpApp(tester);
    unawaited(RouteMode.push.open<int>(router: router, location: '/first'));
    await tester.pumpAndSettle();

    // Act
    final result = RouteMode.replace.open<int>(router: router, location: '/second');
    await tester.pumpAndSettle();
    final depth = router.depth.value;
    await tester.tap(find.text('close'));
    await tester.pumpAndSettle();

    // Assert
    expect(depth, 2);
    expect(await result, 2);
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('reset opens the screen alone and completes with no result', (tester) async {
    // Arrange
    final router = await _pumpApp(tester);
    unawaited(RouteMode.push.open<int>(router: router, location: '/first'));
    await tester.pumpAndSettle();

    // Act
    final result = await RouteMode.reset.open<int>(router: router, location: '/second');
    await tester.pumpAndSettle();

    // Assert
    expect(result, isNull);
    expect(router.depth.value, 1);
    expect(find.text('second'), findsOneWidget);
  });

  testWidgets('RouteNavigation opens with its mode', (tester) async {
    // Arrange
    final router = await _pumpApp(tester);
    final navigation = RouteNavigation(router: router).withMode(RouteMode.reset);

    // Act
    await navigation.open<void>('/first');
    await tester.pumpAndSettle();

    // Assert
    expect(router.depth.value, 1);
    expect(find.text('first'), findsOneWidget);
  });
}
