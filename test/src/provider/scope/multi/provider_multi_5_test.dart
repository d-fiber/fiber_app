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
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

final class _CountState {
  int value = 0;

  _CountState();
}

abstract base class _Counter extends ProviderNotifier<_CountState> {
  _Counter() : super(_CountState());

  void increment() {
    state.value++;
    notifyListeners();
  }
}

final class _C1 extends _Counter {}

final class _C2 extends _Counter {}

final class _C3 extends _Counter {}

final class _C4 extends _Counter {}

final class _C5 extends _Counter {}

Widget _wrap(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: child);

void main() {
  testWidgets(
    'ProviderMulti5 builds once with every Provider, even when a Provider notifies from the builder',
    (tester) async {
      // Arrange
      final seen = <List<Type>>[];

      // Act
      await tester.pumpWidget(
        _wrap(
          Column(
            children: [
              ProviderMulti5(
                create1: _C1.new,
                create2: _C2.new,
                create3: _C3.new,
                create4: _C4.new,
                create5: _C5.new,
                builder:
                    (
                      context,
                      provider1,
                      provider2,
                      provider3,
                      provider4,
                      provider5,
                    ) {
                      seen.add(
                        [
                          provider1,
                          provider2,
                          provider3,
                          provider4,
                          provider5,
                        ].map((x) => x.runtimeType).toList(),
                      );
                      provider1.increment();
                      return const SizedBox();
                    },
              ),
            ],
          ),
        ),
      );
      await tester.pump();

      // Assert
      expect(seen, [
        [_C1, _C2, _C3, _C4, _C5],
      ]);
    },
  );
}
