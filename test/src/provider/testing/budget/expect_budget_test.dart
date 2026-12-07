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

import 'package:fiber_app/testing.dart';
import 'package:flutter/material.dart';

import '../../../../provider/support/testing/cart_app.dart';
import '../../../../provider/support/testing/cart_vm.dart';
import '../../../../provider/support/testing/failure_message.dart';

/// How far the widget builds of two identical runs may differ: they also
/// depend on the focus and hover left in the binding by the previous tree.
const _widgetBuildsSlack = 2;

void main() {
  setUp(resetProviderStats);

  group('expectBudget', () {
    testWidgets('counts builds, select evaluations, frames, notifies', (
      tester,
    ) async {
      // Arrange
      final vm = CartVM();
      await tester.pumpWidget(CartApp(vm: vm));

      // Act
      final report = await expectBudget(
        tester: tester,
        action: () => vm.toggle(0),
        maxBuilds: 1,
        maxSelectEvaluations: 3,
        maxFrames: 1,
        maxNotifies: 1,
      );

      // Assert
      expect(report.builds, 1);
      expect(report.buildsByLabel, {'row 0': 1});
      expect(report.selectEvaluations, 3);
      expect(report.frames, 1);
      expect(report.notifies, 1);
      expect(report.widgetBuilds, greaterThanOrEqualTo(1));
    });

    testWidgets('is deterministic: a tap with its ripple', (tester) async {
      // Arrange
      Future<BudgetReport> tapToggle() async {
        await tester.pumpWidget(CartApp(vm: CartVM()));
        final report = await expectBudget(
          tester: tester,
          action: () => tester.tap(find.text('Toggle')),
        );
        await tester.pumpWidget(const SizedBox());
        return report;
      }

      // Act
      final first = await tapToggle();
      final second = await tapToggle();

      // Assert
      expect(first.builds, 1);
      expect(first.frames, greaterThan(1), reason: 'the ink ripple animates');
      expect(
        [
          second.builds,
          second.selectEvaluations,
          second.frames,
          second.notifies,
        ],
        [first.builds, first.selectEvaluations, first.frames, first.notifies],
      );
      expect(
        second.widgetBuilds,
        closeTo(first.widgetBuilds, _widgetBuildsSlack),
      );
    });

    testWidgets('over budget: fails with the cost and the builds', (
      tester,
    ) async {
      // Arrange
      final vm = CartVM();
      await tester.pumpWidget(CartApp(vm: vm, isSloppy: true));

      // Act
      final message = await failureMessageOf(
        expectBudget(
          tester: tester,
          action: () => vm.toggle(0),
          maxBuilds: 1,
          maxFrames: 1,
          reason: 'toggle',
        ),
      );

      // Assert
      expect(message, startsWith('expectBudget failed (toggle):'));
      expect(message, contains('builds: 3 > 1'));
      expect(message, isNot(contains('frames:  ')));
      expect(message, contains('Cost: builds: 3'));
      expect(message, contains('row 1 x1'));
    });

    testWidgets('an endless animation does not settle', (tester) async {
      // Arrange
      await tester.pumpWidget(
        const MaterialApp(home: CircularProgressIndicator()),
      );

      // Act
      final message = await failureMessageOf(
        expectBudget(tester: tester, action: () {}, frameLimit: 50),
      );

      // Assert
      expect(message, contains('still scheduled after the frame limit'));
      expect(message, contains('50 frames'));
      await tester.pumpWidget(const SizedBox());
    });
  });
}
