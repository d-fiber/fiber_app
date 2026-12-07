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
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/sample_app.dart';

/// The route of the screen showing [label].
ModalRoute<Object?>? _routeOf({
  required WidgetTester tester,
  required String label,
}) => ModalRoute.of(tester.element(find.text(label, skipOffstage: false)));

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

/// A screen that navigates while it builds.
final class _EagerScreen extends StatelessWidget {
  const _EagerScreen();

  @override
  Widget build(BuildContext context) {
    unawaited(AppRouter.of(context).push<void>(location: '/a'));
    return const Text('eager');
  }
}

void main() {
  group('stack', () {
    testWidgets('push, replace and go build the expected stacks', (
      tester,
    ) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      unawaited(router.push<void>(location: '/a'));
      unawaited(router.push<void>(location: '/b'));
      await tester.pumpAndSettle();
      final pushed = labelsOf(router);
      unawaited(router.replace<void>(location: '/c'));
      await tester.pumpAndSettle();
      final replaced = labelsOf(router);
      router.go(location: '/d');
      await tester.pumpAndSettle();

      // Assert
      expect(pushed, ['/home', '/a', '/b']);
      expect(replaced, ['/home', '/a', '/c']);
      expect(labelsOf(router), ['/d']);
    });

    testWidgets('replacing a pushed screen completes its push with null', (
      tester,
    ) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      final first = router.push<int>(location: '/a');
      await tester.pumpAndSettle();

      // Act
      final second = router.replace<int>(location: '/item/5');
      await tester.pumpAndSettle();
      await tester.tap(find.text('close item 5 tab null'));
      await tester.pumpAndSettle();

      // Assert
      expect(await first, isNull);
      expect(await second, 5);
    });

    testWidgets('replace on the root screen replaces it', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      unawaited(router.replace<void>(location: '/a'));
      await tester.pumpAndSettle();

      // Assert
      expect(labelsOf(router), ['/a']);
      expect(router.canPop.value, isFalse);
    });

    testWidgets('pop on the root screen does nothing', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      router.pop();
      await tester.pumpAndSettle();

      // Assert
      expect(tester.takeException(), isNull);
      expect(labelsOf(router), ['/home']);
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('popUntil closes down to the last screen of a type', (
      tester,
    ) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      for (final location in ['/item/1', '/a', '/item/2', '/b', '/c']) {
        unawaited(router.push<void>(location: location));
      }
      await tester.pumpAndSettle();

      // Act
      router.popUntil<ItemScreen>();
      await tester.pumpAndSettle();

      // Assert
      expect(labelsOf(router), ['/home', '/item/1', '/a', '/item/2']);
    });

    testWidgets('popUntil a type not in the stack closes down to the root', (
      tester,
    ) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      unawaited(router.push<void>(location: '/a'));
      unawaited(router.push<void>(location: '/b'));
      await tester.pumpAndSettle();

      // Act
      router.popUntil<DateScreen>();
      await tester.pumpAndSettle();

      // Assert
      expect(labelsOf(router), ['/home']);
    });

    testWidgets('popToRoot closes every screen but the first, completing '
        'each push', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      final first = router.push<int>(location: '/a');
      final second = router.push<int>(location: '/b');
      await tester.pumpAndSettle();

      // Act
      router.popToRoot();
      await tester.pumpAndSettle();

      // Assert
      expect(labelsOf(router), ['/home']);
      expect(await first, isNull);
      expect(await second, isNull);
    });

    testWidgets('the system back button on the root screen is left to the '
        'platform', (tester) async {
      // Arrange
      await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      final handled = await tester.binding.handlePopRoute();

      // Assert
      expect(handled, isFalse);
    });

    testWidgets('the system back button closes a screen that the swipe '
        'cannot', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      unawaited(router.push<void>(location: '/locked'));
      await tester.pumpAndSettle();

      // Act
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      // Assert
      expect(labelsOf(router), ['/home']);
    });
  });

  group('transitions', () {
    testWidgets('each transition gives its durations', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      unawaited(router.push<void>(location: '/fade'));
      await tester.pumpAndSettle();
      final fade = _routeOf(tester: tester, label: 'fade');
      unawaited(router.push<void>(location: '/instant'));
      await tester.pumpAndSettle();
      final instant = _routeOf(tester: tester, label: 'instant');
      unawaited(router.push<void>(location: '/grow'));
      await tester.pumpAndSettle();
      final grow = _routeOf(tester: tester, label: 'grow');

      // Assert
      expect(fade?.transitionDuration, const Duration(milliseconds: 250));
      expect(instant?.transitionDuration, Duration.zero);
      expect(grow?.transitionDuration, const Duration(milliseconds: 400));
      expect(
        grow?.reverseTransitionDuration,
        const Duration(milliseconds: 100),
      );
    });

    testWidgets('a fade is half way after half its duration', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      unawaited(router.push<void>(location: '/fade'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 125));

      // Assert
      expect(
        _routeOf(tester: tester, label: 'fade')?.animation?.value,
        closeTo(0.5, 0.01),
      );
      expect(find.text('home', skipOffstage: false), findsOneWidget);
    });

    testWidgets('the transition of a call wins over the one of the view', (
      tester,
    ) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      unawaited(
        router.push<void>(
          location: '/fade',
          transition: NavigatorTransition.none,
        ),
      );
      await tester.pump();

      // Assert
      expect(
        _routeOf(tester: tester, label: 'fade')?.transitionDuration,
        Duration.zero,
      );
    });

    testWidgets('gesturePop false turns the back swipe off', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      unawaited(
        router.push<void>(
          location: '/a',
          transition: NavigatorTransition.cupertino,
        ),
      );
      await tester.pumpAndSettle();

      // Act
      unawaited(router.push<void>(location: '/locked'));
      await tester.pumpAndSettle();

      // Assert
      final locked = _routeOf(tester: tester, label: 'locked');
      final open = _routeOf(tester: tester, label: 'a');
      expect(
        (locked! as CupertinoRouteTransitionMixin<Object?>).popGestureEnabled,
        isFalse,
      );
      expect(open, isA<CupertinoRouteTransitionMixin<Object?>>());
    });
  });

  group('query values', () {
    testWidgets('a value of the query reaches the screen', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      unawaited(router.push<void>(location: '/note?note=hi'));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('note <hi>'), findsOneWidget);
    });

    testWidgets('a value missing from the query reads as null', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      unawaited(router.push<void>(location: '/note'));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('note <null>'), findsOneWidget);
    });

    testWidgets('a screen kept by the browser history stays alive, a '
        'rebuilt one reads its URL again', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());
      unawaited(router.push<void>(location: '/note?note=kept'));
      await tester.pumpAndSettle();
      final opened = router.stack.value[1];

      // Act
      await _restore(
        tester: tester,
        location: '/a',
        locations: const ['/home', '/note?note=kept', '/a'],
      );
      await tester.pumpAndSettle();
      final kept = router.stack.value[1];
      await _restore(
        tester: tester,
        location: '/note?note=again',
        locations: const ['/b', '/note?note=again'],
      );
      await tester.pumpAndSettle();

      // Assert
      expect(identical(kept, opened), isTrue);
      expect(labelsOf(router), ['/b', '/note?note=again']);
      expect(find.text('note <again>'), findsOneWidget);
    });

    testWidgets('a deep link opens the screen with the values of its URL', (
      tester,
    ) async {
      // Arrange
      await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      await openDeepLink(tester: tester, location: '/note?note=link');

      // Assert
      expect(find.text('note <link>'), findsOneWidget);
    });
  });

  group('timing', () {
    testWidgets('pushes in a row in one frame stack up', (tester) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      for (var index = 0; index < 20; index++) {
        unawaited(router.push<void>(location: '/item/$index'));
      }
      await tester.pumpAndSettle();

      // Assert
      expect(router.stack.value, hasLength(21));
      expect(router.location.value, Uri.parse('/item/19'));
    });

    testWidgets('a pop right after a push closes the pushed screen', (
      tester,
    ) async {
      // Arrange
      final router = await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      final result = router.push<String>(location: '/a');
      router.pop('done');
      await tester.pumpAndSettle();

      // Assert
      expect(labelsOf(router), ['/home']);
      expect(await result, 'done');
    });

    testWidgets('a navigation asked while a screen builds waits for the end '
        'of the frame', (tester) async {
      // Arrange
      final router = AppRouter(
        routes: [
          ViewRoute(
            path: '/',
            view: _EagerScreen,
            build: (_) => const _EagerScreen(),
          ),
          ...sampleRoutes().skip(1),
        ],
      );
      addTearDown(router.dispose);

      // Act
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      await tester.pumpAndSettle();

      // Assert
      expect(tester.takeException(), isNull);
      expect(labelsOf(router), ['/', '/a']);
    });

    testWidgets('a navigation after the router is disposed throws a '
        'DisposedAppRouterError', (tester) async {
      // Arrange
      final router = AppRouter(
        routes: sampleRoutes(),
        initialLocation: '/home',
      );
      await pumpRouter(tester: tester, router: router);
      await tester.pumpWidget(const SizedBox());
      router.dispose();

      // Act
      void push() => unawaited(router.push<void>(location: '/a'));

      // Assert
      expect(push, throwsA(isA<DisposedAppRouterError>()));
    });

    testWidgets('a new router in place of the old one starts afresh, as '
        'after a hot restart', (tester) async {
      // Arrange
      final first = await pumpRouter(tester: tester, router: sampleRouter());
      unawaited(first.push<void>(location: '/a'));
      await tester.pumpAndSettle();

      // Act
      final second = await pumpRouter(
        tester: tester,
        router: sampleRouter(initialLocation: '/b'),
      );

      // Assert
      expect(tester.takeException(), isNull);
      expect(labelsOf(second), ['/b']);
      expect(find.text('b'), findsOneWidget);
    });

    testWidgets('a navigator nested in a screen still finds the router', (
      tester,
    ) async {
      // Arrange
      final router = AppRouter(
        routes: [
          ViewRoute(
            path: '/',
            view: Navigator,
            build: (_) => Navigator(
              onGenerateRoute: (_) => MaterialPageRoute<void>(
                builder: (context) => TextButton(
                  onPressed: () => unawaited(
                    AppRouter.of(context).push<void>(location: '/a'),
                  ),
                  child: const Text('inner'),
                ),
              ),
            ),
          ),
          ...sampleRoutes().skip(1),
        ],
      );
      addTearDown(router.dispose);
      await pumpRouter(tester: tester, router: router);

      // Act
      await tester.tap(find.text('inner'));
      await tester.pumpAndSettle();

      // Assert
      expect(router.location.value, Uri.parse('/a'));
    });
  });

  group('platform', () {
    testWidgets('the URL reported to the platform follows the stack', (
      tester,
    ) async {
      // Arrange
      final reported = <String>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.navigation,
        (call) async {
          if (call.method == 'routeInformationUpdated') {
            final arguments = call.arguments as Map<Object?, Object?>;
            reported.add('${arguments['uri']} ${arguments['replace']}');
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.navigation,
          null,
        ),
      );
      final router = await pumpRouter(tester: tester, router: sampleRouter());

      // Act
      unawaited(router.push<void>(location: '/item/1?tab=2'));
      await tester.pumpAndSettle();
      router.pop();
      await tester.pumpAndSettle();

      // Assert
      expect(reported.first, '/home true');
      expect(reported[1], '/item/1?tab=2 false');
      expect(reported.last, startsWith('/home'));
    });
  });
}
