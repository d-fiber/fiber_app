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
import 'package:fiber_app/src/provider/debug/service/debug_protocol.dart'
    show debugProviderPostEvent;
import 'package:fiber_app/testing.dart';
import 'package:flutter/widgets.dart';

const _oneMinuteInMicroseconds = 60000000;

final class CartState {
  final List<bool> selected = [false, false, false];
  String title = 'cart';
}

final class CartVM extends ProviderNotifier<CartState> {
  CartVM() : super(CartState());

  void toggle(int i) {
    state.selected[i] = !state.selected[i];
    notifyListeners();
  }

  void rename(String title) {
    state.title = title;
    notifyListeners();
  }

  void touch() => notifyListeners();
}

List<String> _captureLogs(void Function() body) {
  final logs = <String>[];
  final previous = debugPrint;
  debugPrint = (message, {wrapWidth}) => logs.add(message ?? '');
  try {
    body();
  } finally {
    debugPrint = previous;
  }
  return logs;
}

Future<List<String>> _captureLogsAsync(Future<void> Function() body) async {
  final logs = <String>[];
  final previous = debugPrint;
  debugPrint = (message, {wrapWidth}) => logs.add(message ?? '');
  try {
    await body();
  } finally {
    debugPrint = previous;
  }
  return logs;
}

Widget _app({required CartVM vm, Widget? extra, bool selectTitle = true}) {
  return Directionality(
    textDirection: TextDirection.ltr,
    child: Provider.value(
      value: vm,
      builder: (context, provider, child) => Column(
        children: [
          ProviderBuilder<CartVM>(
            debugLabel: 'cart',
            select: (p) => p.state.selected,
            builder: (p) => Text('${p.state.selected}'),
          ),
          ProviderBuilder<CartVM>(
            debugLabel: 'title',
            select: selectTitle ? (p) => p.state.title : null,
            builder: (p) => Text(p.state.title),
          ),
          if (extra != null) extra,
        ],
      ),
    ),
  );
}

void main() {
  group('explainRebuilds', () {
    late CartVM vm;

    setUp(() {
      vm = CartVM();
      resetProviderStats();
    });

    tearDown(() {
      ProviderDebug.explainRebuilds = false;
      ProviderDebug.explainFirstBuilds = false;
      ProviderDebug.disable();
      ProviderDebug.reset();
    });

    testWidgets(
      'a changed select is explained by its path diff and the notifying '
      'method',
      (tester) async {
        // Arrange
        await tester.pumpWidget(_app(vm: vm));
        ProviderDebug.explainRebuilds = true;

        // Act
        final logs = await _captureLogsAsync(() async {
          vm.toggle(1);
          await tester.pump();
        });

        // Assert
        expect(logs, hasLength(1));
        expect(
          logs.single,
          matches(
            RegExp(
              r'^provider: \[cart\] rebuilt: select\[1\] false → true, '
              r'after CartVM\.toggle \(rebuild_explainer_test\.dart:\d+:\d+\)$',
            ),
          ),
        );
        final cart = ProviderDebug.stats.consumers.firstWhere(
          (c) => c.label == 'cart',
        );
        expect(cart.lastRebuild?.reason, RebuildReason.selectChanged);
        expect(cart.lastRebuild?.changes, ['select[1] false → true']);
        expect(cart.rebuildReasons, {
          RebuildReason.firstBuild: 1,
          RebuildReason.selectChanged: 1,
        });
        expect(
          ProviderDebug.report(),
          contains('reasons: first build x1, select changed x1'),
        );
      },
    );

    testWidgets(
      'coalesced notifies make one rebuild that counts them and lists all '
      'the changes',
      (tester) async {
        // Arrange
        await tester.pumpWidget(_app(vm: vm));

        // Act
        vm
          ..toggle(0)
          ..toggle(1)
          ..toggle(2);
        await tester.pump();

        // Assert
        final log = ProviderDebug.rebuildLog
            .where((e) => e.label == 'cart')
            .toList();
        expect(
          log.map((e) => e.reason),
          [RebuildReason.firstBuild, RebuildReason.selectChanged],
          reason:
              'one rebuild for the three notifies, the first marked it dirty',
        );
        expect(log.last.notifies, 3);
        expect(log.last.changes, [
          'select[0] false → true',
          'select[1] false → true',
          'select[2] false → true',
        ]);
        expect(log.last.message, contains(', after CartVM.toggle ('));
        expect(log.last.message, endsWith('(+2 other notifies)'));
      },
    );

    testWidgets(
      'the reasons no select, parent rebuilt, notifier changed and first '
      'build',
      (tester) async {
        // Arrange
        await tester.pumpWidget(_app(vm: vm, selectTitle: false));

        // Act
        vm.touch();
        await tester.pump();

        // Assert
        var title = ProviderDebug.rebuildLog.lastWhere(
          (e) => e.label == 'title',
        );
        expect(title.reason, RebuildReason.noSelect);
        expect(
          title.message,
          startsWith('notified (no select), after CartVM.touch'),
        );

        // Act
        await tester.pumpWidget(_app(vm: vm, selectTitle: false));

        // Assert
        title = ProviderDebug.rebuildLog.lastWhere((e) => e.label == 'title');
        expect(
          title.reason,
          RebuildReason.parentRebuilt,
          reason: 'the parent gave a new widget',
        );
        expect(title.origin, isNull);

        // Act
        final other = CartVM();
        await tester.pumpWidget(_app(vm: other, selectTitle: false));

        // Assert
        title = ProviderDebug.rebuildLog.lastWhere((e) => e.label == 'title');
        expect(title.reason, RebuildReason.notifierChanged);

        // Act
        await tester.pumpWidget(const SizedBox());
        await tester.pumpWidget(_app(vm: other, selectTitle: false));

        // Assert
        title = ProviderDebug.rebuildLog.lastWhere((e) => e.label == 'title');
        expect(title.reason, RebuildReason.firstBuild);
      },
    );

    testWidgets('first builds are only printed when asked', (tester) async {
      // Arrange
      ProviderDebug.explainRebuilds = true;

      // Act
      var logs = await _captureLogsAsync(() => tester.pumpWidget(_app(vm: vm)));

      // Assert
      expect(logs, isEmpty);

      // Act
      await tester.pumpWidget(const SizedBox());
      ProviderDebug.explainFirstBuilds = true;
      logs = await _captureLogsAsync(() => tester.pumpWidget(_app(vm: vm)));

      // Assert
      expect(logs, [
        'provider: [cart] rebuilt: first build',
        'provider: [title] rebuilt: first build',
      ]);
    });

    testWidgets(
      'a builder notified while hidden rebuilds as shown again when shown',
      (tester) async {
        // Arrange
        var enabled = true;
        late StateSetter setOuter;
        final sameAppNotRebuiltByTheParent = _app(vm: vm);
        await tester.pumpWidget(
          StatefulBuilder(
            builder: (context, setState) {
              setOuter = setState;
              return TickerMode(
                enabled: enabled,
                child: sameAppNotRebuiltByTheParent,
              );
            },
          ),
        );

        // Act
        setOuter(() => enabled = false);
        await tester.pump();
        vm.toggle(0);
        await tester.pump();

        // Assert
        expect(
          ProviderDebug.rebuildLog.where((e) => e.label == 'cart'),
          hasLength(1),
        );

        // Act
        setOuter(() => enabled = true);
        await tester.pump();

        // Assert
        final cart = ProviderDebug.rebuildLog.lastWhere(
          (e) => e.label == 'cart',
        );
        expect(cart.reason, RebuildReason.shownAgain);
        expect(
          cart.message,
          startsWith(
            'shown again after being hidden (select[0] false → true), '
            'after CartVM.toggle',
          ),
        );
        expect(
          ProviderDebug.rebuildLog.where((e) => e.label == 'title'),
          hasLength(1),
          reason: 'the title did not change: evaluated, not rebuilt',
        );
      },
    );

    testWidgets(
      'ProviderBuilder.child rebuilt by its parent says whether its child '
      'is new',
      (tester) async {
        // Arrange
        const child = Text('cover');
        Widget app(Widget c) => _app(
          vm: vm,
          extra: ProviderBuilder<CartVM>.child(
            debugLabel: 'framed',
            select: (p) => p.state.title,
            child: c,
            builder: (provider, child) => child,
          ),
        );
        await tester.pumpWidget(app(child));

        // Act
        await tester.pumpWidget(app(child));

        // Assert
        var framed = ProviderDebug.rebuildLog.lastWhere(
          (e) => e.label == 'framed',
        );
        expect(
          framed.message,
          'parent rebuilt it (same child: only the builder part rebuilt)',
        );

        // Act
        await tester.pumpWidget(app(const Text('other')));

        // Assert
        framed = ProviderDebug.rebuildLog.lastWhere((e) => e.label == 'framed');
        expect(framed.detail, 'new child: the child subtree rebuilds too');

        // Act
        vm.rename('x');
        await tester.pump();

        // Assert
        framed = ProviderDebug.rebuildLog.lastWhere((e) => e.label == 'framed');
        expect(
          framed.message,
          startsWith("select 'cart' → 'x', after CartVM.rename"),
        );
      },
    );

    testWidgets('posts a provider:rebuild event per rebuild', (tester) async {
      // Arrange
      final events = <_PostedEvent>[];
      final previous = debugProviderPostEvent;
      debugProviderPostEvent = (kind, data) =>
          events.add(_PostedEvent(kind: kind, data: data));
      addTearDown(() => debugProviderPostEvent = previous);
      await tester.pumpWidget(_app(vm: vm));

      // Act
      vm.toggle(2);
      await tester.pump();

      // Assert
      final rebuilds = events
          .where((e) => e.kind == ProviderDebug.rebuildEvent)
          .toList();
      expect(rebuilds, hasLength(3));
      expect(rebuilds.last.data['label'], 'cart');
      expect(rebuilds.last.data['reason'], 'selectChanged');
      expect(rebuilds.last.data['changes'], ['select[2] false → true']);
      expect(rebuilds.last.data['origin'], startsWith('CartVM.toggle'));
      expect(rebuilds.last.data['notifierId'], ProviderDebug.statsFor(vm)?.id);
      final timestamp = rebuilds.last.data['timestamp']! as int;
      final now = DateTime.now().microsecondsSinceEpoch;
      expect(
        timestamp,
        inInclusiveRange(now - _oneMinuteInMicroseconds, now),
        reason: 'the event carries the time of the build',
      );
      expect(
        timestamp,
        greaterThanOrEqualTo(rebuilds.first.data['timestamp']! as int),
      );
      expect(
        rebuilds.last.data.keys,
        containsAll(<String>[
          'consumerId',
          'label',
          'reason',
          'changes',
          'totalChanges',
          'origin',
          'notifies',
          'detail',
          'message',
        ]),
        reason: 'the keys of the previous versions of the event are kept',
      );
    });

    testWidgets('nothing is printed nor recorded when disabled', (
      tester,
    ) async {
      // Arrange
      ProviderDebug.disable();
      final events = <String>[];
      final previous = debugProviderPostEvent;
      debugProviderPostEvent = (kind, data) => events.add(kind);
      addTearDown(() => debugProviderPostEvent = previous);

      // Act
      final logs = await _captureLogsAsync(() async {
        await tester.pumpWidget(_app(vm: vm));
        vm
          ..toggle(0)
          ..touch();
        await tester.pump();
      });

      // Assert
      expect(logs, isEmpty);
      expect(events, isEmpty);
      expect(ProviderDebug.rebuildLog, isEmpty);
      expect(ProviderDebug.stats.consumers, isEmpty);
      expect(ProviderDebug.explainRebuilds, isFalse);
    });

    testWidgets(
      'with the tracking on and explainRebuilds off, rebuilds are recorded '
      'but not printed',
      (tester) async {
        // Act
        final logs = await _captureLogsAsync(() async {
          await tester.pumpWidget(_app(vm: vm));
          vm.toggle(0);
          await tester.pump();
        });

        // Assert
        expect(logs, isEmpty);
        expect(ProviderDebug.rebuildLog, hasLength(3));
      },
    );

    testWidgets('setting explainRebuilds to true enables the tracking', (
      tester,
    ) async {
      // Arrange
      ProviderDebug.disable();

      // Act
      ProviderDebug.explainRebuilds = true;

      // Assert
      expect(ProviderDebug.enabled, isTrue);
      final logs = _captureLogs(() {});
      expect(logs, isEmpty);
    });
  });
}

/// An event posted to DevTools: its [kind] and its [data].
final class _PostedEvent {
  /// The kind of the event, for example `provider:rebuild`.
  final String kind;

  /// The data posted with the event.
  final Map<Object?, Object?> data;

  /// The event [kind], posted with [data].
  const _PostedEvent({required this.kind, required this.data});
}
