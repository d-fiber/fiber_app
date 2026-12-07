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

import 'package:fiber_analytika/analytika.dart';
import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../analytika/support/analytika_harness.dart';

/// A plain app whose home holds a tracked button, a second screen and an
/// observer on its navigator.
Widget _app() => MaterialApp(
  navigatorObservers: [AnalytikaNavigatorObserver()],
  routes: {
    '/': (context) => Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton(onPressed: () {}, child: const Text('Pay')),
            TextButton(
              onPressed: () => Navigator.of(context).pushNamed('/next'),
              child: const Text('Next'),
            ),
          ],
        ),
      ),
    ),
    '/next': (context) => const Scaffold(body: Text('Next screen')),
  },
);

List<TapInteraction> _taps() =>
    currentInteractions().whereType<TapInteraction>().toList();

List<RageTapInteraction> _rageTaps() =>
    currentInteractions().whereType<RageTapInteraction>().toList();

Future<void> _tapPayQuickly({
  required WidgetTester tester,
  required int count,
}) async {
  for (var i = 0; i < count; i++) {
    await tester.tap(find.text('Pay'));
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  testWidgets('start starts only the parts it is given', (tester) async {
    // Arrange
    addTearDown(AnalytikaCapture.stop);

    // Act
    AnalytikaCapture.start(parts: {CapturePart.screens});

    // Assert
    expect(AnalytikaCapture.running.value, {CapturePart.screens});
    expect(AnalytikaCapture.taps.isRunning.value, isFalse);
  });

  testAnalytika(
    description: 'start starts every part, and stop stops them',
    body: (tester) async {
      // Arrange
      final running = AnalytikaCapture.running.value;

      // Act
      AnalytikaCapture.stop();

      // Assert
      expect(running, CapturePart.every);
      expect(AnalytikaCapture.running.value, isEmpty);
      expect(AnalytikaCapture.isRunning.value, isFalse);
    },
  );

  testAnalytika(
    description: 'a stopped part records nothing, the other parts go on',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(_app());
      AnalytikaCapture.taps.stop();

      // Act
      await tester.tap(find.text('Pay'));
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();

      // Assert
      expect(_taps(), isEmpty);
      expect(currentVisits().last.screen, const ScreenName('/next'));
      expect(AnalytikaCapture.taps.isRunning.value, isFalse);
      expect(AnalytikaCapture.isRunning.value, isTrue);
    },
  );

  testAnalytika(
    description: 'the rage taps are found while the taps are stopped',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(_app());
      AnalytikaCapture.taps.stop();

      // Act
      await _tapPayQuickly(tester: tester, count: 4);

      // Assert
      expect(_taps(), isEmpty);
      expect(_rageTaps(), hasLength(1));
    },
  );

  testAnalytika(
    description: 'the rage taps stopped leave the taps recorded',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(_app());
      AnalytikaCapture.rageTaps.stop();

      // Act
      await _tapPayQuickly(tester: tester, count: 4);

      // Assert
      expect(_taps(), hasLength(4));
      expect(_rageTaps(), isEmpty);
    },
  );

  testAnalytika(
    description: 'a global start starts the parts stopped one by one',
    body: (tester) async {
      // Arrange
      AnalytikaCapture.taps.stop();
      AnalytikaCapture.screens.stop();

      // Act
      AnalytikaCapture.start();

      // Assert
      expect(AnalytikaCapture.running.value, CapturePart.every);
    },
  );

  testAnalytika(
    description: 'a part started after a global stop runs alone',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(_app());
      AnalytikaCapture.stop();

      // Act
      AnalytikaCapture.taps.start();
      await tester.tap(find.text('Pay'));
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();

      // Assert
      expect(AnalytikaCapture.running.value, {CapturePart.taps});
      expect(_taps(), hasLength(2));
      expect(currentVisits().map((visit) => visit.screen), [
        const ScreenName('/'),
      ]);
    },
  );

  testAnalytika(
    description:
        'the screens stopped end no visit until the next change, '
        'and start the screen on top once they run again',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(_app());
      AnalytikaCapture.screens.stop();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      final whileStopped = currentVisits();

      // Act
      AnalytikaCapture.screens.start();

      // Assert
      expect(whileStopped.single.exit, ScreenExit.covered);
      expect(currentVisits().map((visit) => visit.screen), [
        const ScreenName('/'),
        const ScreenName('/next'),
      ]);
      expect(currentVisits().last.arrival, ScreenArrival.resume);
    },
  );

  testAnalytika(
    description: 'stopping a part keeps what it recorded',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(_app());
      await tester.tap(find.text('Pay'));

      // Act
      AnalytikaCapture.stop();

      // Assert
      expect(_taps(), hasLength(1));
    },
  );

  testAnalytika(
    description: 'nothing is recorded without the consent, whatever runs',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(_app());
      AnalytikaCapture.start();

      // Act
      await tester.tap(find.text('Pay'));

      // Assert
      expect(Analytika.sessions.currentId, isNull);
      expect(Analytika.events.count.value, 0);
      expect(Analytika.sessions.count.value, 0);
    },
    consent: AnalytikaConsent.unknown,
  );

  testAnalytika(
    description: 'the reads of what runs give each change',
    body: (tester) async {
      // Arrange
      final parts = <Set<CapturePart>>[];
      final taps = <bool>[];
      final any = <bool>[];
      final subscriptions = [
        AnalytikaCapture.running.stream.listen(parts.add),
        AnalytikaCapture.taps.isRunning.stream.listen(taps.add),
        AnalytikaCapture.isRunning.stream.listen(any.add),
      ];
      await tester.pump();

      // Act
      AnalytikaCapture.taps.stop();
      await tester.pump();
      AnalytikaCapture.stop();
      await tester.pump();
      AnalytikaCapture.taps.start();
      await tester.pump();

      // Assert
      expect(parts, [
        CapturePart.every,
        CapturePart.every.difference({CapturePart.taps}),
        <CapturePart>{},
        {CapturePart.taps},
      ]);
      expect(taps, [true, false, true]);
      expect(any, [true, false, true]);
      for (final subscription in subscriptions) {
        unawaited(subscription.cancel());
      }
    },
  );
}
