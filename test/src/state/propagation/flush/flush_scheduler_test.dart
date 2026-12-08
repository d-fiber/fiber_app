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

const _noisyCallLimit = 10000;

final class _S {
  int v = 0;
}

final class _N extends ProviderNotifier<_S> {
  _N() : super(_S());

  void inc() {
    state.v++;
    notifyListeners();
  }

  void touch() => notifyListeners();
}

final class _M extends ProviderNotifier<_S> {
  _M() : super(_S());

  void inc() {
    state.v++;
    notifyListeners();
  }
}

Widget _wrap(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: child);

void main() {
  group('re-entrant select', () {
    testWidgets('a select that notifies does not loop synchronously', (
      tester,
    ) async {
      // Arrange
      final n = _N();
      var calls = 0;
      int computedGetterThatNotifiesOnEachRead(_N p) {
        if (calls < _noisyCallLimit) {
          calls++;
          p.touch();
        }
        return p.state.v;
      }

      final previous = debugPrint;
      final logs = <String>[];
      debugPrint = (message, {wrapWidth}) => logs.add(message ?? '');
      void stopTheEndlessFrames() => calls = _noisyCallLimit;

      try {
        // Act
        await tester.pumpWidget(
          _wrap(
            Provider.value(
              value: n,
              builder: (context, provider, child) => ProviderBuilder<_N>(
                select: computedGetterThatNotifiesOnEachRead,
                builder: (p) => Text('${p.state.v}'),
              ),
            ),
          ),
        );

        // Assert
        expect(
          calls,
          lessThanOrEqualTo(2),
          reason:
              'the select ran in the build, and once more after the frame '
              '(notified during the build): it notified again, for the next '
              'frame',
        );

        // Act
        calls = 0;
        n.touch();
        await tester.pump();

        // Assert
        expect(calls, lessThanOrEqualTo(3));

        // Act
        await tester.pump();

        // Assert
        expect(calls, lessThanOrEqualTo(5));

        // Act
        n.inc();
        await tester.pump();

        // Assert
        expect(find.text('1'), findsOneWidget);
        expect(calls, lessThan(20));
        expect(
          logs.where((l) => l.contains('was called while its')),
          hasLength(lessThanOrEqualTo(1)),
        );
        stopTheEndlessFrames();
        await tester.pumpAndSettle();
      } finally {
        debugPrint = previous;
      }
    });

    testWidgets('a listener of A notifying B is flushed in the same frame', (
      tester,
    ) async {
      // Arrange
      final a = _N();
      final b = _M();
      a.addListener(b.inc);
      await tester.pumpWidget(
        _wrap(
          ProviderMulti2(
            create1: () => a,
            create2: () => b,
            builder: (context, provider1, provider2) => Column(
              children: [
                ProviderBuilder<_N>(
                  select: (p) => p.state.v,
                  builder: (p) => Text('a${p.state.v}'),
                ),
                ProviderBuilder<_M>(
                  select: (p) => p.state.v,
                  builder: (p) => Text('b${p.state.v}'),
                ),
              ],
            ),
          ),
        ),
      );

      // Act
      a
        ..inc()
        ..inc()
        ..inc();
      await tester.pump();

      // Assert
      expect(find.text('a3'), findsOneWidget);
      expect(find.text('b3'), findsOneWidget);
      expect(tester.binding.hasScheduledFrame, isFalse);
    });
  });
}
