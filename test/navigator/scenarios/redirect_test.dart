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
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/sample_app.dart';

/// A redirect that follows [moves], from path to path.
RouteRedirect _following(Map<String, String> moves) =>
    (state) => moves[state.uri.path];

void main() {
  group('redirects', () {
    testWidgets('a redirect sends a navigation elsewhere', (tester) async {
      // Arrange
      final router = await pumpRouter(
        tester: tester,
        router: sampleRouter(redirect: _following({'/a': '/b'})),
      );

      // Act
      router.go(location: '/a');
      await tester.pumpAndSettle();

      // Assert
      expect(router.location.value, Uri.parse('/b'));
    });

    testWidgets('a redirect to the same location lets it through', (
      tester,
    ) async {
      // Arrange
      final router = await pumpRouter(
        tester: tester,
        router: sampleRouter(redirect: _following({'/a': '/a'})),
      );

      // Act
      router.go(location: '/a');
      await tester.pumpAndSettle();

      // Assert
      expect(router.location.value, Uri.parse('/a'));
    });

    testWidgets('a chain of redirects ends on its last location', (
      tester,
    ) async {
      // Arrange
      final router = await pumpRouter(
        tester: tester,
        router: sampleRouter(redirect: _following({'/a': '/b', '/b': '/c'})),
      );

      // Act
      router.go(location: '/a');
      await tester.pumpAndSettle();

      // Assert
      expect(router.location.value, Uri.parse('/c'));
    });

    testWidgets('a redirect sees the view of the location', (tester) async {
      // Arrange
      final seen = <Type?>[];
      final router = await pumpRouter(
        tester: tester,
        router: sampleRouter(
          redirect: (state) {
            seen.add(state.view);
            return null;
          },
        ),
      );

      // Act
      router.go(location: '/item/3');
      await tester.pumpAndSettle();

      // Assert
      expect(seen.last, ItemScreen);
    });

    testWidgets('a redirect to an unknown location shows the not found '
        'screen', (tester) async {
      // Arrange
      final router = await pumpRouter(
        tester: tester,
        router: sampleRouter(redirect: _following({'/a': '/gone'})),
      );

      // Act
      router.go(location: '/a');
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('No screen at /gone'), findsOneWidget);
    });

    testWidgets('a deep link goes through the redirect', (tester) async {
      // Arrange
      final router = await pumpRouter(
        tester: tester,
        router: sampleRouter(redirect: _following({'/item/1': '/b'})),
      );

      // Act
      await openDeepLink(tester: tester, location: '/item/1');

      // Assert
      expect(router.location.value, Uri.parse('/b'));
    });

    testWidgets('a redirected push completes with null', (tester) async {
      // Arrange
      final router = await pumpRouter(
        tester: tester,
        router: sampleRouter(redirect: _following({'/a': '/b'})),
      );

      // Act
      final result = router.push<int>(location: '/a');
      await tester.pumpAndSettle();

      // Assert
      expect(await result, isNull);
      expect(router.stack.value, hasLength(1));
    });
  });

  group('loops', () {
    for (final moves in const [
      {'/a': '/b', '/b': '/a'},
      {'/a': '/b', '/b': '/c', '/c': '/a'},
      {'/a': '/b', '/b': '/c', '/c': '/b'},
      {
        '/a': '/b',
        '/b': '/c',
        '/c': '/d',
        '/d': '/e',
        '/e': '/f',
        '/f': '/g',
        '/g': '/h',
        '/h': '/i',
        '/i': '/j',
        '/j': '/k',
        '/k': '/l',
      },
    ]) {
      testWidgets('${moves.keys.join(' ')} throws a RedirectLoopError and '
          'completes the push', (tester) async {
        // Arrange
        final router = await pumpRouter(
          tester: tester,
          router: sampleRouter(redirect: _following(moves)),
        );

        // Act
        final result = router.push<int>(location: '/a');
        await tester.pump();

        // Assert
        expect(tester.takeException(), isA<RedirectLoopError>());
        expect(await result, isNull);
        expect(router.location.value, Uri.parse('/home'));
      });
    }

    testWidgets('a redirect that loops on the query alone throws', (
      tester,
    ) async {
      // Arrange
      var count = 0;
      final router = await pumpRouter(
        tester: tester,
        router: sampleRouter(
          redirect: (state) =>
              state.uri.path == '/a' ? '/a?n=${count++}' : null,
        ),
      );

      // Act
      router.go(location: '/a');
      await tester.pump();

      // Assert
      expect(tester.takeException(), isA<RedirectLoopError>());
    });

    testWidgets('a redirect that loops at start reports a RedirectLoopError', (
      tester,
    ) async {
      // Arrange
      final router = sampleRouter(
        initialLocation: '/a',
        redirect: _following({'/a': '/b', '/b': '/a'}),
      );

      // Act
      await tester.pumpWidget(
        WidgetsApp.router(routerConfig: router, color: const Color(0xFF000000)),
      );

      // Assert
      expect(tester.takeException(), isA<RedirectLoopError>());
    });
  });

  group('refresh', () {
    testWidgets('a change runs the redirect again on the current '
        'screen', (tester) async {
      // Arrange
      final isSignedIn = ObservableBoolean(true);
      addTearDown(isSignedIn.close);
      final router = await pumpRouter(
        tester: tester,
        router: sampleRouter(
          refresh: isSignedIn,
          redirect: (state) =>
              !isSignedIn.value && state.uri.path != '/a' ? '/a' : null,
        ),
      );
      router.go(location: '/item/2');
      await tester.pumpAndSettle();

      // Act
      isSignedIn.value = false;
      await tester.pumpAndSettle();

      // Assert
      expect(router.location.value, Uri.parse('/a'));
      expect(router.stack.value, hasLength(1));
    });

    testWidgets('a change that redirects nowhere keeps the stack', (
      tester,
    ) async {
      // Arrange
      final ticks = ObservableInt(value: 0);
      addTearDown(ticks.close);
      final router = await pumpRouter(
        tester: tester,
        router: sampleRouter(refresh: ticks, redirect: (_) => null),
      );
      unawaited(router.push<void>(location: '/item/2'));
      await tester.pumpAndSettle();

      // Act
      ticks.increment();
      await tester.pumpAndSettle();

      // Assert
      expect(router.stack.value, hasLength(2));
    });

    testWidgets('a change after the router is disposed does nothing', (
      tester,
    ) async {
      // Arrange
      final ticks = ObservableInt(value: 0);
      addTearDown(ticks.close);
      final router = AppRouter(
        routes: sampleRoutes(),
        initialLocation: '/home',
        refresh: ticks,
        redirect: (_) => '/a',
      );
      await pumpRouter(tester: tester, router: router);
      await tester.pumpWidget(const SizedBox());
      router.dispose();

      // Act
      ticks.increment();
      await tester.pump();

      // Assert
      expect(tester.takeException(), isNull);
    });
  });
}
