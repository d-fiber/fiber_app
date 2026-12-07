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

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/sample_app.dart';

/// A deep link and the text its screen shows.
final class _Link {
  final String location;
  final String shows;

  const _Link({required this.location, required this.shows});
}

void main() {
  group('encoded characters', () {
    for (final link in const [
      _Link(location: '/text/a%20b', shows: 'text <a b> q <null>'),
      _Link(location: '/text/a%2Fb', shows: 'text <a/b> q <null>'),
      _Link(location: '/text/a+b', shows: 'text <a+b> q <null>'),
      _Link(location: '/text/a%2Bb', shows: 'text <a+b> q <null>'),
      _Link(location: '/text/caf%C3%A9', shows: 'text <café> q <null>'),
      _Link(location: '/text/café', shows: 'text <café> q <null>'),
      _Link(location: '/text/%F0%9F%8D%95', shows: 'text <🍕> q <null>'),
      _Link(location: '/text/x?q=a+b', shows: 'text <x> q <a b>'),
      _Link(location: '/text/x?q=a%2Bb', shows: 'text <x> q <a+b>'),
      _Link(location: '/text/x?q=%26%3D%3F', shows: 'text <x> q <&=?>'),
      _Link(location: '/text/%25', shows: 'text <%> q <null>'),
    ]) {
      testWidgets('${link.location} is decoded', (tester) async {
        // Arrange
        await pumpRouter(tester: tester, router: sampleRouter());

        // Act
        await openDeepLink(tester: tester, location: link.location);

        // Assert
        expect(find.text(link.shows), findsOneWidget);
      });
    }

    testWidgets('a broken escape in the path shows the not found screen', (
      tester,
    ) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      router.go(location: '/text/%E0');
      await tester.pumpAndSettle();

      // Assert
      expect(tester.takeException(), isNull);
      expect(find.textContaining('No screen at'), findsOneWidget);
    });

    testWidgets('a broken escape in the query reads as no value', (
      tester,
    ) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      router.go(location: '/text/x?q=%E0&tab=1');
      await tester.pumpAndSettle();

      // Assert
      expect(tester.takeException(), isNull);
      expect(find.text('text <x> q <null>'), findsOneWidget);
    });
  });

  group('values that cannot be read', () {
    for (final location in const [
      '/item/abc',
      '/item/99999999999999999999999',
      '/item/1.5',
      '/shade/purple',
      '/shade/LIGHT',
      '/date/yesterday',
    ]) {
      testWidgets('$location shows the not found screen', (tester) async {
        // Arrange
        await pumpRouter(tester: tester, router: sampleRouter());

        // Act
        await openDeepLink(tester: tester, location: location);

        // Assert
        expect(find.text('No screen at $location'), findsOneWidget);
      });
    }

    testWidgets('an impossible date is carried over, as DateTime.parse does', (
      tester,
    ) async {
      // Arrange
      await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      await openDeepLink(tester: tester, location: '/date/2024-02-30');

      // Assert
      expect(find.text('date 2024-03-01T00:00:00.000'), findsOneWidget);
    });
  });

  group('the shape of the URL', () {
    for (final link in const [
      _Link(location: '/item/3?tab=2&unknown=1', shows: 'item 3 tab 2'),
      _Link(location: '/item/3?tab=1&tab=2', shows: 'item 3 tab 2'),
      _Link(location: '/item/3#reviews', shows: 'item 3 tab null'),
      _Link(location: '/item/3/', shows: 'item 3 tab null'),
      _Link(location: '/home/', shows: 'home'),
      _Link(location: '/', shows: 'root'),
      _Link(
        location: 'https://example.com/item/4?tab=1',
        shows: 'item 4 tab 1',
      ),
    ]) {
      testWidgets('${link.location} opens its screen', (tester) async {
        // Arrange
        await pumpRouter(tester: tester, router: sampleRouter());

        // Act
        await openDeepLink(tester: tester, location: link.location);

        // Assert
        expect(find.text(link.shows), findsOneWidget);
      });
    }

    for (final location in const ['/HOME', '/home//', '/item', '/item/3/4']) {
      testWidgets('$location shows the not found screen', (tester) async {
        // Arrange
        await pumpRouter(tester: tester, router: sampleRouter());

        // Act
        await openDeepLink(tester: tester, location: location);

        // Assert
        expect(find.textContaining('No screen at'), findsOneWidget);
      });
    }

    testWidgets('a very long value is read whole', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      final long = 'é' * 20000;

      // Act
      router.go(location: '/text/${Uri.encodeComponent(long)}');
      await tester.pump();

      // Assert
      expect(router.current.value?.path('value'), long);
    });

    testWidgets('the app starts on the root when it is the initial location', (
      tester,
    ) async {
      // Arrange
      final router = sampleRouter(initialLocation: '/');

      // Act
      await pumpRouter(tester: tester, router: router);

      // Assert
      expect(find.text('root'), findsOneWidget);
    });
  });

  group('not found', () {
    testWidgets('the notFound builder of the app shows an unknown location', (
      tester,
    ) async {
      // Arrange
      await pumpRouter(
        tester: tester,
        router: sampleRouter(
          notFound: (state) => Text('lost at ${state.uri.path}'),
        ),
      );

      // Act
      await openDeepLink(tester: tester, location: '/nowhere/at/all');

      // Assert
      expect(find.text('lost at /nowhere/at/all'), findsOneWidget);
    });

    testWidgets('the not found screen can be closed back to the stack', (
      tester,
    ) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      final result = router.push<Object?>(location: '/nowhere');
      await tester.pumpAndSettle();

      // Act
      router.pop('back');
      await tester.pumpAndSettle();

      // Assert
      expect(await result, 'back');
      expect(find.text('home'), findsOneWidget);
    });
  });
}
