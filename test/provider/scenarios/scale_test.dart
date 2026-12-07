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
import 'package:fiber_app/src/provider/notifier/lifecycle/notifier_lifecycle_listener.dart';
import 'package:fiber_app/testing.dart';
import 'package:flutter/widgets.dart';

const _maxRebuildLogEntries = 500;

final class _CountState {
  int value = 0;
}

final class _Counter extends ProviderNotifier<_CountState> {
  _Counter() : super(_CountState());

  bool get debugHasListeners => hasListeners;

  void increment() {
    state.value++;
    notifyListeners();
  }
}

Widget _wrap(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: child);

Widget _shown({required _Counter counter, required Widget child}) =>
    Provider<_Counter>.value(
      value: counter,
      builder: (context, provider, _) => child,
    );

/// [depth] builders nested in each other, each counting its builds in
/// [builds] at its own depth.
Widget _nested({required int depth, required List<int> builds, int level = 0}) {
  if (level == depth) return const SizedBox();
  return ProviderBuilder<_Counter>(
    select: (p) => p.state.value,
    builder: (p) {
      builds[level]++;
      return _nested(depth: depth, builds: builds, level: level + 1);
    },
  );
}

void main() {
  testWidgets(
    'a thousand screens are all disposed when they leave, with no listener left',
    (tester) async {
      // Arrange
      final created = <_Counter>[];
      final disposed = <ProviderNotifier<Object?>>{};
      final removeLifecycleListener = debugAddNotifierLifecycleListener((
        notifier,
        isCreated,
      ) {
        if (!isCreated) disposed.add(notifier);
      });
      addTearDown(removeLifecycleListener);
      await tester.pumpWidget(
        _wrap(
          Column(
            children: [
              for (var i = 0; i < 1000; i++)
                Provider<_Counter>(
                  create: (_) {
                    final counter = _Counter();
                    created.add(counter);
                    return counter;
                  },
                  builder: (context, provider, child) =>
                      ProviderBuilder<_Counter>(
                        select: (p) => p.state.value,
                        builder: (p) => const SizedBox(),
                      ),
                ),
            ],
          ),
        ),
      );

      // Act
      await tester.pumpWidget(const SizedBox());

      // Assert
      expect(created, hasLength(1000));
      expect(disposed, hasLength(1000));
      expect(created.where((counter) => counter.debugHasListeners), isEmpty);
    },
  );

  testWidgets(
    'two thousand builders: a notify runs each select at most twice and builds only what changed',
    (tester) async {
      // Arrange
      final counter = _Counter();
      var selects = 0;
      var builds = 0;
      await tester.pumpWidget(
        _wrap(
          _shown(
            counter: counter,
            child: Column(
              children: [
                for (var i = 0; i < 2000; i++)
                  ProviderBuilder<_Counter>(
                    select: (p) {
                      selects++;
                      return p.state.value ~/ 2;
                    },
                    builder: (p) {
                      builds++;
                      return const SizedBox();
                    },
                  ),
              ],
            ),
          ),
        ),
      );
      selects = 0;
      builds = 0;

      // Act
      counter.increment();
      await tester.pump();

      // Assert
      expect(selects, 2000, reason: '1 ~/ 2 is still 0: one check each');
      expect(builds, 0);

      // Act
      selects = 0;
      counter.increment();
      await tester.pump();

      // Assert
      expect(selects, 4000, reason: 'one check, then one read by the build');
      expect(builds, 2000);

      // Act
      await tester.pumpWidget(const SizedBox());

      // Assert
      expect(counter.debugHasListeners, isFalse);
    },
  );

  testWidgets('two hundred nested builders each build once per change', (
    tester,
  ) async {
    // Arrange
    const depth = 200;
    final counter = _Counter();
    final builds = List<int>.filled(depth, 0);
    await tester.pumpWidget(
      _wrap(
        _shown(
          counter: counter,
          child: _nested(depth: depth, builds: builds),
        ),
      ),
    );
    builds.fillRange(0, depth, 0);

    // Act
    counter.increment();
    await tester.pump();

    // Assert
    expect(builds.where((count) => count != 1), isEmpty);
  });

  testWidgets(
    'a long session of notifies builds once per frame and keeps the debug log bounded',
    (tester) async {
      // Arrange
      resetProviderStats();
      addTearDown(() {
        ProviderDebug.disable();
        ProviderDebug.reset();
      });
      final counter = _Counter();
      var builds = 0;
      await tester.pumpWidget(
        _wrap(
          _shown(
            counter: counter,
            child: ProviderBuilder<_Counter>(
              select: (p) => p.state.value,
              builder: (p) {
                builds++;
                return Text('${p.state.value}');
              },
            ),
          ),
        ),
      );
      builds = 0;

      // Act
      for (var frame = 0; frame < 2000; frame++) {
        counter
          ..increment()
          ..increment();
        await tester.pump();
      }

      // Assert
      expect(builds, 2000);
      expect(find.text('4000'), findsOneWidget);
      expect(ProviderDebug.rebuildLog.length, _maxRebuildLogEntries);
      expect(ProviderDebug.statsFor(counter)?.uselessNotifies, 0);
    },
  );
}
