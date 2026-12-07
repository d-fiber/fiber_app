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
import 'package:flutter/material.dart';

import '../../../../provider/support/testing/failure_message.dart';

/// The weights that open the shop, tap Refresh and go back: enough to reach
/// the planted notify after dispose of [_ShopVM.refresh].
const _refreshAndBack = MonkeyWeights(
  longPress: 0,
  scroll: 0,
  enterText: 0,
  back: 3,
  pump: 1,
);

/// The `Open shop` button and the `Refresh` button.
Finder _openShopOrRefresh() => find.byWidgetPredicate(
  (w) =>
      w.key == const Key('refresh') ||
      w is ElevatedButton &&
          w.child is Text &&
          (w.child as Text?)?.data == 'Open shop',
);

/// Unmounts the screen after a failure and lets its timers run.
Future<void> _cleanUp(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 2));
}

void main() {
  setUp(resetProviderStats);

  testWidgets('a correct screen survives 300 actions', (tester) async {
    // Act
    final report = await monkeyTest(
      tester: tester,
      widget: const _ShopApp(_ShopVM.new),
      seed: 1,
    );

    // Assert
    expect(report.seed, 1);
    expect(report.log, hasLength(301), reason: '300 actions and the unmount');
    expect(report.log.where((l) => l.contains(' tap ')), isNotEmpty);
    expect(report.log.where((l) => l.contains(' back ')), isNotEmpty);
    expect(report.log.where((l) => l.contains(' enter ')), isNotEmpty);
    expect(report.log.where((l) => l.contains(' drag ')), isNotEmpty);
    expect(report.log.where((l) => l.contains(' pump ')), isNotEmpty);
    expect(report.log.last, startsWith('unmount'));
  });

  testWidgets('same seed, same actions', (tester) async {
    // Act
    final a = await monkeyTest(
      tester: tester,
      widget: const _ShopApp(_ShopVM.new),
      steps: 150,
      seed: 5,
    );
    final b = await monkeyTest(
      tester: tester,
      widget: const _ShopApp(_ShopVM.new),
      steps: 150,
      seed: 5,
    );
    final c = await monkeyTest(
      tester: tester,
      widget: const _ShopApp(_ShopVM.new),
      steps: 150,
      seed: 6,
    );

    // Assert
    expect(a.log, b.log);
    expect(a.log, isNot(c.log));
  });

  testWidgets('catches a planted exception, with the action log', (
    tester,
  ) async {
    // Act
    final message = await failureMessageOf(
      monkeyTest(
        tester: tester,
        widget: _ShopApp(() => _ShopVM(boomAt: 2)),
        seed: 1,
        steps: 500,
      ),
    );

    // Assert
    expect(message, startsWith('monkeyTest failed at step '));
    expect(message, contains('(seed: 1)'));
    expect(message, contains('boom #2'));
    expect(message, contains('tap ElevatedButton "Boom"'));
    expect(message, contains('Actions (re-run with seed: 1 to reproduce):'));
    await _cleanUp(tester);
  });

  testWidgets('exclude: the planted exception is never reached', (
    tester,
  ) async {
    // Act
    final report = await monkeyTest(
      tester: tester,
      widget: _ShopApp(() => _ShopVM(boomAt: 1)),
      seed: 1,
      exclude: [find.text('Boom')],
    );

    // Assert
    expect(report.log.where((l) => l.contains('"Boom"')), isEmpty);
  });

  testWidgets('catches a planted notify after dispose', (tester) async {
    // Act
    final message = await failureMessageOf(
      monkeyTest(
        tester: tester,
        widget: _ShopApp(() => _ShopVM(isRefreshLate: true)),
        seed: 3,
        steps: 60,
        only: _openShopOrRefresh(),
        weights: _refreshAndBack,
      ),
    );

    // Assert
    expect(
      message,
      contains('ShopVM.notifyListeners() was called after dispose'),
    );
    expect(message, contains('(seed: 3)'));
    expect(message, contains('back (Navigator.maybePop)'));
    expect(message, contains('tap ElevatedButton'));
    await _cleanUp(tester);
  });

  for (final run in [1, 2]) {
    testWidgets('catches a notify after dispose already warned about by '
        'provider on that line (run $run)', (tester) async {
      // Act
      final message = await failureMessageOf(
        monkeyTest(
          tester: tester,
          widget: _ShopApp(() => _ShopVM(isRefreshLate: true)),
          seed: 3,
          steps: 60,
          only: _openShopOrRefresh(),
          weights: _refreshAndBack,
        ),
      );

      // Assert
      expect(
        message,
        contains('ShopVM.notifyListeners() was called after dispose'),
      );
      expect(message, contains('monkey_test_test.dart'));
      await _cleanUp(tester);
    });
  }

  testWidgets('checkLeaks: a notifier never disposed', (tester) async {
    // Act
    final message = await failureMessageOf(
      monkeyTest(
        tester: tester,
        widget: _ShopApp(() => _ShopVM(isLeakingBasket: true)),
        seed: 1,
        steps: 40,
        checkLeaks: true,
      ),
    );

    // Assert
    expect(message, startsWith('monkeyTest failed at unmount (seed: 1)'));
    expect(message, contains('Leaks (checkLeaks):'));
    expect(message, contains('BasketVM#'));
    expect(message, contains('was created and never disposed'));
    expect(message, isNot(contains('ShopVM#')));
    await _cleanUp(tester);
  });

  testWidgets('checkLeaks: a correct screen passes', (tester) async {
    // Act
    final report = await monkeyTest(
      tester: tester,
      widget: const _ShopApp(_ShopVM.new),
      seed: 1,
      steps: 40,
      checkLeaks: true,
    );

    // Assert
    expect(report.seed, 1);
  });

  testWidgets('checkLeaks is off by default', (tester) async {
    // Act
    final report = await monkeyTest(
      tester: tester,
      widget: _ShopApp(() => _ShopVM(isLeakingBasket: true)),
      seed: 1,
      steps: 40,
    );

    // Assert
    expect(report.seed, 1);
  });

  testWidgets('checkLeaks without unmount: only disposed notifiers', (
    tester,
  ) async {
    // Act
    final report = await monkeyTest(
      tester: tester,
      widget: _ShopApp(() => _ShopVM(isLeakingBasket: true)),
      seed: 1,
      steps: 40,
      checkLeaks: true,
      unmountAtEnd: false,
    );

    // Assert
    expect(report.seed, 1);
    await _cleanUp(tester);
  });

  testWidgets('checkUselessNotifies catches a useless notify', (tester) async {
    // Act
    final message = await failureMessageOf(
      monkeyTest(
        tester: tester,
        widget: const _ShopApp(_ShopVM.new),
        seed: 2,
        checkUselessNotifies: true,
        weights: const MonkeyWeights(enterText: 0),
      ),
    );

    // Assert
    expect(message, contains('Useless notifyListeners()'));
    expect(message, contains('touch'));
    await _cleanUp(tester);
  });

  testWidgets('a throwing build is caught', (tester) async {
    // Act
    final message = await failureMessageOf(
      monkeyTest(
        tester: tester,
        widget: Builder(builder: (_) => throw StateError('bad build')),
        seed: 1,
        steps: 3,
      ),
    );

    // Assert
    expect(message, startsWith('monkeyTest failed at pumpWidget (seed: 1)'));
    expect(message, contains('bad build'));
    await _cleanUp(tester);
  });
}

final class _ShopState {
  final List<String> items = [];
  String name = '';
  int refreshes = 0;
}

/// A notifier owned by [_ShopVM].
final class _BasketVM extends ProviderNotifier<List<String>> {
  _BasketVM() : super([]);
}

/// A shop with three planted bugs, each off by default.
final class _ShopVM extends ProviderNotifier<_ShopState> {
  /// Planted exception: [boom] throws once it was called this many times.
  final int? boomAt;

  /// Planted notify after dispose: [refresh] notifies 1 s later without
  /// checking `disposed`.
  final bool isRefreshLate;

  /// Planted leak: [dispose] forgets to dispose [basket].
  final bool isLeakingBasket;
  final _BasketVM basket = _BasketVM();
  int booms = 0;

  _ShopVM({
    this.boomAt,
    this.isRefreshLate = false,
    this.isLeakingBasket = false,
  }) : super(_ShopState());

  void add() {
    state.items.add('item ${state.items.length}');
    notifyListeners();
  }

  void clear() {
    if (state.items.isEmpty) return;
    state.items.clear();
    notifyListeners();
  }

  void rename(String name) {
    state.name = name;
    notifyListeners();
  }

  void boom() {
    booms++;
    if (boomAt case final boomAt? when booms >= boomAt) {
      throw StateError('boom #$booms');
    }
  }

  /// A useless notify: nothing changed.
  void touch() => notifyListeners();

  Future<void> refresh() async {
    await Future<void>.delayed(const Duration(seconds: 1));
    if (!isRefreshLate && disposed) return;
    state.refreshes++;
    notifyListeners();
  }

  @override
  void dispose() {
    if (!isLeakingBasket) {
      basket.dispose();
    }
    super.dispose();
  }
}

final class _ShopPage extends StatelessWidget {
  final _ShopVM Function() create;

  const _ShopPage(this.create);

  @override
  Widget build(BuildContext context) {
    return Provider<_ShopVM>(
      create: (_) => create(),
      builder: (context, provider, child) => Scaffold(
        appBar: AppBar(title: const Text('Shop')),
        body: Column(
          children: [
            Wrap(
              children: [
                ElevatedButton(
                  onPressed: provider.add,
                  child: const Text('Add'),
                ),
                ElevatedButton(
                  onPressed: provider.clear,
                  child: const Text('Clear'),
                ),
                ElevatedButton(
                  key: const Key('refresh'),
                  onPressed: provider.refresh,
                  child: const Text('Refresh'),
                ),
                ElevatedButton(
                  onPressed: provider.boom,
                  child: const Text('Boom'),
                ),
                ElevatedButton(
                  onPressed: provider.touch,
                  child: const Text('Touch'),
                ),
              ],
            ),
            TextField(onChanged: provider.rename),
            ProviderBuilder<_ShopVM>(
              debugLabel: 'name',
              select: (p) => p.state.name,
              builder: (p) => Text('name: ${p.state.name}'),
            ),
            ProviderBuilder<_ShopVM>(
              debugLabel: 'refreshes',
              select: (p) => p.state.refreshes,
              builder: (p) => Text('refreshes: ${p.state.refreshes}'),
            ),
            Expanded(
              child: ProviderBuilder<_ShopVM>(
                debugLabel: 'list',
                select: (p) => p.state.items,
                builder: (p) => ListView(
                  children: [
                    for (final item in p.state.items)
                      ListTile(title: Text(item), onTap: () {}),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A home page opening the shop: back pops, and disposes, it.
final class _ShopApp extends StatelessWidget {
  final _ShopVM Function() create;

  const _ShopApp(this.create);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => _ShopPage(create)),
              ),
              child: const Text('Open shop'),
            ),
          ),
        ),
      ),
    );
  }
}
