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
import 'dart:convert';

import 'package:fiber_analytika/analytika.dart';
import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/scenario_harness.dart';

const AnalytikaId _pay = AnalytikaId('pay');

final GlobalKey<NavigatorState> _navigator = GlobalKey();

/// A home screen with a tracked button at its center, and a details
/// screen named `/details` the test opens.
Widget _app() => MaterialApp(
  navigatorKey: _navigator,
  navigatorObservers: [AnalytikaNavigatorObserver()],
  routes: {'/details': (_) => const Scaffold(body: Text('Details'))},
  home: Scaffold(
    body: Center(
      child: Tracked(
        id: _pay,
        child: ElevatedButton(
          onPressed: () {},
          child: const Text('Secret label 1234'),
        ),
      ),
    ),
  ),
);

void main() {
  testScenario(
    description:
        'a real tap lands in the heatmap, the adoption, the replay '
        'and the breadcrumbs of its screen',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(_app());
      await tester.pumpAndSettle();
      final home = Analytika.screens.current.value!.screen;

      // Act
      await tester.tap(find.byType(ElevatedButton));
      await tester.pump();
      unawaited(_navigator.currentState!.pushNamed('/details'));
      await tester.pumpAndSettle();

      // Assert
      final heatmap = Analytika.screens.heatmap(home).value;
      expect(
        heatmap.taps.countAt(
          column: TapHeatmap.columns ~/ 2,
          row: TapHeatmap.rows ~/ 2,
        ),
        1,
      );
      final adoption = Analytika.reports.adoption.value.single;
      expect(adoption.name, FeatureName(_pay.name));
      final replay = Analytika.sessions
          .replay(Analytika.sessions.currentId!)
          .value;
      expect(replay.map((event) => event.type), [
        'screenEntered',
        'tap',
        'screenLeft',
        'screenEntered',
      ]);
      final trail = Analytika.breadcrumbs.latest().value;
      expect(trail.taps.single.target.label, 'pay');
      expect(trail.screens.last.screen, const ScreenName('/details'));
      final everything = jsonEncode([
        for (final event in replay) event.toJson(),
        trail.toJson(),
        Analytika.share.toJson(),
      ]);
      expect(everything, isNot(contains('Secret label')));
    },
  );

  testScenario(
    description: 'nothing of the insights is kept without the consent',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(_app());
      await tester.pumpAndSettle();

      // Act
      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();

      // Assert
      expect(Analytika.reports.adoption.value, isEmpty);
      expect(Analytika.breadcrumbs.latest().value.isEmpty, isTrue);
      expect(Analytika.reports.journeys(const JourneyQuery()).value, isEmpty);
      expect(Analytika.reports.retention.value, RetentionReport.none);
    },
    consent: AnalytikaConsent.unknown,
  );
}
