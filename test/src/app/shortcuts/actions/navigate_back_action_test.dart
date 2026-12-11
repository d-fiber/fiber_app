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

import 'package:fiber_app/src/app/shortcuts/actions/navigate_back_action.dart';
import 'package:fiber_app/src/app/shortcuts/intents/navigate_back_intent.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/stack_router.dart';

const Key _pageKey = ValueKey<String>('page');

Widget _appOf(StackRouter router) => WidgetsApp.router(routerConfig: router, color: const Color(0xFF000000));

void main() {
  group('NavigateBackAction', () {
    test('is disabled without a context', () {
      // Arrange
      final action = NavigateBackAction();

      // Act
      final isEnabled = action.isEnabled(const NavigateBackIntent());

      // Assert
      expect(isEnabled, isFalse);
    });

    testWidgets('is disabled on the first page', (tester) async {
      // Arrange
      final router = StackRouter(const SizedBox(key: _pageKey));
      await tester.pumpWidget(_appOf(router));

      // Act
      final isEnabled = NavigateBackAction().isEnabled(
        const NavigateBackIntent(),
        tester.element(find.byKey(_pageKey)),
      );

      // Assert
      expect(isEnabled, isFalse);
    });

    testWidgets('closes the page on top', (tester) async {
      // Arrange
      final router = StackRouter(const SizedBox());
      await tester.pumpWidget(_appOf(router));
      router.push(const SizedBox(key: _pageKey));
      await tester.pumpAndSettle();
      final context = tester.element(find.byKey(_pageKey));
      final action = NavigateBackAction();

      // Act
      final isEnabled = action.isEnabled(const NavigateBackIntent(), context);
      final isPopped = await action.invoke(const NavigateBackIntent(), context);
      await tester.pumpAndSettle();

      // Assert
      expect(isEnabled, isTrue);
      expect(isPopped, isTrue);
      expect(router.depth, 1);
    });
  });
}
