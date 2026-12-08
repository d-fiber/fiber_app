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

import '../../../../provider/support/test_watch.dart';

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

final class _C6 extends _Counter {}

Widget _wrap(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: child);

Widget _counterView({
  required String name,
  required _Counter counter,
  required List<int> builds,
  required int i,
}) => counter.watch(
  select: (s) => s.value,
  builder: (value) {
    builds[i]++;
    return Text('$name $value');
  },
);

void main() {
  testWidgets('ProviderMulti6: each Provider is passed, read and disposed', (
    tester,
  ) async {
    // Arrange
    var screenBuilds = 0;
    final builds = List.filled(6, 0);
    late List<_Counter> notifiers;
    late BuildContext screenContext;
    await tester.pumpWidget(
      _wrap(
        ProviderMulti6(
          create1: _C1.new,
          create2: _C2.new,
          create3: _C3.new,
          create4: _C4.new,
          create5: _C5.new,
          create6: _C6.new,
          builder:
              (
                context,
                provider1,
                provider2,
                provider3,
                provider4,
                provider5,
                provider6,
              ) {
                screenBuilds++;
                notifiers = [
                  provider1,
                  provider2,
                  provider3,
                  provider4,
                  provider5,
                  provider6,
                ];
                screenContext = context;
                return Column(
                  children: [
                    for (var i = 0; i < 6; i++)
                      _counterView(
                        name: 'c${i + 1}',
                        counter: notifiers[i],
                        builds: builds,
                        i: i,
                      ),
                  ],
                );
              },
        ),
      ),
    );

    // Assert
    expect(notifiers.map((p) => p.runtimeType), [_C1, _C2, _C3, _C4, _C5, _C6]);
    expect(
      screenContext.read<_C4>(),
      same(notifiers[3]),
      reason: 'the same instances are reachable lower in the tree',
    );

    // Act
    for (final i in [0, 2, 5]) {
      notifiers[i].increment();
    }
    await tester.pump();

    // Assert
    expect(find.text('c1 1'), findsOneWidget);
    expect(find.text('c3 1'), findsOneWidget);
    expect(find.text('c6 1'), findsOneWidget);
    expect(find.text('c2 0'), findsOneWidget);
    expect(screenBuilds, 1);
    expect(builds, [2, 1, 2, 1, 1, 2]);

    // Act
    await tester.pumpWidget(const SizedBox());

    // Assert
    expect(notifiers.every((p) => p.disposed), isTrue);
  });
}
