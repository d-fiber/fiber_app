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
import 'package:provider_devtools_example/counter_page.dart';

ConsumerStats _consumer(String label) =>
    ProviderDebug.stats.consumers.singleWhere((c) => c.label == label);

NotifierStats _counter() => ProviderDebug.stats.notifiers.singleWhere(
  (n) => n.type == 'CounterViewModel',
);

void main() {
  setUp(resetProviderStats);

  testWidgets('a tap on plus rebuilds the count and skips the name', (
    tester,
  ) async {
    // Arrange
    await tester.pumpWidget(const MaterialApp(home: CounterPage()));

    // Act
    await expectRebuilds(
      tester: tester,
      action: () => tester.tap(find.byTooltip('Add')),
      exactly: {'count': 1, 'name': 0},
    );

    // Assert
    expect(_consumer('name').skippedNotifies, 1);
    expectNoUselessNotifies();
  });

  testWidgets('refresh is a useless notify from CounterViewModel.refresh', (
    tester,
  ) async {
    // Arrange
    await tester.pumpWidget(const MaterialApp(home: CounterPage()));

    // Act
    await tester.tap(find.byTooltip('Refresh'));
    await tester.pump();

    // Assert
    final counter = _counter();
    expect(counter.uselessNotifies, 1);
    expect(
      counter.uselessSites.single.origin,
      startsWith('CounterViewModel.refresh'),
    );
  });

  testWidgets('both builders point to the counter in the graph', (
    tester,
  ) async {
    // Act
    await tester.pumpWidget(const MaterialApp(home: CounterPage()));

    // Assert
    final counter = _counter();
    expect(_consumer('name').notifierId, counter.id);
    expect(_consumer('count').notifierId, counter.id);
  });
}
