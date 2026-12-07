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

const _mountedConsumers = 50;
const _maxKeptDisposedConsumers = 200;
const _maxKeptUnusedNotifiers = 200;

final class _SelectedValue {
  int a = 0;
}

final class _SelectedNotifier extends ProviderNotifier<_SelectedValue> {
  _SelectedNotifier() : super(_SelectedValue());
}

final class _Counter {
  int v = 0;
}

final class _OuterNotifier extends ProviderNotifier<_Counter> {
  _OuterNotifier() : super(_Counter());

  void inc() {
    state.v++;
    notifyListeners();
  }
}

final class _InnerNotifier extends ProviderNotifier<_Counter> {
  _InnerNotifier() : super(_Counter());

  void inc() {
    state.v++;
    notifyListeners();
  }

  void touch() => notifyListeners();
}

final class _CartState {
  final List<bool> selected = [false, false, false];
  String title = 'cart';
  Map<String, int> counts = {'a': 1};
}

final class _CartVM extends ProviderNotifier<_CartState> {
  _CartVM() : super(_CartState());

  void touch() => notifyListeners();
}

Widget _wrap(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: child);

final class _Rebuilder extends StatefulWidget {
  final WidgetBuilder builder;

  const _Rebuilder(this.builder);

  @override
  State<_Rebuilder> createState() => _RebuilderState();
}

final class _RebuilderState extends State<_Rebuilder> {
  void rebuild() => setState(() {});

  @override
  Widget build(BuildContext context) => widget.builder(context);
}

Widget _cartApp({required _CartVM vm, Widget? extra}) {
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
          if (extra != null) extra,
        ],
      ),
    ),
  );
}

Widget _outerBuilderAroundTheSameInnerInstance({
  required _OuterNotifier n,
  required _InnerNotifier m,
}) {
  final innerNotRebuiltByTheOuter = ProviderBuilder<_InnerNotifier>(
    debugLabel: 'inner',
    select: (p) => p.state.v,
    builder: (p) => Text('m${p.state.v}'),
  );
  return _wrap(
    ProviderMulti2(
      create1: () => n,
      create2: () => m,
      builder: (context, provider1, provider2) =>
          ProviderBuilder<_OuterNotifier>(
            debugLabel: 'outer',
            select: (p) => p.state.v,
            builder: (p) => Column(
              children: [Text('n${p.state.v}'), innerNotRebuiltByTheOuter],
            ),
          ),
    ),
  );
}

void main() {
  testWidgets('debug stats keep a bounded number of disposed consumers', (
    tester,
  ) async {
    // Arrange
    resetProviderStats();
    addTearDown(() {
      ProviderDebug.disable();
      ProviderDebug.reset();
    });
    var generation = 0;
    await tester.pumpWidget(
      _wrap(
        Provider<_SelectedNotifier>(
          create: (_) => _SelectedNotifier(),
          builder: (context, provider, child) => _Rebuilder(
            (context) => Column(
              children: [
                for (var i = 0; i < _mountedConsumers; i++)
                  ProviderBuilder<_SelectedNotifier>(
                    key: ValueKey('$generation-$i'),
                    select: (p) => p.state.a,
                    builder: (p) => const SizedBox(),
                  ),
              ],
            ),
          ),
        ),
      ),
    );

    // Act
    for (generation = 1; generation < 20; generation++) {
      tester.state<_RebuilderState>(find.byType(_Rebuilder)).rebuild();
      await tester.pump();
    }

    // Assert
    expect(
      ProviderDebug.stats.consumers.length,
      lessThanOrEqualTo(_mountedConsumers + _maxKeptDisposedConsumers),
      reason:
          'the mounted consumers and at most 200 disposed ones are kept, '
          'instead of the 1000 created',
    );
  });

  group('useless notify detector', () {
    setUp(() {
      ProviderDebug.reset();
      ProviderDebug.enable();
    });
    tearDown(ProviderDebug.disable);

    testWidgets(
      'a builder checked on build that returns its last child does not '
      'make the notify useful',
      (tester) async {
        // Arrange
        final n = _OuterNotifier();
        final m = _InnerNotifier();
        await tester.pumpWidget(
          _outerBuilderAroundTheSameInnerInstance(n: n, m: m),
        );

        // Act
        n.inc();
        m.touch();
        await tester.pump();

        // Assert
        expect(find.text('n1'), findsOneWidget);
        expect(
          ProviderDebug.statsFor(m)?.uselessNotifies,
          1,
          reason:
              'the outer builder is dirty, so the inner one checks its select '
              'on build, then returns its last child',
        );
        expect(ProviderDebug.statsFor(n)?.uselessNotifies, 0);
      },
    );

    testWidgets('a builder checked on build that rebuilds makes it useful', (
      tester,
    ) async {
      // Arrange
      final n = _OuterNotifier();
      final m = _InnerNotifier();
      await tester.pumpWidget(
        _outerBuilderAroundTheSameInnerInstance(n: n, m: m),
      );

      // Act
      n.inc();
      m.inc();
      await tester.pump();

      // Assert
      expect(find.text('m1'), findsOneWidget);
      expect(ProviderDebug.statsFor(m)?.uselessNotifies, 0);
    });
  });

  group('render widgets', () {
    setUp(resetProviderStats);
    tearDown(() {
      ProviderDebug.disable();
      ProviderDebug.reset();
    });

    testWidgets(
      'a notify only changing a ProviderPaint is useful, a notify changing '
      'nothing is useless',
      (tester) async {
        // Arrange
        final vm = _CartVM();
        var paints = 0;
        await tester.pumpWidget(
          _cartApp(
            vm: vm,
            extra: Column(
              children: [
                ProviderOpacity<_CartVM>(
                  opacity: (p) => p.state.title == 'cart' ? 1 : 0.5,
                  child: const SizedBox(),
                ),
                ProviderPaint<_CartVM>(
                  select: (p) => p.state.counts,
                  painter: (provider, canvas, size) => paints++,
                ),
              ],
            ),
          ),
        );
        final paintsBefore = paints;

        // Act
        vm.state.counts = {'a': 2};
        vm.touch();
        await tester.pump();

        // Assert
        expect(
          ProviderDebug.statsFor(vm)?.uselessNotifies,
          0,
          reason: 'only the ProviderPaint select changed, no builder rebuilt',
        );
        expect(paints, greaterThan(paintsBefore));

        // Act
        vm.touch();
        await tester.pump();

        // Assert
        expect(ProviderDebug.statsFor(vm)?.uselessNotifies, 1);
      },
    );

    testWidgets('a ProviderOpacity change alone is useful', (tester) async {
      // Arrange
      final vm = _CartVM();
      await tester.pumpWidget(
        _cartApp(
          vm: vm,
          extra: ProviderOpacity<_CartVM>(
            opacity: (p) => p.state.counts['a'] == 1 ? 1 : 0.5,
            child: const SizedBox(),
          ),
        ),
      );

      // Act
      vm.state.counts = {'a': 2};
      vm.touch();
      await tester.pump();

      // Assert
      expectNoUselessNotifies();
    });
  });

  testWidgets(
    'debug stats keep a bounded number of notifiers no builder follows',
    (tester) async {
      // Arrange
      resetProviderStats();
      addTearDown(() {
        ProviderDebug.disable();
        ProviderDebug.reset();
      });
      Widget screen(int session) => _wrap(
        Provider<_SelectedNotifier>(
          key: ValueKey(session),
          create: (_) => _SelectedNotifier(),
          builder: (context, provider, child) =>
              ProviderBuilder<_SelectedNotifier>(
                select: (p) => p.state.a,
                builder: (p) => Text('${p.state.a}'),
              ),
        ),
      );

      // Act
      for (var session = 0; session < 300; session++) {
        await tester.pumpWidget(screen(session));
      }
      final lastShown = tester.element(find.text('0'));

      // Assert
      expect(
        ProviderDebug.stats.notifiers.length,
        lessThanOrEqualTo(_maxKeptUnusedNotifiers + 1),
        reason:
            'each screen opened brings a new notifier, a long session must '
            'not grow',
      );
      expect(
        ProviderDebug.statsFor(lastShown.read<_SelectedNotifier>()),
        isNotNull,
        reason: 'the notifier still shown is kept',
      );
    },
  );
}
