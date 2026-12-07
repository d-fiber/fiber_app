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
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/sample_app.dart';

/// The folder of the items, `/item`.
final class _ItemFolder extends RouteFolder {
  const _ItemFolder() : super('/item');
}

/// What a listener of [observable] hears, from the value now on, until
/// the end of the test.
List<T> _heard<T>(Observable<T> observable) {
  final heard = <T>[];
  final subscription = observable.stream.listen(heard.add);
  addTearDown(subscription.cancel);
  return heard;
}

/// The locations of [states], `null` for no screen.
List<String?> _locations(List<RouteState?> states) => [
  for (final state in states) state?.location,
];

/// A router shown in an app, which the test disposes of itself.
Future<AppRouter> _pumpOwnRouter(WidgetTester tester) async {
  final router = AppRouter(routes: sampleRoutes(), initialLocation: '/home');
  await pumpRouter(tester: tester, router: router);
  return router;
}

/// Sends the platform message of a browser back or forward to [location],
/// whose saved stack is [locations].
Future<void> _restore({
  required WidgetTester tester,
  required String location,
  required List<String> locations,
}) => tester.binding.defaultBinaryMessenger.handlePlatformMessage(
  SystemChannels.navigation.name,
  SystemChannels.navigation.codec.encodeMethodCall(
    MethodCall('pushRouteInformation', {
      'location': location,
      'state': {'locations': locations},
    }),
  ),
  (_) {},
);

/// Lets the end of the streams reach their listeners, which happens on
/// the real event loop rather than on the clock of the test.
Future<void> _letStreamsEnd(WidgetTester tester) =>
    tester.runAsync(() => Future<void>.delayed(Duration.zero));

void main() {
  group('current', () {
    testWidgets('starts with the screen now', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      final heard = _heard(router.current);
      await tester.pump();

      // Assert
      expect(router.current.value?.location, '/home');
      expect(_locations(heard), ['/home']);
    });

    testWidgets('follows a push, a replace and a pop in order', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      final heard = _heard(router.current);

      // Act
      unawaited(router.push<void>(location: '/a'));
      await tester.pumpAndSettle();
      unawaited(router.replace<void>(location: '/b'));
      await tester.pumpAndSettle();
      router.pop();
      await tester.pumpAndSettle();

      // Assert
      expect(_locations(heard), ['/home', '/a', '/b', '/home']);
    });

    testWidgets('hears a second screen at the same location', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      final heard = _heard(router.current);

      // Act
      unawaited(router.push<void>(location: '/item/1'));
      await tester.pumpAndSettle();
      unawaited(router.push<void>(location: '/item/1'));
      await tester.pumpAndSettle();

      // Assert
      expect(_locations(heard), ['/home', '/item/1', '/item/1']);
      expect(identical(heard[1], heard[2]), isFalse);
    });

    testWidgets('hears nothing when the screen on top stays', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      unawaited(router.push<void>(location: '/a'));
      await tester.pumpAndSettle();
      final heard = _heard(router.current);
      await tester.pump();

      // Act
      unawaited(router.push<void>(location: '/b'));
      router.pop();
      await tester.pumpAndSettle();

      // Assert
      expect(_locations(heard), ['/a']);
    });

    testWidgets('hears the target of a redirect, never the location asked', (
      tester,
    ) async {
      // Arrange
      final router = await pumpRouter(
        tester: tester,
        router: sampleRouter(
          redirect: (state) => state.uri.path == '/a' ? '/b' : null,
        ),
      );
      final heard = _heard(router.current);

      // Act
      router.go(location: '/a');
      await tester.pumpAndSettle();

      // Assert
      expect(_locations(heard), ['/home', '/b']);
    });

    testWidgets('hears nothing from a redirect that loops', (tester) async {
      // Arrange
      final router = await pumpRouter(
        tester: tester,
        router: sampleRouter(
          redirect: (state) => switch (state.uri.path) {
            '/a' => '/b',
            '/b' => '/a',
            _ => null,
          },
        ),
      );
      final heard = _heard(router.current);

      // Act
      unawaited(router.push<void>(location: '/a'));
      await tester.pump();

      // Assert
      expect(tester.takeException(), isA<RedirectLoopError>());
      expect(_locations(heard), ['/home']);
    });

    testWidgets('follows a deep link', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      final heard = _heard(router.current);

      // Act
      await openDeepLink(tester: tester, location: '/item/9');

      // Assert
      expect(_locations(heard), ['/home', '/item/9']);
    });

    testWidgets('follows the Android back button', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      unawaited(router.push<void>(location: '/a'));
      await tester.pumpAndSettle();
      final heard = _heard(router.current);

      // Act
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      // Assert
      expect(_locations(heard), ['/a', '/home']);
    });

    testWidgets('keeps the same screen through a browser back', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      unawaited(router.push<void>(location: '/a'));
      unawaited(router.push<void>(location: '/b'));
      await tester.pumpAndSettle();
      final kept = router.stack.value[1];
      final heard = _heard(router.current);

      // Act
      await _restore(
        tester: tester,
        location: '/a',
        locations: ['/home', '/a'],
      );
      await tester.pumpAndSettle();

      // Assert
      expect(_locations(heard), ['/b', '/a']);
      expect(heard.last, same(kept));
    });
  });

  group('previous', () {
    testWidgets('follows the screen under the current one', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      final heard = _heard(router.previous);

      // Act
      unawaited(router.push<void>(location: '/a'));
      await tester.pumpAndSettle();
      unawaited(router.push<void>(location: '/b'));
      await tester.pumpAndSettle();
      router.popToRoot();
      await tester.pumpAndSettle();

      // Assert
      expect(_locations(heard), [null, '/home', '/a', null]);
    });

    testWidgets('hears nothing when only the top changes', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      unawaited(router.push<void>(location: '/a'));
      await tester.pumpAndSettle();
      final heard = _heard(router.previous);

      // Act
      unawaited(router.replace<void>(location: '/b'));
      await tester.pumpAndSettle();

      // Assert
      expect(_locations(heard), ['/home']);
    });
  });

  group('stack', () {
    testWidgets('is a list that cannot be changed', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      void add() => router.stack.value.add(router.stack.value.first);

      // Assert
      expect(add, throwsUnsupportedError);
    });

    testWidgets('hears a second screen at the same location', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      final heard = _heard(router.stack);

      // Act
      unawaited(router.push<void>(location: '/home'));
      await tester.pumpAndSettle();

      // Assert
      expect([for (final screens in heard) screens.length], [1, 2]);
    });

    testWidgets('hears a reset once, without the stacks in between', (
      tester,
    ) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      final heard = _heard(router.stack);
      await tester.pump();

      // Act
      router.go(location: '/a');
      unawaited(router.push<void>(location: '/b'));
      unawaited(router.push<void>(location: '/c'));
      await tester.pumpAndSettle();

      // Assert
      expect(
        [for (final screens in heard) _locations(screens)],
        [
          ['/home'],
          ['/a', '/b', '/c'],
        ],
      );
    });

    testWidgets('hears a go that closes several screens once', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      unawaited(router.push<void>(location: '/a'));
      unawaited(router.push<void>(location: '/b'));
      await tester.pumpAndSettle();
      final heard = _heard(router.stack);

      // Act
      router.go(location: '/home');
      await tester.pumpAndSettle();

      // Assert
      expect(
        [for (final screens in heard) _locations(screens)],
        [
          ['/home', '/a', '/b'],
          ['/home'],
        ],
      );
    });
  });

  group('location', () {
    testWidgets('hears only a new URL', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      final heard = _heard(router.location);

      // Act
      unawaited(router.push<void>(location: '/item/1'));
      await tester.pumpAndSettle();
      unawaited(router.push<void>(location: '/item/1'));
      await tester.pumpAndSettle();

      // Assert
      expect(heard, [Uri.parse('/home'), Uri.parse('/item/1')]);
    });
  });

  group('depth, isRoot and canPop', () {
    testWidgets('start on a single screen', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      final depth = router.depth.value;

      // Assert
      expect(depth, 1);
      expect(router.isRoot.value, isTrue);
      expect(router.canPop.value, isFalse);
    });

    testWidgets('follow the screens opened and closed, once per change', (
      tester,
    ) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      final depth = _heard(router.depth);
      final isRoot = _heard(router.isRoot);
      final canPop = _heard(router.canPop);

      // Act
      unawaited(router.push<void>(location: '/a'));
      await tester.pumpAndSettle();
      unawaited(router.push<void>(location: '/b'));
      await tester.pumpAndSettle();
      router.popToRoot();
      await tester.pumpAndSettle();

      // Assert
      expect(depth, [1, 2, 3, 1]);
      expect(isRoot, [true, false, true]);
      expect(canPop, [false, true, false]);
    });

    testWidgets('canPop follows a dialog above the first screen', (
      tester,
    ) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      final canPop = _heard(router.canPop);
      final isRoot = _heard(router.isRoot);

      // Act
      unawaited(
        showDialog<void>(
          context: tester.element(find.text('home')),
          builder: (_) => const Text('dialog'),
        ),
      );
      await tester.pumpAndSettle();
      router.pop();
      await tester.pumpAndSettle();

      // Assert
      expect(canPop, [false, true, false]);
      expect(isRoot, [true]);
    });
  });

  group('isOn, contains and isIn', () {
    testWidgets('give the same observable for the same type or folder', (
      tester,
    ) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      final isOn = router.isOn<HomeScreen>();

      // Assert
      expect(router.isOn<HomeScreen>(), same(isOn));
      expect(
        router.contains<HomeScreen>(),
        same(router.contains<HomeScreen>()),
      );
      expect(
        router.isIn(const _ItemFolder()),
        same(router.isIn(const _ItemFolder())),
      );
      expect(router.isOn<ItemScreen>(), isNot(same(isOn)));
    });

    testWidgets('read the stack now', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      unawaited(router.push<void>(location: '/item/1'));
      await tester.pumpAndSettle();

      // Assert
      expect(router.isOn<ItemScreen>().value, isTrue);
      expect(router.isOn<HomeScreen>().value, isFalse);
      expect(router.contains<HomeScreen>().value, isTrue);
      expect(router.contains<DateScreen>().value, isFalse);
      expect(router.isIn(const _ItemFolder()).value, isTrue);
    });

    testWidgets('hear only a change of the answer', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      final isOn = _heard(router.isOn<ItemScreen>());
      final contains = _heard(router.contains<HomeScreen>());
      final isIn = _heard(router.isIn(const _ItemFolder()));

      // Act
      unawaited(router.push<void>(location: '/item/1'));
      await tester.pumpAndSettle();
      unawaited(router.push<void>(location: '/item/2'));
      await tester.pumpAndSettle();
      router.go(location: '/a');
      await tester.pumpAndSettle();

      // Assert
      expect(isOn, [false, true, false]);
      expect(contains, [true, false]);
      expect(isIn, [false, true, false]);
    });
  });

  group('refresh', () {
    testWidgets('runs the redirect again on each change, not on the value '
        'now', (tester) async {
      // Arrange
      final isSignedIn = ObservableBoolean(true);
      addTearDown(isSignedIn.close);
      var runs = 0;
      final router = await pumpRouter(
        tester: tester,
        router: sampleRouter(
          refresh: isSignedIn,
          redirect: (state) {
            runs++;
            return isSignedIn.value || state.uri.path == '/a' ? null : '/a';
          },
        ),
      );
      await tester.pumpAndSettle();
      final before = runs;

      // Act
      isSignedIn.value = false;
      await tester.pumpAndSettle();

      // Assert
      expect(before, 1);
      expect(runs, greaterThan(before));
      expect(router.location.value, Uri.parse('/a'));
    });
  });

  group('dispose', () {
    testWidgets('ends every stream', (tester) async {
      // Arrange
      final router = await _pumpOwnRouter(tester);
      final observables = <Observable<Object?>>[
        router.current,
        router.previous,
        router.stack,
        router.location,
        router.canPop,
        router.isRoot,
        router.depth,
        router.isOn<HomeScreen>(),
        router.contains<HomeScreen>(),
        router.isIn(const _ItemFolder()),
      ];
      var ended = 0;
      for (final observable in observables) {
        observable.stream.listen(null, onDone: () => ended++);
      }
      await tester.pump();
      await tester.pumpWidget(const SizedBox());

      // Act
      router.dispose();
      await _letStreamsEnd(tester);

      // Assert
      expect(ended, observables.length);
      expect(router.hasObservers, isFalse);
    });

    testWidgets('a stream listened to after dispose gives the value now and '
        'ends', (tester) async {
      // Arrange
      final router = await _pumpOwnRouter(tester);
      await tester.pumpWidget(const SizedBox());
      router.dispose();
      var isDone = false;

      // Act
      final heard = <RouteState?>[];
      router.current.stream.listen(heard.add, onDone: () => isDone = true);
      await _letStreamsEnd(tester);

      // Assert
      expect(_locations(heard), ['/home']);
      expect(isDone, isTrue);
    });
  });

  testWidgets('many listeners that cancel let go of the router', (
    tester,
  ) async {
    // Arrange
    final router = await pumpRouter(tester: tester, router: sampleRouter());

    // Act
    for (var cycle = 0; cycle < 500; cycle++) {
      final subscription = router.stack.stream.listen(null);
      final other = router.isOn<HomeScreen>().stream.listen(null);
      unawaited(subscription.cancel());
      unawaited(other.cancel());
    }
    await tester.pump();

    // Assert
    expect(router.hasObservers, isFalse);
  });
}
