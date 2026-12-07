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
import 'dart:io';

import 'package:clock/clock.dart';
import 'package:fiber_analytika/analytika.dart';
import 'package:fiber_analytika/recording.dart';
import 'package:fiber_analytika/testing.dart';
import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

import '../support/fake_clock.dart';
import '../support/scenario_harness.dart';

const AnalytikaOptions _oneMinute = AnalytikaOptions(
  sessionTimeout: Duration(minutes: 1),
);

Widget _routedApp(GlobalKey<NavigatorState> navigator) => MaterialApp(
  navigatorKey: navigator,
  navigatorObservers: [AnalytikaNavigatorObserver()],
  home: const Text('Home'),
  routes: {
    '/a': (_) => const Text('A'),
    '/b': (_) => const Text('B'),
    '/c': (_) => const Text('C'),
  },
);

Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pumpAndSettle();
}

List<String> _path() =>
    latestVisits().map((visit) => visit.screen.value).toList();

void main() {
  group('lifecycle', () {
    testScenario(
      description:
          'an inactive app, as under a system dialog, still counts '
          'as active time',
      body: (tester) async {
        // Arrange
        await tester.pumpWidget(scenarioApp(const Text('Home')));
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.inactive,
        );

        // Act
        await tester.pump(const Duration(minutes: 1));

        // Assert
        expect(
          Analytika.sessions.all.value.single.activeTime,
          const Duration(minutes: 1),
        );
      },
    );

    testScenario(
      description:
          'a return exactly at the session timeout starts a new '
          'session',
      body: (tester) async {
        // Arrange
        await tester.pumpWidget(scenarioApp(const Text('Home')));
        goToBackground(tester);
        await tester.pump(const Duration(minutes: 1));

        // Act
        comeBack(tester);

        // Assert
        expect(Analytika.sessions.all.value, hasLength(2));
      },
      options: _oneMinute,
    );

    testScenario(
      description:
          'a return one millisecond before the session timeout keeps '
          'the session',
      body: (tester) async {
        // Arrange
        await tester.pumpWidget(scenarioApp(const Text('Home')));
        goToBackground(tester);
        await tester.pump(const Duration(seconds: 59, milliseconds: 999));

        // Act
        comeBack(tester);

        // Assert
        expect(Analytika.sessions.all.value, hasLength(1));
      },
      options: _oneMinute,
    );

    testScenario(
      description: 'a hidden app that is never paused is in the background',
      body: (tester) async {
        // Arrange
        await tester.pumpWidget(scenarioApp(const Text('Home')));
        tester.binding
          ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
          ..handleAppLifecycleStateChanged(AppLifecycleState.hidden);
        await tester.pump(const Duration(minutes: 5));

        // Act
        tester.binding
          ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
          ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
        await tester.pump(const Duration(seconds: 2));

        // Assert
        expect(
          Analytika.sessions.all.value.single.activeTime,
          const Duration(seconds: 2),
        );
      },
    );

    testScenario(
      description:
          'a screen pushed in the background counts only the time '
          'after the return',
      body: (tester) async {
        // Arrange
        final navigator = GlobalKey<NavigatorState>();
        await tester.pumpWidget(_routedApp(navigator));
        goToBackground(tester);
        unawaited(navigator.currentState!.pushNamed('/a'));
        await tester.pump();
        await tester.pump(const Duration(seconds: 10));

        // Act
        comeBack(tester);
        await tester.pump(const Duration(seconds: 3));

        // Assert
        expect(latestVisits().last.screen, const ScreenName('/a'));
        expect(latestVisits().last.activeTime, const Duration(seconds: 3));
      },
    );

    testScenario(
      description: 'a very long session keeps its whole active time',
      body: (tester) async {
        // Arrange
        await tester.pumpWidget(scenarioApp(const Text('Home')));

        // Act
        await tester.pump(const Duration(days: 40));

        // Assert
        expect(
          Analytika.sessions.all.value.single.activeTime,
          const Duration(days: 40),
        );
        expect(latestVisits().single.activeTime, const Duration(days: 40));
      },
    );

    testScenario(
      description:
          'the visit on top is written when the app goes to the '
          'background, so a kill afterwards keeps its time',
      body: (tester) async {
        // Arrange
        await tester.pumpWidget(scenarioApp(const Text('Home')));
        await tester.pump(const Duration(seconds: 12));

        // Act
        goToBackground(tester);

        // Assert
        final visit = rawRows('analytika_screen_visits').single;
        expect(visit['active_ms'], 12000);
        expect(rawRows('analytika_sessions').single['active_ms'], 12000);
      },
    );

    testScenario(
      description:
          'a kill with the app in the foreground keeps the visit as '
          'it was last written',
      body: (tester) async {
        // Arrange
        await tester.pumpWidget(scenarioApp(const Text('Home')));

        // Act
        await tester.pump(const Duration(seconds: 12));

        // Assert
        final visit = rawRows('analytika_screen_visits').single;
        expect(visit['active_ms'], 0);
        expect(visit['closed_at'], isNull);
      },
    );
  });

  group('navigation', () {
    testScenario(
      description:
          'a screen replaced on top leaves as replaced and the new one '
          'arrives as a replacement',
      body: (tester) async {
        // Arrange
        final navigator = GlobalKey<NavigatorState>();
        await tester.pumpWidget(_routedApp(navigator));
        unawaited(navigator.currentState!.pushNamed('/a'));
        await _settle(tester);

        // Act
        unawaited(navigator.currentState!.pushReplacementNamed('/b'));
        await _settle(tester);

        // Assert
        final visits = latestVisits();
        expect(_path(), ['/', '/a', '/b']);
        expect(visits[1].exit, ScreenExit.replaced);
        expect(visits[2].arrival, ScreenArrival.replace);
        expect(visits[2].depth, 2);
      },
    );

    testScenario(
      description: 'a screen removed below the top starts no visit',
      body: (tester) async {
        // Arrange
        final navigator = GlobalKey<NavigatorState>();
        await tester.pumpWidget(_routedApp(navigator));
        unawaited(navigator.currentState!.pushNamed('/a'));
        await _settle(tester);
        unawaited(navigator.currentState!.pushNamed('/b'));
        await _settle(tester);
        final routeA = ModalRoute.of(
          tester.element(find.text('A', skipOffstage: false)),
        )!;

        // Act
        navigator.currentState!.removeRoute(routeA);
        await _settle(tester);
        navigator.currentState!.pop();
        await _settle(tester);

        // Assert
        expect(_path(), ['/', '/a', '/b', '/']);
        expect(latestVisits().last.arrival, ScreenArrival.back);
      },
    );

    testScenario(
      description: 'the screen on top removed leaves as removed',
      body: (tester) async {
        // Arrange
        final navigator = GlobalKey<NavigatorState>();
        await tester.pumpWidget(_routedApp(navigator));
        unawaited(navigator.currentState!.pushNamed('/a'));
        await _settle(tester);
        final routeA = ModalRoute.of(
          tester.element(find.text('A', skipOffstage: false)),
        )!;

        // Act
        navigator.currentState!.removeRoute(routeA);
        await _settle(tester);

        // Assert
        expect(_path(), ['/', '/a', '/']);
        expect(latestVisits()[1].exit, ScreenExit.removed);
      },
    );

    testScenario(
      description:
          'a push that removes every screen below gives one visit to '
          'the new screen',
      body: (tester) async {
        // Arrange
        final navigator = GlobalKey<NavigatorState>();
        await tester.pumpWidget(_routedApp(navigator));
        unawaited(navigator.currentState!.pushNamed('/a'));
        await _settle(tester);

        // Act
        unawaited(
          navigator.currentState!.pushNamedAndRemoveUntil('/c', (_) => false),
        );
        await _settle(tester);

        // Assert
        expect(_path(), ['/', '/a', '/c']);
        expect(latestVisits().last.depth, 1);
      },
    );

    testScenario(
      description: 'a dialog starts no visit and is recorded as an overlay',
      body: (tester) async {
        // Arrange
        final navigator = GlobalKey<NavigatorState>();
        await tester.pumpWidget(_routedApp(navigator));
        unawaited(
          showDialog<void>(
            context: navigator.currentContext!,
            builder: (_) => const AlertDialog(content: Text('Sure?')),
          ),
        );
        await _settle(tester);

        // Act
        await tester.tapAt(const Offset(5, 5));
        await _settle(tester);

        // Assert
        expect(_path(), ['/']);
        final closed = latestInteractions()
            .whereType<OverlayClosedInteraction>()
            .single;
        expect(closed.kind, OverlayKind.dialog);
        expect(closed.dismissal, OverlayDismissal.barrierTap);
      },
    );

    testScenario(
      description:
          'a bottom sheet closed by the code long after the last '
          'gesture is closed by something else',
      body: (tester) async {
        // Arrange
        final navigator = GlobalKey<NavigatorState>();
        await tester.pumpWidget(_routedApp(navigator));
        unawaited(
          showModalBottomSheet<void>(
            context: navigator.currentContext!,
            builder: (_) => const SizedBox(height: 200, child: Text('Sheet')),
          ),
        );
        await _settle(tester);
        await tester.pump(const Duration(seconds: 5));

        // Act
        navigator.currentState!.pop();
        await _settle(tester);

        // Assert
        final closed = latestInteractions()
            .whereType<OverlayClosedInteraction>()
            .single;
        expect(closed.kind, OverlayKind.bottomSheet);
        expect(closed.dismissal, OverlayDismissal.other);
        expect(
          closed.openFor,
          greaterThanOrEqualTo(const Duration(seconds: 5)),
        );
      },
    );

    testScenario(
      description:
          'a nested navigator with its own observer records its own '
          'screens at its own depth',
      body: (tester) async {
        // Arrange
        final inner = GlobalKey<NavigatorState>();
        await tester.pumpWidget(
          scenarioApp(
            Navigator(
              key: inner,
              observers: [AnalytikaNavigatorObserver()],
              onGenerateRoute: (settings) => MaterialPageRoute<void>(
                settings: settings,
                builder: (_) => Text('Inner ${settings.name}'),
              ),
            ),
          ),
        );

        // Act
        unawaited(inner.currentState!.pushNamed('/inner/detail'));
        await _settle(tester);

        // Assert
        expect(_path(), ['/', '/', '/inner/detail']);
        expect(latestVisits().map((visit) => visit.depth), [1, 1, 2]);
      },
    );

    testScenario(
      description: 'screens with no name share the name of their route type',
      body: (tester) async {
        // Arrange
        final navigator = GlobalKey<NavigatorState>();
        await tester.pumpWidget(_routedApp(navigator));

        // Act
        unawaited(
          navigator.currentState!.push(
            MaterialPageRoute<void>(builder: (_) => const Text('One')),
          ),
        );
        await _settle(tester);
        unawaited(
          navigator.currentState!.push(
            MaterialPageRoute<void>(builder: (_) => const Text('Two')),
          ),
        );
        await _settle(tester);

        // Assert
        final names = _path().skip(1).toSet();
        expect(names, hasLength(1));
        expect(names.single, startsWith('MaterialPageRoute'));
      },
    );

    testScenario(
      description: 'a route name is recorded as it is, ids included',
      body: (tester) async {
        // Arrange
        final navigator = GlobalKey<NavigatorState>();
        await tester.pumpWidget(
          MaterialApp(
            navigatorKey: navigator,
            navigatorObservers: [AnalytikaNavigatorObserver()],
            home: const Text('Home'),
            onGenerateRoute: (settings) => MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => const Text('Order'),
            ),
          ),
        );

        // Act
        unawaited(navigator.currentState!.pushNamed('/orders/8812'));
        await _settle(tester);

        // Assert
        expect(_path().last, '/orders/8812');
      },
    );
  });

  group('wall clock', () {
    late FakeClock time;
    late Directory folder;

    Future<void> launch() => withClock(time.clock, () {
      AnalytikaCapture.start();
      return startAnalytikaForTest(
        database: sqlite3.open(p.join(folder.path, 'app.sqlite')),
      );
    });

    void at(void Function() body) => withClock(time.clock, body);

    setUp(() {
      TestWidgetsFlutterBinding.ensureInitialized();
      time = FakeClock(DateTime.utc(2026, 3, 29, 10));
      folder = Directory.systemTemp.createTempSync('analytika');
    });

    tearDown(() async {
      AnalytikaCapture.stop();
      await withClock(time.clock, Analytika.dispose);
      folder.deleteSync(recursive: true);
    });

    test(
      'a clock moved back never makes a time negative nor go back',
      () async {
        // Arrange
        await launch();
        at(() {
          Analytika.consent.set(AnalytikaConsent.granted);
          AnalytikaRecording.showScreen(
            screen: const ShownScreen(name: ScreenName('/home'), depth: 1),
            exit: ScreenExit.covered,
            arrival: ScreenArrival.push,
          );
        });
        time.advance(const Duration(minutes: 5));
        at(() => Analytika.sessions.all.value);

        // Act
        time
          ..moveTo(DateTime.utc(2026, 3, 29, 9))
          ..advance(const Duration(minutes: 2));

        // Assert
        at(() {
          final session = Analytika.sessions.all.value.single;
          expect(session.activeTime, const Duration(minutes: 5));
          expect(session.endedAt!.isBefore(session.startedAt), isFalse);
          final visit = Analytika.screens.visits(session.id).value.single;
          expect(visit.activeTime, const Duration(minutes: 5));
        });
      },
    );

    test(
      'the time after a clock moved back is counted from the move',
      () async {
        // Arrange
        await launch();
        at(() => Analytika.consent.set(AnalytikaConsent.granted));
        time.advance(const Duration(minutes: 5));
        at(() => Analytika.sessions.all.value);
        time.moveTo(DateTime.utc(2026, 3, 29, 9));
        at(() => Analytika.sessions.all.value);

        // Act
        time.advance(const Duration(minutes: 2));

        // Assert
        at(() {
          final session = Analytika.sessions.all.value.single;
          expect(session.activeTime, const Duration(minutes: 7));
          expect(session.endedAt, DateTime.utc(2026, 3, 29, 10, 7));
        });
      },
    );

    test('a clock moved back between two launches gives no negative time '
        'since the previous session', () async {
      // Arrange
      await launch();
      at(() => Analytika.consent.set(AnalytikaConsent.granted));
      time.advance(const Duration(minutes: 5));
      await withClock(time.clock, Analytika.dispose);
      time.moveTo(DateTime.utc(2026, 3, 29, 8));

      // Act
      await launch();

      // Assert
      at(() {
        final latest = Analytika.sessions.all.value.first;
        expect(latest.sincePrevious, Duration.zero);
      });
    });
  });
}
