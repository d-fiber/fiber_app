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
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final class _S {
  int a = 0;
  int b = 0;
}

final class _P extends ProviderNotifier<_S> {
  int listeners = 0;

  _P() : super(_S());

  @override
  void addListener(VoidCallback listener) {
    super.addListener(listener);
    listeners++;
  }

  @override
  void removeListener(VoidCallback listener) {
    super.removeListener(listener);
    listeners--;
  }

  void setA(int v) {
    state.a = v;
    notifyListeners();
  }

  void notify() => notifyListeners();
}

final class _Q extends ProviderNotifier<int> {
  _Q() : super(0);

  void notify() => notifyListeners();
}

Widget _wrap(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: child);

Widget _rowsSelectingA({
  required int count,
  required List<int> selects,
  required List<int> builds,
  bool updateWhenHidden = false,
}) {
  return Wrap(
    children: [
      for (var i = 0; i < count; i++)
        ProviderBuilder<_P>(
          updateWhenHidden: updateWhenHidden,
          select: (p) {
            selects[i]++;
            return p.state.a;
          },
          builder: (p) {
            builds[i]++;
            return Text('$i:${p.state.a}');
          },
        ),
    ],
  );
}

void main() {
  testWidgets('a useless notify schedules no frame', (tester) async {
    // Arrange
    late _P vm;
    final selects = List.filled(50, 0);
    final builds = List.filled(50, 0);
    await tester.pumpWidget(
      _wrap(
        Provider<_P>(
          create: (_) => vm = _P(),
          builder: (context, provider, child) =>
              _rowsSelectingA(count: 50, selects: selects, builds: builds),
        ),
      ),
    );

    // Assert
    expect(tester.binding.hasScheduledFrame, isFalse);

    // Act
    vm.notify();

    // Assert
    expect(tester.binding.hasScheduledFrame, isFalse);
    expect(
      selects,
      everyElement(1 + 1),
      reason: 'each select ran in the build, then once right away',
    );
    expect(builds, everyElement(1));

    // Act
    vm.setA(1);

    // Assert
    expect(tester.binding.hasScheduledFrame, isTrue);

    // Act
    await tester.pump();

    // Assert
    expect(find.text('0:1'), findsOneWidget);
    expect(builds, everyElement(2));
  });

  testWidgets('a useless notify schedules no frame with ProviderMulti2', (
    tester,
  ) async {
    // Arrange
    late _P vm;
    late _Q q;
    await tester.pumpWidget(
      _wrap(
        ProviderMulti2(
          create1: () => vm = _P(),
          create2: () => q = _Q(),
          builder: (context, provider1, provider2) => Column(
            children: [
              ProviderBuilder<_P>(
                select: (p) => p.state.a,
                builder: (p) => Text('a ${p.state.a}'),
              ),
              ProviderBuilder<_Q>(
                select: (q) => q.state,
                builder: (q) => Text('q ${q.state}'),
              ),
            ],
          ),
        ),
      ),
    );

    // Act
    vm.notify();
    q.notify();

    // Assert
    expect(tester.binding.hasScheduledFrame, isFalse);
  });

  testWidgets(
    'one listener per notifier, whatever the number of builders, nested builders and Provider.value',
    (tester) async {
      // Arrange
      late _P vm;
      final selects = List.filled(20, 0);
      final builds = List.filled(20, 0);

      // Act
      await tester.pumpWidget(
        _wrap(
          Provider<_P>(
            create: (_) => vm = _P(),
            builder: (context, provider, child) => Column(
              children: [
                _rowsSelectingA(count: 20, selects: selects, builds: builds),
                ProviderBuilder<_P>(
                  builder: (p) => Provider<_P>.value(
                    value: p,
                    builder: (context, provider, child) => ProviderBuilder<_P>(
                      select: (p) => p.state.b,
                      builder: (p) => Text('b ${p.state.b}'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );

      // Assert
      expect(vm.listeners, 1);

      // Act
      await tester.pumpWidget(const SizedBox());

      // Assert
      expect(vm.listeners, 0);
      expect(vm.disposed, isTrue);
    },
  );

  testWidgets('100 notifies in a synchronous burst: each select runs at most '
      'twice, each builder builds once', (tester) async {
    // Arrange
    late _P vm;
    final selects = List.filled(30, 0);
    final builds = List.filled(30, 0);
    await tester.pumpWidget(
      _wrap(
        Provider<_P>(
          create: (_) => vm = _P(),
          builder: (context, provider, child) =>
              _rowsSelectingA(count: 30, selects: selects, builds: builds),
        ),
      ),
    );
    selects.fillRange(0, 30, 0);
    builds.fillRange(0, 30, 0);

    // Act
    for (var i = 0; i < 99; i++) {
      vm.notify();
    }
    vm.setA(1);
    await tester.pump();

    // Assert
    expect(
      selects,
      everyElement(2 + 1),
      reason:
          'the first notify is evaluated right away, the 99 others together '
          'at the start of the next frame, then the build',
    );
    expect(builds, everyElement(1));
    expect(find.text('0:1'), findsOneWidget);

    // Arrange
    selects.fillRange(0, 30, 0);
    builds.fillRange(0, 30, 0);
    tester.binding.scheduleFrame();

    // Act
    for (var i = 0; i < 100; i++) {
      vm.notify();
    }
    await tester.pump();

    // Assert
    expect(
      selects,
      everyElement(1),
      reason:
          'a frame is already scheduled: all the notifies are evaluated once',
    );
    expect(builds, everyElement(0));
  });

  testWidgets('the selects read the state after the whole burst', (
    tester,
  ) async {
    // Arrange
    late _P vm;
    final seen = <int>[];
    await tester.pumpWidget(
      _wrap(
        Provider<_P>(
          create: (_) => vm = _P(),
          builder: (context, provider, child) => ProviderBuilder<_P>(
            select: (p) {
              seen.add(p.state.a);
              return p.state.a;
            },
            builder: (p) => Text('${p.state.a}'),
          ),
        ),
      ),
    );
    seen.clear();
    tester.binding.scheduleFrame();

    // Act
    vm
      ..setA(1)
      ..setA(2)
      ..setA(0);
    await tester.pump();

    // Assert
    expect(seen, [0], reason: 'back to the built value: nothing to rebuild');
    expect(find.text('0'), findsOneWidget);
  });

  testWidgets('a screen under an opaque route is not evaluated, and is '
      'updated when shown again', (tester) async {
    // Arrange
    late _P vm;
    final selects = List.filled(10, 0);
    final builds = List.filled(10, 0);
    await tester.pumpWidget(
      MaterialApp(
        home: Provider<_P>(
          create: (_) => vm = _P(),
          builder: (context, provider, child) =>
              _rowsSelectingA(count: 10, selects: selects, builds: builds),
        ),
      ),
    );
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.push(
      MaterialPageRoute<void>(builder: (_) => const Text('second')),
    );
    await tester.pumpAndSettle();
    selects.fillRange(0, 10, 0);
    builds.fillRange(0, 10, 0);

    // Act
    for (var i = 1; i <= 5; i++) {
      vm.setA(i);
      await tester.pump();
    }

    // Assert
    expect(selects, everyElement(0));
    expect(builds, everyElement(0));

    // Act
    navigator.pop();
    await tester.pump();

    // Assert
    expect(find.text('0:5'), findsOneWidget);
    expect(
      selects,
      everyElement(1 + 1),
      reason: 'evaluated once when shown, then the build',
    );
    expect(
      builds,
      everyElement(1),
      reason: 'rebuilt once with the current value',
    );
    await tester.pumpAndSettle();
  });

  testWidgets(
    'TickerMode toggled in place: the builders are deferred, then updated',
    (tester) async {
      // Arrange
      late _P vm;
      final selects = List.filled(3, 0);
      final builds = List.filled(3, 0);
      final eager = [0];
      var enabled = true;
      late StateSetter setOuter;
      final content = _rowsSelectingA(
        count: 3,
        selects: selects,
        builds: builds,
      );
      await tester.pumpWidget(
        _wrap(
          Provider<_P>(
            create: (_) => vm = _P(),
            builder: (context, provider, child) => Column(
              children: [
                StatefulBuilder(
                  builder: (context, setState) {
                    setOuter = setState;
                    return TickerMode(enabled: enabled, child: content);
                  },
                ),
                TickerMode(
                  enabled: false,
                  child: ProviderBuilder<_P>(
                    updateWhenHidden: true,
                    select: (p) => p.state.a,
                    builder: (p) {
                      eager[0]++;
                      return Text('eager ${p.state.a}');
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      );
      setOuter(() => enabled = false);
      await tester.pump();
      selects.fillRange(0, 3, 0);

      // Act
      vm.setA(1);
      await tester.pump();
      vm.setA(2);
      await tester.pump();

      // Assert
      expect(selects, everyElement(0));
      expect(find.text('0:0'), findsOneWidget, reason: 'stale while hidden');
      expect(
        find.text('eager 2'),
        findsOneWidget,
        reason: 'updateWhenHidden: true updates while hidden',
      );
      expect(eager[0], 3);

      // Act
      vm.setA(0);
      builds.fillRange(0, 3, 0);
      setOuter(() => enabled = true);
      await tester.pump();

      // Assert
      expect(selects, everyElement(1));
      expect(
        builds,
        everyElement(0),
        reason: 'same value as before hiding: shown without a rebuild',
      );

      // Act
      setOuter(() => enabled = false);
      await tester.pump();
      vm.setA(3);
      setOuter(() => enabled = true);
      await tester.pump();

      // Assert
      expect(find.text('0:3'), findsOneWidget);
      expect(builds, everyElement(1));
    },
  );

  testWidgets('switching from select to no select and back', (tester) async {
    // Arrange
    late _P vm;
    var builds = 0;
    var withSelect = true;
    late StateSetter setOuter;
    await tester.pumpWidget(
      _wrap(
        Provider<_P>(
          create: (_) => vm = _P(),
          builder: (context, provider, child) => StatefulBuilder(
            builder: (context, setState) {
              setOuter = setState;
              return ProviderBuilder<_P>(
                select: withSelect ? (p) => p.state.a : null,
                builder: (p) {
                  builds++;
                  return Text('${p.state.a}');
                },
              );
            },
          ),
        ),
      ),
    );
    setOuter(() => withSelect = false);
    await tester.pump();
    builds = 0;

    // Act
    vm.notify();
    await tester.pump();

    // Assert
    expect(builds, 1, reason: 'no select: rebuilds on every notify');

    // Arrange
    setOuter(() => withSelect = true);
    await tester.pump();
    builds = 0;

    // Act
    vm.notify();
    await tester.pump();

    // Assert
    expect(builds, 0, reason: 'back to select: not subscribed to everything');
    expect(tester.binding.hasScheduledFrame, isFalse);
    expect(vm.listeners, 1);
  });

  testWidgets('a nested builder not rebuilt by its parent is still updated', (
    tester,
  ) async {
    // Arrange
    late _P vm;
    var inner = 0;
    var outer = 0;
    final nested = ProviderBuilder<_P>(
      select: (p) => p.state.b,
      builder: (p) {
        inner++;
        return Text('b ${p.state.b}');
      },
    );
    await tester.pumpWidget(
      _wrap(
        Provider<_P>(
          create: (_) => vm = _P(),
          builder: (context, provider, child) => ProviderBuilder<_P>(
            select: (p) => p.state.a,
            builder: (p) {
              outer++;
              return Column(children: [Text('a ${p.state.a}'), nested]);
            },
          ),
        ),
      ),
    );

    // Act
    vm.state
      ..a = 1
      ..b = 1;
    vm.notify();
    await tester.pump();

    // Assert
    expect(find.text('a 1'), findsOneWidget);
    expect(find.text('b 1'), findsOneWidget);
    expect(
      [outer, inner],
      [2, 2],
      reason:
          'both change: the parent rebuilds and returns the same child '
          'instance, which is updated too',
    );

    // Act
    vm.setA(2);
    await tester.pump();

    // Assert
    expect(find.text('a 2'), findsOneWidget);
    expect(
      [outer, inner],
      [3, 2],
      reason: "only the parent's value changes: the child keeps its widget",
    );
  });
}
