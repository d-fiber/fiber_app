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

/// A notifier that records its hooks in the shared [events], under [name].
abstract base class _Hooked extends ProviderNotifier<_CountState> {
  final List<String> events;
  final String name;

  _Hooked({required this.events, required this.name}) : super(_CountState());

  @override
  void initState(BuildContext context) => events.add('$name initState');

  @override
  void lifeCycle({
    required BuildContext context,
    required AppLifecycleState lifecycle,
  }) => events.add('$name ${lifecycle.name}');
}

final class _H1 extends _Hooked {
  _H1(List<String> events) : super(events: events, name: 'h1');
}

final class _H2 extends _Hooked {
  _H2(List<String> events) : super(events: events, name: 'h2');
}

final class _H3 extends _Hooked {
  _H3(List<String> events) : super(events: events, name: 'h3');
}

Widget _wrap(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: child);

void main() {
  testWidgets('ProviderMulti3 builds once with every provider', (tester) async {
    // Arrange
    final seen = <List<Type>>[];

    // Act
    await tester.pumpWidget(
      _wrap(
        Column(
          children: [
            ProviderMulti3(
              create1: _C1.new,
              create2: _C2.new,
              create3: _C3.new,
              builder: (context, provider1, provider2, provider3) {
                seen.add([
                  provider1.runtimeType,
                  provider2.runtimeType,
                  provider3.runtimeType,
                ]);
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
      [_C1, _C2, _C3],
    ]);
  });

  testWidgets(
    'ProviderMulti3 calls initState and lifeCycle on each notifier, until unmounted',
    (tester) async {
      // Arrange
      addTearDown(
        () => tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        ),
      );
      final events = <String>[];
      await tester.pumpWidget(
        _wrap(
          ProviderMulti3(
            create1: () => _H1(events),
            create2: () => _H2(events),
            create3: () => _H3(events),
            builder: (context, provider1, provider2, provider3) {
              events.add('build');
              return const SizedBox();
            },
          ),
        ),
      );

      // Act
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await tester.pumpWidget(const SizedBox());
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);

      // Assert
      expect(events, [
        'h1 initState',
        'h2 initState',
        'h3 initState',
        'build',
        'h1 inactive',
        'h2 inactive',
        'h3 inactive',
      ]);
    },
  );
}
