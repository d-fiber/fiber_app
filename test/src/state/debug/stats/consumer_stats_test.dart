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
import 'package:flutter/widgets.dart';

final class _CartState {
  final List<bool> selected = [false, false, false];
  String title = 'cart';
}

final class _CartVM extends ProviderNotifier<_CartState> {
  _CartVM() : super(_CartState());

  void toggle(int i) {
    state.selected[i] = !state.selected[i];
    notifyListeners();
  }

  void touch() => notifyListeners();
}

final class _BoxWithoutEquality {
  final int value;

  _BoxWithoutEquality(this.value);

  @override
  String toString() => 'Box($value)';
}

Widget _app(_CartVM vm) {
  return Directionality(
    textDirection: TextDirection.ltr,
    child: Provider.value(
      value: vm,
      builder: (context, provider, child) => Column(
        children: [
          ProviderBuilder<_CartVM>(
            debugLabel: 'cart',
            select: (p) => p.state.selected,
            builder: (p) => Text('${p.state.selected}'),
          ),
          ProviderBuilder<_CartVM>(
            debugLabel: 'title',
            select: (p) => p.state.title,
            builder: (p) => Text(p.state.title),
          ),
        ],
      ),
    ),
  );
}

void main() {
  group('select efficacy hints', () {
    setUp(resetProviderStats);
    tearDown(() {
      ProviderDebug.disable();
      ProviderDebug.reset();
    });

    testWidgets('a select that almost never filters gets a hint', (
      tester,
    ) async {
      // Arrange
      final vm = _CartVM();
      await tester.pumpWidget(_app(vm));

      // Act
      for (var i = 0; i < 25; i++) {
        vm.toggle(0);
        await tester.pump();
      }

      // Assert
      final stats = ProviderDebug.stats;
      final cart = stats.consumers.firstWhere((c) => c.label == 'cart');
      expect(cart.selectEvaluations, 25);
      expect(
        cart.selectChanges,
        25,
        reason: 'the cart select changes at each toggle',
      );
      expect(cart.hints.single, contains('select almost never filters'));
      final title = stats.consumers.firstWhere((c) => c.label == 'title');
      expect(title.hints, isEmpty, reason: 'the title select never changes');
      expect(
        stats.hints.single,
        startsWith('cart: select almost never filters'),
      );
      expect(stats.report(), contains('Hints:\n  cart: select almost never'));
    });

    testWidgets('a select is not judged before 20 evaluations', (tester) async {
      // Arrange
      final vm = _CartVM();
      await tester.pumpWidget(_app(vm));

      // Act
      for (var i = 0; i < 19; i++) {
        vm.toggle(0);
        await tester.pump();
      }

      // Assert
      expect(ProviderDebug.stats.hints, isEmpty);
    });

    testWidgets('a select returning a new object without == gets a hint', (
      tester,
    ) async {
      // Arrange
      final vm = _CartVM();
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Provider.value(
            value: vm,
            builder: (context, provider, child) => Column(
              children: [
                ProviderBuilder<_CartVM>(
                  debugLabel: 'box',
                  select: (p) => _BoxWithoutEquality(p.state.title.length),
                  builder: (p) => Text(p.state.title),
                ),
              ],
            ),
          ),
        ),
      );

      // Act
      for (var i = 0; i < 3; i++) {
        vm.touch();
        await tester.pump();
      }

      // Assert
      final hints = ProviderDebug.stats.hints;
      expect(hints, hasLength(1));
      expect(
        hints[0],
        contains(
          'box: select changed 3 times while printing '
          'the same value (select Box(4) → Box(4) (same text, not ==))',
        ),
      );
      expect(ProviderDebug.toJson()['hints'], hasLength(1));
    });
  });
}
