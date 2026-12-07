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

import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_app/testing.dart';
import 'package:flutter/material.dart';

import 'counter_provider.dart';
import 'counter_view.dart';

Future<void> _tap({
  required WidgetTester tester,
  required IconData icon,
}) async {
  await tester.tap(find.byIcon(icon));
  await tester.pump();
}

void main() {
  setUp(resetProviderStats);

  testWidgets('a tap on plus shows the new count', (tester) async {
    // Arrange
    await tester.pumpWidget(const MaterialApp(home: CounterView()));

    // Act
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Assert
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('the title counts the seconds the screen is open', (
    tester,
  ) async {
    // Arrange
    await tester.pumpWidget(const MaterialApp(home: CounterView()));

    // Act
    await tester.pump(CounterProvider.tick * 3);

    // Assert
    expect(find.text('Open for 3 s'), findsOneWidget);
  });

  testWidgets('a tap on plus rebuilds the count and not the title', (
    tester,
  ) async {
    // Arrange
    await tester.pumpWidget(const MaterialApp(home: CounterView()));

    // Act
    final builds = await expectRebuilds(
      tester: tester,
      action: () => tester.tap(find.byIcon(Icons.add)),
      exactly: {'count': 1, 'seconds': 0},
    );

    // Assert
    expect(builds['count'], 1);
  });

  testWidgets('closing the screen disposes the view model', (tester) async {
    // Arrange
    await tester.pumpWidget(const MaterialApp(home: CounterView()));
    final counter = tester
        .element(find.byType(Scaffold))
        .read<CounterProvider>();

    // Act
    await tester.pumpWidget(const SizedBox());

    // Assert
    expect(counter.disposed, isTrue);
  });

  testWidgets('a reset rebuilds the count and nothing else', (tester) async {
    // Arrange
    await tester.pumpWidget(const MaterialApp(home: CounterView()));
    await _tap(tester: tester, icon: Icons.add);

    // Act
    final builds = await expectRebuilds(
      tester: tester,
      action: () => tester.tap(find.byIcon(Icons.refresh)),
      exactly: {'count': 1},
      others: 0,
    );

    // Assert
    expect(builds['seconds'], isNull);
  });

  testWidgets('a session on the counter makes no useless notify', (
    tester,
  ) async {
    // Arrange
    await tester.pumpWidget(const MaterialApp(home: CounterView()));

    // Act
    await _tap(tester: tester, icon: Icons.refresh);
    await _tap(tester: tester, icon: Icons.add);
    await _tap(tester: tester, icon: Icons.refresh);
    await _tap(tester: tester, icon: Icons.refresh);

    // Assert
    expect(find.text('0'), findsOneWidget);
    expectNoUselessNotifies();
  });

  testWidgets('the counter keeps its rebuild profile', (tester) async {
    // Arrange
    final steps = [
      RebuildStep(
        name: 'open',
        action: (tester) =>
            tester.pumpWidget(const MaterialApp(home: CounterView())),
      ),
      RebuildStep(
        name: 'tap plus',
        action: (tester) => tester.tap(find.byIcon(Icons.add)),
        budget: const Budget(maxBuilds: 1, maxNotifies: 1),
      ),
      RebuildStep(
        name: 'wait a second',
        action: (tester) => tester.pump(CounterProvider.tick),
      ),
      RebuildStep(
        name: 'reset',
        action: (tester) => tester.tap(find.byIcon(Icons.refresh)),
      ),
    ];

    // Act
    await expectRebuildProfile(tester: tester, name: 'counter', steps: steps);

    // Assert
    expect(find.text('0'), findsOneWidget);
  });

  testWidgets('a tap on plus stays within its budget', (tester) async {
    // Arrange
    await tester.pumpWidget(const MaterialApp(home: CounterView()));

    // Act
    final report = await expectBudget(
      tester: tester,
      action: () => tester.tap(find.byIcon(Icons.add)),
      maxBuilds: 1,
      maxSelectEvaluations: 2,
      maxNotifies: 1,
    );

    // Assert
    expect(report.buildsByLabel['count'], 1);
  });

  testWidgets('the counter survives a monkey', (tester) async {
    // Act
    final report = await monkeyTest(
      tester: tester,
      widget: const MaterialApp(home: CounterView()),
      steps: 200,
      seed: 1,
      checkUselessNotifies: true,
      checkLeaks: true,
    );

    // Assert
    expect(report.log.last, startsWith('unmount'));
  });
}
