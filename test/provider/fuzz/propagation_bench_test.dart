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

// ignore_for_file: avoid_print, do_not_use_environment

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Whether the benchmarks run, with `--dart-define=BENCH=true`.
///
/// They measure the propagation of a notify to the `ProviderBuilder`s in the
/// cases that matter: a useless notify, many notifies per frame, and a
/// hidden screen. `flutter test` runs in debug mode: compare the numbers
/// with each other, not with a release build.
const _enabled = bool.fromEnvironment('BENCH');

final class RowData {
  String title;
  bool done = false;

  RowData(this.title);
}

final class Model extends ChangeNotifier {
  int a = 0;
  int counter = 0;
  int unrelated = 0;
  final rows = [for (var i = 0; i < 500; i++) RowData('row $i')];

  /// Changes nothing a builder selects.
  void touch() {
    unrelated++;
    notifyListeners();
  }

  void bump() {
    counter++;
    notifyListeners();
  }
}

String _us(double v) => v.toStringAsFixed(0).padLeft(6);

void main() {
  testWidgets('A. useless notify, 500 builders', skip: !_enabled, (
    tester,
  ) async {
    // Arrange
    final m = Model();
    var selects = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Provider<Model>.value(
          value: m,
          builder: (context, provider, child) => Scaffold(
            body: SingleChildScrollView(
              child: Column(
                children: [
                  for (var i = 0; i < 500; i++)
                    ProviderBuilder<Model>(
                      select: (m) {
                        selects++;
                        return m.a;
                      },
                      builder: (m) => Text('${m.a}'),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(tester.binding.hasScheduledFrame, isFalse);

    // Act
    m.touch();
    final scheduled = tester.binding.hasScheduledFrame;
    await tester.pump();

    const iters = 200;
    for (var i = 0; i < 20; i++) {
      m.touch();
      await tester.pump();
    }
    final sw = Stopwatch()..start();
    for (var i = 0; i < iters; i++) {
      m.touch();
      await tester.pump();
    }
    final withFrame = sw.elapsedMicroseconds / iters;
    sw.reset();
    for (var i = 0; i < iters; i++) {
      m.touch();
    }
    final notifyOnly = sw.elapsedMicroseconds / iters;
    await tester.pump();
    sw.reset();
    for (var i = 0; i < iters; i++) {
      tester.binding.scheduleFrame();
      await tester.pump();
    }
    final idle = sw.elapsedMicroseconds / iters;
    var afterFrame = 0;
    for (var i = 0; i < iters; i++) {
      tester.binding.scheduleFrame();
      await tester.pump();
      sw
        ..reset()
        ..start();
      m.touch();
      afterFrame += sw.elapsedMicroseconds;
    }
    var ownTurn = 0;
    for (var i = 0; i < iters; i++) {
      await tester.pump();
      sw
        ..reset()
        ..start();
      m.touch();
      ownTurn += sw.elapsedMicroseconds;
    }
    selects = 0;
    m.touch();
    await tester.pump();
    print(
      'A useless notify x500 builders | frame scheduled: $scheduled | '
      'notify (same turn) ${_us(notifyOnly)} us | notify (own turn) '
      '${_us(ownTurn / iters)} us | notify right after a frame '
      '${_us(afterFrame / iters)} us | notify+pump ${_us(withFrame)} us | '
      'forced empty frame ${_us(idle)} us | selects per notify $selects',
    );
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
    'B. 100 notifies + 1 change per frame, 500 row builders',
    skip: !_enabled,
    (tester) async {
      // Arrange
      final m = Model();
      var selects = 0;
      var builds = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: Provider<Model>.value(
            value: m,
            builder: (context, provider, child) => Scaffold(
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    for (var i = 0; i < 500; i++)
                      ProviderBuilder<Model>(
                        select: (m) {
                          selects++;
                          return [m.rows[i].title, m.rows[i].done];
                        },
                        builder: (m) {
                          builds++;
                          return Text('${m.rows[i].title} ${m.rows[i].done}');
                        },
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      void mutate() {
        for (var n = 0; n < 100; n++) {
          m.touch();
        }
        m.rows[m.unrelated % 500].done ^= true;
        m.notifyListeners();
      }

      for (var i = 0; i < 10; i++) {
        mutate();
        await tester.pump();
      }

      // Act
      const iters = 60;
      var notify = 0;
      var frame = 0;
      selects = 0;
      builds = 0;
      for (var i = 0; i < iters; i++) {
        final sw = Stopwatch()..start();
        mutate();
        notify += sw.elapsedMicroseconds;
        sw.reset();
        await tester.pump();
        frame += sw.elapsedMicroseconds;
      }
      print(
        'B 101 notifies/frame x500 rows  | notify phase ${_us(notify / iters)} us'
        ' | frame ${_us(frame / iters)} us | sum ${_us((notify + frame) / iters)} us'
        ' | selects/frame ${(selects / iters).toStringAsFixed(0)}'
        ' | builds/frame ${(builds / iters).toStringAsFixed(1)}',
      );
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    'C. hidden screen: 200 builders under an opaque route',
    skip: !_enabled,
    (tester) async {
      for (final hidden in [false, true]) {
        // Arrange
        final m = Model();
        var selects = 0;
        var builds = 0;
        final nav = GlobalKey<NavigatorState>();
        await tester.pumpWidget(
          MaterialApp(
            navigatorKey: nav,
            home: Provider<Model>.value(
              value: m,
              builder: (context, provider, child) => Scaffold(
                body: Wrap(
                  children: [
                    for (var i = 0; i < 200; i++)
                      ProviderBuilder<Model>(
                        select: (m) {
                          selects++;
                          return m.counter;
                        },
                        builder: (m) {
                          builds++;
                          return Text('${m.counter}');
                        },
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
        if (hidden) {
          nav.currentState!.push(
            MaterialPageRoute<void>(
              builder: (_) => const Scaffold(body: Text('B')),
            ),
          );
          await tester.pumpAndSettle();
        }
        for (var i = 0; i < 20; i++) {
          m.bump();
          await tester.pump();
        }

        // Act
        const iters = 200;
        selects = 0;
        builds = 0;
        final sw = Stopwatch()..start();
        for (var i = 0; i < iters; i++) {
          m.bump();
          await tester.pump();
        }
        final perFrame = sw.elapsedMicroseconds / iters;
        print(
          'C ${hidden ? 'hidden ' : 'visible'} screen 200 builders      | '
          'notify+frame ${_us(perFrame)} us | '
          'selects/notify ${(selects / iters).toStringAsFixed(1)} | '
          'builds/notify ${(builds / iters).toStringAsFixed(1)}',
        );
        if (hidden) {
          nav.currentState!.pop();
          await tester.pumpAndSettle();
        }

        // Assert
        if (hidden) {
          expect(
            find.text('${m.counter}'),
            findsNWidgets(200),
            reason: 'back on the screen, every builder shows the current value',
          );
        }
        await tester.pumpWidget(const SizedBox());
      }
    },
  );
}
