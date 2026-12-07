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

/// The database of the scenario running, kept so that a scenario reads
/// the rows as they are on the disk, without the flush of a read through
/// `Analytika`.
late Database scenarioDatabase;

/// Runs [body] as a widget test with the analytics recording to a
/// database in memory, with [consent] and [options], reading nothing from
/// the device, and their capture finding the rage taps as [rageTaps] says,
/// or stopped when [capture] is `false`.
///
/// The analytics are initialized and disposed in the fake time of the
/// test, so that `tester.pump` moves their clocks.
@isTest
void testScenario({
  required String description,
  required Future<void> Function(WidgetTester tester) body,
  AnalytikaConsent consent = AnalytikaConsent.granted,
  AnalytikaOptions options = const AnalytikaOptions(),
  RageTapOptions rageTaps = const RageTapOptions(),
  bool capture = true,
}) {
  testWidgets(description, (tester) async {
    scenarioDatabase = sqlite3.openInMemory();
    await startAnalytikaForTest(options: options, database: scenarioDatabase);
    AnalytikaCapture.configure(rageTaps: rageTaps);
    if (capture) {
      AnalytikaCapture.start();
    }
    if (consent != AnalytikaConsent.unknown) {
      Analytika.consent.set(consent);
    }
    try {
      await body(tester);
    } finally {
      AnalytikaCapture.stop();
      AnalytikaCapture.configure();
      await Analytika.dispose();
    }
  });
}

/// The rows of [table] as they are in the database, without a flush.
List<Map<String, Object?>> rawRows(String table) => [
  for (final row in scenarioDatabase.select('SELECT * FROM $table'))
    {for (final column in row.keys) column: row[column]},
];

/// The interactions of the latest session.
List<AnalytikaInteraction> latestInteractions() => Analytika.interactions
    .ofSession(Analytika.sessions.all.value.first.id)
    .value;

/// The taps of the latest session.
List<TapInteraction> latestTaps() =>
    latestInteractions().whereType<TapInteraction>().toList();

/// The rage taps of the latest session.
List<RageTapInteraction> latestRageTaps() =>
    latestInteractions().whereType<RageTapInteraction>().toList();

/// The visits of the latest session.
List<ScreenVisit> latestVisits() =>
    Analytika.screens.visits(Analytika.sessions.all.value.first.id).value;

/// [home] in a plain app with an observer on its navigator and no widget
/// of the analytics around it.
Widget scenarioApp(Widget home) =>
    MaterialApp(home: home, navigatorObservers: [AnalytikaNavigatorObserver()]);

/// Puts the app in the background as a phone does.
void goToBackground(WidgetTester tester) => tester.binding
  ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
  ..handleAppLifecycleStateChanged(AppLifecycleState.hidden)
  ..handleAppLifecycleStateChanged(AppLifecycleState.paused);

/// Brings the app back from the background as a phone does.
void comeBack(WidgetTester tester) => tester.binding
  ..handleAppLifecycleStateChanged(AppLifecycleState.hidden)
  ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
  ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);

/// Taps at [position] and lets [after] pass on the fake clock.
Future<void> tapAndWait({
  required WidgetTester tester,
  required Offset position,
  Duration after = Duration.zero,
}) async {
  await tester.tapAt(position);
  await tester.pump(after);
}
