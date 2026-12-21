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

final class _Follower extends ProviderNotifier<_CountState> {
  final _C1 leader;

  _Follower(this.leader) : super(_CountState()) {
    leader.addListener(_follow);
  }

  void _follow() {
    state.value = leader.state.value * 10;
    notifyListeners();
  }

  @override
  void dispose() {
    leader.removeListener(_follow);
    super.dispose();
  }
}

Widget _wrap(Widget child) => Directionality(textDirection: TextDirection.ltr, child: child);

Widget _counterView({required String name, required _Counter counter, required List<int> builds, required int i}) =>
    counter.watch(
      select: (s) => s.value,
      builder: (value) {
        builds[i]++;
        return Text('$name $value');
      },
    );

void main() {
  testWidgets('ProviderMulti2.withContext lets the second notifier read the first one and follow it', (tester) async {
    // Arrange
    late _C1 first;
    late _Follower second;
    await tester.pumpWidget(
      _wrap(
        ProviderMulti2.withContext(
          create1: (_) => _C1(),
          create2: (context) => _Follower(context.read<_C1>()),
          builder: (context, provider1, provider2) {
            first = provider1;
            second = provider2;
            return const SizedBox.shrink();
          },
        ),
      ),
    );

    // Act
    first.increment();

    // Assert
    expect(identical(second.leader, first), isTrue);
    expect(second.state.value, 10);
  });

  testWidgets('ProviderMulti2 infers the types from create1 and create2 and builds its builder once', (tester) async {
    // Arrange
    var screenBuilds = 0;
    late _C1 first;
    late _C2 second;
    final builds = [0, 0];
    await tester.pumpWidget(
      _wrap(
        ProviderMulti2(
          create1: _C1.new,
          create2: _C2.new,
          builder: (context, provider1, provider2) {
            screenBuilds++;
            first = provider1;
            second = provider2;
            return Column(
              children: [
                _counterView(name: 'a', counter: provider1, builds: builds, i: 0),
                _counterView(name: 'b', counter: provider2, builds: builds, i: 1),
              ],
            );
          },
        ),
      ),
    );

    // Assert
    expect(first, isA<_C1>());
    expect(second, isA<_C2>());

    // Act
    second.increment();
    await tester.pump();

    // Assert
    expect(find.text('b 1'), findsOneWidget);
    expect(screenBuilds, 1);
    expect(builds, [1, 2]);
  });

  testWidgets('two notifiers of the same type are rejected', (tester) async {
    // Act
    await tester.pumpWidget(
      _wrap(
        ProviderMulti2(
          create1: _C1.new,
          create2: _C1.new,
          builder: (context, provider1, provider2) => const SizedBox(),
        ),
      ),
    );

    // Assert
    expect(
      tester.takeException(),
      isA<AssertionError>().having((e) => e.message, 'message', contains('each Provider must have its own type')),
    );
  });
}
