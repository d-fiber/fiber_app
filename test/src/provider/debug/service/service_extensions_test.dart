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
import 'package:fiber_app/src/provider/debug/overlay/paint/rebuild_overlay_layer.dart';
import 'package:fiber_app/src/provider/debug/service/service_extensions.dart'
    show
        debugExplainRebuildsExtension,
        debugRebuildOverlayExtension,
        debugWarnOnUselessNotifyExtension;
import 'package:fiber_app/testing.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

final class _Counter {
  int value = 0;
}

final class _CounterVM extends ProviderNotifier<_Counter> {
  _CounterVM() : super(_Counter());

  void increment() {
    state.value++;
    notifyListeners();
  }
}

final class _ScreenVM extends ChangeNotifier {
  int a = 0;
  int b = 0;
  double opacity = 1;

  void incA() {
    a++;
    notifyListeners();
  }
}

Widget _screen(_ScreenVM vm) {
  return Provider<_ScreenVM>.value(
    value: vm,
    builder: (context, provider, child) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProviderBuilder<_ScreenVM>(
          key: const Key('a'),
          debugLabel: 'a',
          select: (p) => p.a,
          builder: (p) =>
              SizedBox(width: 200, height: 40, child: Text('a ${p.a}')),
        ),
        ProviderBuilder<_ScreenVM>(
          debugLabel: 'all',
          builder: (p) => SizedBox(
            width: 300,
            height: 60,
            child: Align(
              alignment: Alignment.bottomLeft,
              child: ProviderBuilder<_ScreenVM>(
                debugLabel: 'inner',
                select: (p) => p.b,
                builder: (p) =>
                    SizedBox(width: 100, height: 20, child: Text('${p.b}')),
              ),
            ),
          ),
        ),
        ProviderBuilder<_ScreenVM>(
          debugLabel: 'c',
          select: (p) => p.b,
          builder: (p) =>
              SizedBox(width: 120, height: 30, child: Text('c ${p.b}')),
        ),
        const TickerMode(
          enabled: true,
          child: ProviderBuilder<_ScreenVM>(
            debugLabel: 'ticker',
            select: _selectA,
            builder: _tickerBox,
          ),
        ),
        Offstage(
          offstage: false,
          child: ProviderBuilder<_ScreenVM>(
            debugLabel: 'offstage',
            builder: (p) => const SizedBox(width: 50, height: 20),
          ),
        ),
        ProviderOpacity<_ScreenVM>(
          opacity: (p) => p.opacity,
          child: const SizedBox(width: 80, height: 20),
        ),
        ElevatedButton(onPressed: () {}, child: const Text('button')),
      ],
    ),
  );
}

int _selectA(_ScreenVM p) => p.a;

Widget _tickerBox(_ScreenVM p) => const SizedBox(width: 50, height: 20);

Widget _app(Widget screen) => MaterialApp(home: Scaffold(body: screen));

void main() {
  group('explainRebuilds and warnOnUselessNotify extensions', () {
    late List<String> printed;
    late DebugPrintCallback previousPrint;

    setUp(() {
      printed = [];
      previousPrint = debugPrint;
      debugPrint = (message, {wrapWidth}) => printed.add(message ?? '');
      ProviderNotifier.debugWarnNotifyAfterDispose = true;
    });

    void restoreDebugPrintBeforeFlutterTestChecksIt() {
      debugPrint = previousPrint;
    }

    tearDown(() {
      debugPrint = previousPrint;
      ProviderNotifier.debugWarnNotifyAfterDispose = true;
      ProviderDebug.explainRebuilds = false;
      ProviderDebug.explainFirstBuilds = false;
      ProviderDebug.warnOnUselessNotify = false;
      ProviderDebug.disable();
      ProviderDebug.reset();
    });

    test('the explainRebuilds extension reads and writes the flags', () {
      // Assert
      expect(
        ProviderDebug.explainRebuildsExtension,
        'ext.provider.explainRebuilds',
      );
      expect(debugExplainRebuildsExtension({}), {
        'enabled': false,
        'explainFirstBuilds': false,
        'tracking': false,
      });

      // Act
      final enabled = debugExplainRebuildsExtension({'enabled': 'true'});

      // Assert
      expect(enabled, {
        'enabled': true,
        'explainFirstBuilds': false,
        'tracking': true,
      }, reason: 'enabling explainRebuilds enables the tracking');
      expect(ProviderDebug.explainRebuilds, isTrue);

      // Act
      final firstBuilds = debugExplainRebuildsExtension({
        'explainFirstBuilds': 'true',
      });

      // Assert
      expect(firstBuilds, containsPair('explainFirstBuilds', true));
      expect(ProviderDebug.explainFirstBuilds, isTrue);

      // Act
      final off = debugExplainRebuildsExtension({
        'enabled': 'false',
        'explainFirstBuilds': 'false',
      });

      // Assert
      expect(off['enabled'], isFalse);
      expect(off['explainFirstBuilds'], isFalse);
      expect(
        off['tracking'],
        isTrue,
        reason: 'disabling explainRebuilds only stops the printing',
      );
    });

    testWidgets('explainRebuilds set by the extension prints the rebuilds', (
      tester,
    ) async {
      // Arrange
      final vm = _CounterVM();
      debugExplainRebuildsExtension({'enabled': 'true'});
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Provider.value(
            value: vm,
            builder: (context, provider, child) => ProviderBuilder<_CounterVM>(
              debugLabel: 'n',
              select: (p) => [p.state.value],
              builder: (p) => Text('${p.state.value}'),
            ),
          ),
        ),
      );

      // Assert
      expect(printed.where((p) => p.contains('[n]')), isEmpty);

      // Act
      vm.increment();
      await tester.pump();

      // Assert
      expect(
        printed.where((p) => p.contains('[n] rebuilt: select[0] 0 → 1')),
        hasLength(1),
      );
      restoreDebugPrintBeforeFlutterTestChecksIt();
    });

    test('the warnOnUselessNotify extension reads and writes the flag', () {
      // Assert
      expect(
        ProviderDebug.warnOnUselessNotifyExtension,
        'ext.provider.warnOnUselessNotify',
      );
      expect(debugWarnOnUselessNotifyExtension({}), {
        'enabled': false,
        'tracking': false,
      });

      // Act
      final enabled = debugWarnOnUselessNotifyExtension({'enabled': 'true'});

      // Assert
      expect(enabled, {'enabled': true, 'tracking': true});
      expect(ProviderDebug.warnOnUselessNotify, isTrue);

      // Act
      final disabled = debugWarnOnUselessNotifyExtension({'enabled': 'false'});

      // Assert
      expect(disabled, {'enabled': false, 'tracking': true});
    });
  });

  group('rebuild overlay extension', () {
    setUp(() {
      resetProviderStats(false);
    });

    tearDown(() {
      ProviderDebug.showRebuildOverlay = false;
      ProviderDebug.disable();
    });

    testWidgets(
      'the overlay extension toggles the overlay and returns the badges',
      (tester) async {
        // Arrange
        final vm = _ScreenVM();
        await tester.pumpWidget(_app(_screen(vm)));

        // Act
        debugRebuildOverlayExtension({'enabled': 'true'});
        await tester.pump();
        await tester.pump();

        // Assert
        expect(find.byType(RebuildOverlayLayer), findsOneWidget);

        // Act
        vm.incA();
        await tester.pump();
        var json = debugRebuildOverlayExtension({});

        // Assert
        expect(json['enabled'], isTrue);
        final entries = (json['entries']! as List).cast<Map<String, Object?>>();
        final a = entries.singleWhere((e) => e['label'] == 'a');
        expect(a['count'], 1);
        expect(a['kind'], 'builder');
        expect(a['lastReason'], 'selectChanged');
        expect(a['color'], '#ff43a047');
        expect(a['rect'], isA<Map<String, Object?>>());
        expect(
          entries.singleWhere((e) => e['label'] == 'offstage')['rect'],
          isNotNull,
        );

        // Act
        json = debugRebuildOverlayExtension({'enabled': 'false'});
        await tester.pump();

        // Assert
        expect(json['enabled'], isFalse);
        expect(find.byType(RebuildOverlayLayer), findsNothing);
        expect(ProviderDebug.overlayExtension, 'ext.provider.overlay');
      },
    );
  });
}
