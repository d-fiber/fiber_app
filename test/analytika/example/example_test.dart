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

import 'package:fiber_analytika/analytika.dart';
import 'package:fiber_analytika/testing.dart';
import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meta/meta.dart';
import 'package:sqlite3/sqlite3.dart';

import 'console_sender.dart';
import 'counter_incremented.dart';
import 'example_app.dart';

/// Runs [body] with the example on screen and the analytics recording to a
/// database in memory with [consent], reading nothing from the device.
///
/// The analytics are initialized and disposed in the fake time of the
/// test, so that `tester.pump` moves their clocks.
@isTest
void testExample({
  required String description,
  required Future<void> Function(WidgetTester tester) body,
  AnalytikaConsent consent = AnalytikaConsent.granted,
}) {
  testWidgets(description, (tester) async {
    await startAnalytikaForTest(
      sender: const ConsoleSender(),
      database: sqlite3.openInMemory(),
    );
    AnalytikaCapture.start();
    if (consent != AnalytikaConsent.unknown) {
      Analytika.consent.set(consent);
    }
    try {
      await tester.pumpWidget(AnalytikaRoot(child: ExampleApp()));
      await tester.pumpAndSettle();
      await body(tester);
    } finally {
      AnalytikaCapture.stop();
      await Analytika.dispose();
    }
  });
}

/// The interactions of the current session.
List<AnalytikaInteraction> currentInteractions() =>
    Analytika.interactions.ofSession(Analytika.sessions.currentId!).value;

void main() {
  testExample(
    description: 'nothing is recorded before the consent',
    body: (tester) async {
      // Arrange
      final increment = find.text('Increment');

      // Act
      await tester.tap(increment);
      await tester.pumpAndSettle();

      // Assert
      expect(Analytika.sessions.all.value, isEmpty);
    },
    consent: AnalytikaConsent.unknown,
  );

  testExample(
    description: 'granting the consent starts a session on the home screen',
    body: (tester) async {
      // Arrange
      final consent = find.text('Record how I use the app');

      // Act
      await tester.tap(consent);
      await tester.pumpAndSettle();

      // Assert
      expect(Analytika.consent.state.value, AnalytikaConsent.granted);
      final visits = Analytika.screens
          .visits(Analytika.sessions.currentId!)
          .value;
      expect(visits.last.screen, const ScreenName('/'));
    },
    consent: AnalytikaConsent.unknown,
  );

  testExample(
    description: 'incrementing records the tap and the typed event',
    body: (tester) async {
      // Arrange
      final increment = find.text('Increment');

      // Act
      await tester.tap(increment);
      await tester.pumpAndSettle();

      // Assert
      expect(currentInteractions().whereType<TapInteraction>(), hasLength(1));
      final event = Analytika.events
          .ofSession(Analytika.sessions.currentId!)
          .value
          .single;
      expect(event.name, CounterIncremented.eventName);
      expect(event.fields, {'count': 1});
    },
  );

  testExample(
    description: 'a visit of the details screen keeps its scroll',
    body: (tester) async {
      // Arrange
      await tester.tap(find.text('Open details'));
      await tester.pumpAndSettle();

      // Act
      await tester.drag(find.byType(ListView), const Offset(0, -600));
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();

      // Assert
      final visits = Analytika.screens
          .visits(Analytika.sessions.currentId!)
          .value;
      final screens = visits.map((visit) => visit.screen).toList();
      expect(screens, const [
        ScreenName('/'),
        ScreenName('/details'),
        ScreenName('/'),
      ]);
      expect(visits[1].maxScrollPercent, greaterThan(0));
    },
  );

  testExample(
    description: 'tapping a row again and again is a rage tap',
    body: (tester) async {
      // Arrange
      await tester.tap(find.text('Open details'));
      await tester.pumpAndSettle();
      await tester.pump(const Duration(seconds: 1));
      final row = find.text('Row 0');

      // Act
      for (var i = 0; i < 4; i++) {
        await tester.tap(row);
        await tester.pump(const Duration(milliseconds: 200));
      }

      // Assert
      expect(
        currentInteractions().whereType<RageTapInteraction>(),
        hasLength(1),
      );
    },
  );

  testExample(
    description: 'the stats show the sections seen on the details screen',
    body: (tester) async {
      // Arrange
      await tester.tap(find.text('Open details'));
      await tester.pumpAndSettle();
      await tester.pump(const Duration(seconds: 1));
      await tester.pump();
      await tester.pageBack();
      await tester.pumpAndSettle();

      // Act
      await tester.tap(find.text('Open stats'));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Section intro'), findsOneWidget);
      expect(find.text('seen in 100 % of visits'), findsOneWidget);
      expect(find.textContaining('1 visits'), findsOneWidget);
      expect(find.textContaining('of battery'), findsOneWidget);
    },
  );

  testExample(
    description: 'the stats show the journeys and the taps of the home screen',
    body: (tester) async {
      // Arrange
      await tester.tap(find.text('Increment'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Open details'));
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();

      // Act
      await tester.tap(find.text('Open stats'));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Journey / > /details'), findsOneWidget);
      expect(find.text('3 taps, 0 dead taps'), findsOneWidget);
    },
  );

  testExample(
    description: 'the export holds the event and send hands it over',
    body: (tester) async {
      // Arrange
      await tester.tap(find.text('Increment'));
      await tester.pumpAndSettle();

      // Act
      await tester.tap(find.text('Send'));
      await tester.pumpAndSettle();

      // Assert
      expect(
        Analytika.share.toJson(),
        contains(CounterIncremented.eventName.value),
      );
      expect(find.text('Send: sent'), findsOneWidget);
    },
  );
}
