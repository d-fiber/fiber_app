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
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// A screen that shows whether its animations run.
final class _Screen extends StatelessWidget {
  final String label;

  const _Screen(this.label);

  @override
  Widget build(BuildContext context) =>
      Text('$label ${TickerMode.valuesOf(context).enabled}');
}

/// The route of the screen on top.
ModalRoute<Object?>? _topRoute({
  required WidgetTester tester,
  required String label,
}) => ModalRoute.of(tester.element(find.textContaining(label)));

Future<AppRouter> _pumpApp({
  required WidgetTester tester,
  NavigatorTransition transition = NavigatorTransition.system,
  NavigatorTransition? viewTransition,
}) async {
  final router = AppRouter(
    initialLocation: '/a',
    transition: transition,
    routes: [
      ViewRoute(path: '/a', view: _Screen, build: (_) => const _Screen('a')),
      ViewRoute(
        path: '/b',
        view: _Screen,
        gesturePop: false,
        transition: viewTransition,
        build: (_) => const _Screen('b'),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(MaterialApp.router(routerConfig: router));
  await tester.pumpAndSettle();
  return router;
}

void main() {
  testWidgets(
    'system on iOS is the Cupertino slide, 350 ms in and 500 ms out, '
    'without the back swipe when gesturePop is false',
    variant: TargetPlatformVariant.only(TargetPlatform.iOS),
    (tester) async {
      // Arrange
      final router = await _pumpApp(tester: tester);

      // Act
      unawaited(router.push<void>(location: '/b'));
      await tester.pumpAndSettle();

      // Assert
      final route = _topRoute(tester: tester, label: 'b');
      expect(route?.transitionDuration, const Duration(milliseconds: 350));
      expect(
        route?.reverseTransitionDuration,
        const Duration(milliseconds: 500),
      );
      expect(route, isA<CupertinoRouteTransitionMixin<Object?>>());
      expect(
        (route as CupertinoRouteTransitionMixin<Object?>?)?.popGestureEnabled,
        isFalse,
      );
    },
  );

  testWidgets(
    'system on Android is a fade of 250 ms',
    variant: TargetPlatformVariant.only(TargetPlatform.android),
    (tester) async {
      // Arrange
      final router = await _pumpApp(tester: tester);

      // Act
      unawaited(router.push<void>(location: '/b'));
      await tester.pumpAndSettle();

      // Assert
      final route = _topRoute(tester: tester, label: 'b');
      expect(route?.transitionDuration, const Duration(milliseconds: 250));
      expect(route, isNot(isA<CupertinoRouteTransitionMixin<Object?>>()));
    },
  );

  testWidgets('the transition of the view wins over the one of the router', (
    tester,
  ) async {
    // Arrange
    final router = await _pumpApp(
      tester: tester,
      transition: NavigatorTransition.fade,
      viewTransition: NavigatorTransition.none,
    );

    // Act
    unawaited(router.push<void>(location: '/b'));
    await tester.pumpAndSettle();

    // Assert
    expect(
      _topRoute(tester: tester, label: 'b')?.transitionDuration,
      Duration.zero,
    );
  });

  testWidgets('the transition of the call wins over the one of the view', (
    tester,
  ) async {
    // Arrange
    final router = await _pumpApp(
      tester: tester,
      viewTransition: NavigatorTransition.none,
    );

    // Act
    unawaited(
      router.push<void>(location: '/b', transition: NavigatorTransition.fade),
    );
    await tester.pumpAndSettle();

    // Assert
    expect(
      _topRoute(tester: tester, label: 'b')?.transitionDuration,
      const Duration(milliseconds: 250),
    );
  });

  testWidgets('a custom transition uses its own durations', (tester) async {
    // Arrange
    final router = await _pumpApp(
      tester: tester,
      viewTransition: const NavigatorTransition.custom(
        builder: _scale,
        duration: Duration(milliseconds: 400),
        reverseDuration: Duration(milliseconds: 100),
      ),
    );

    // Act
    unawaited(router.push<void>(location: '/b'));
    await tester.pumpAndSettle();

    // Assert
    final route = _topRoute(tester: tester, label: 'b');
    expect(route?.transitionDuration, const Duration(milliseconds: 400));
    expect(route?.reverseTransitionDuration, const Duration(milliseconds: 100));
  });

  testWidgets('a covered screen sleeps', (tester) async {
    // Arrange
    final router = await _pumpApp(tester: tester);

    // Act
    unawaited(router.push<void>(location: '/b'));
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('a false', skipOffstage: false), findsOneWidget);
    expect(find.text('b true'), findsOneWidget);
  });

  testWidgets('a covered screen wakes up once on top again', (tester) async {
    // Arrange
    final router = await _pumpApp(tester: tester);
    unawaited(router.push<void>(location: '/b'));
    await tester.pumpAndSettle();

    // Act
    router.pop();
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('a true'), findsOneWidget);
  });
}

Widget _scale(
  BuildContext context,
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
) => ScaleTransition(scale: animation, child: child);
