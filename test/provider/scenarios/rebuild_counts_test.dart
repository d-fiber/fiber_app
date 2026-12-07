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

import 'dart:async';

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

final class _CountState {
  int value = 0;
}

final class _Counter extends ProviderNotifier<_CountState> {
  _Counter({int value = 0}) : super(_CountState()..value = value);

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

void main() {
  testWidgets(
    'a builder moved with a GlobalKey to another Provider follows the new one only',
    (tester) async {
      // Arrange
      final left = _Counter();
      final right = _Counter(value: 100);
      final key = GlobalKey();
      var builds = 0;
      Widget builder() => ProviderBuilder<_Counter>(
        key: key,
        select: (p) => p.state.value,
        builder: (p) {
          builds++;
          return Text('${p.state.value}');
        },
      );
      Widget app({required bool isLeft}) => _wrap(
        Column(
          children: [
            _shown(counter: left, child: isLeft ? builder() : const SizedBox()),
            _shown(
              counter: right,
              child: isLeft ? const SizedBox() : builder(),
            ),
          ],
        ),
      );
      await tester.pumpWidget(app(isLeft: true));

      // Act
      await tester.pumpWidget(app(isLeft: false));

      // Assert
      expect(find.text('100'), findsOneWidget);
      expect(
        left.debugHasListeners,
        isFalse,
        reason: 'no listener left behind',
      );

      // Act
      builds = 0;
      left.increment();
      await tester.pump();

      // Assert
      expect(builds, 0);

      // Act
      right.increment();
      await tester.pump();

      // Assert
      expect(builds, 1);
      expect(find.text('101'), findsOneWidget);
    },
  );

  testWidgets(
    'a Provider.value swapped for another leaves no listener on the old one',
    (tester) async {
      // Arrange
      final first = _Counter();
      final second = _Counter(value: 7);
      var builds = 0;
      Widget app(_Counter counter) => _wrap(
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
      );
      await tester.pumpWidget(app(first));

      // Act
      await tester.pumpWidget(app(second));
      builds = 0;
      first.increment();
      await tester.pump();

      // Assert
      expect(first.debugHasListeners, isFalse);
      expect(builds, 0);
      expect(find.text('7'), findsOneWidget);
    },
  );

  testWidgets(
    'a parent and a child selecting the same value build once each per change',
    (tester) async {
      // Arrange
      final counter = _Counter();
      var parentBuilds = 0;
      var childBuilds = 0;
      await tester.pumpWidget(
        _wrap(
          _shown(
            counter: counter,
            child: ProviderBuilder<_Counter>(
              select: (p) => p.state.value,
              builder: (p) {
                parentBuilds++;
                return ProviderBuilder<_Counter>(
                  select: (p) => p.state.value,
                  builder: (p) {
                    childBuilds++;
                    return Text('${p.state.value}');
                  },
                );
              },
            ),
          ),
        ),
      );
      parentBuilds = 0;
      childBuilds = 0;

      // Act
      counter.increment();
      await tester.pump();

      // Assert
      expect(parentBuilds, 1);
      expect(childBuilds, 1);
      expect(find.text('1'), findsOneWidget);
    },
  );

  testWidgets('three notifies from microtasks rebuild once', (tester) async {
    // Arrange
    final counter = _Counter();
    var builds = 0;
    await tester.pumpWidget(
      _wrap(
        _shown(
          counter: counter,
          child: ProviderBuilder<_Counter>(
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
    scheduleMicrotask(counter.increment);
    scheduleMicrotask(counter.increment);
    scheduleMicrotask(counter.increment);
    await tester.pump();
    await tester.pump();

    // Assert
    expect(builds, 1);
    expect(find.text('3'), findsOneWidget);
  });

  testWidgets('notifies from timers rebuild once per frame', (tester) async {
    // Arrange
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
    for (var i = 0; i < 5; i++) {
      Timer(Duration.zero, counter.increment);
    }

    // Act
    await tester.pump(const Duration(milliseconds: 1));
    await tester.pump();

    // Assert
    expect(builds, 1);
    expect(find.text('5'), findsOneWidget);
  });

  testWidgets(
    'a notify made while painting is shown at the next frame without error',
    (tester) async {
      // Arrange
      final painted = _Counter();
      final other = _Counter();
      await tester.pumpWidget(
        _wrap(
          Column(
            children: [
              _shown(
                counter: painted,
                child: ProviderPaint<_Counter>(
                  size: const Size(10, 10),
                  painter: (provider, canvas, size) {
                    if (other.state.value < 3) other.increment();
                  },
                ),
              ),
              _shown(
                counter: other,
                child: ProviderBuilder<_Counter>(
                  builder: (p) => Text('other ${p.state.value}'),
                ),
              ),
            ],
          ),
        ),
      );

      // Act
      painted.increment();
      await tester.pump();
      await tester.pump();
      await tester.pump();

      // Assert
      expect(tester.takeException(), isNull);
      expect(find.text('other 3'), findsOneWidget);
    },
  );

  testWidgets(
    'a hidden builder removed before it is shown again leaves no listener',
    (tester) async {
      // Arrange
      final counter = _Counter();
      Widget app({required bool hasBuilder}) => _wrap(
        _shown(
          counter: counter,
          child: TickerMode(
            enabled: false,
            child: hasBuilder
                ? ProviderBuilder<_Counter>(
                    builder: (p) => Text('${p.state.value}'),
                  )
                : const SizedBox(),
          ),
        ),
      );
      await tester.pumpWidget(app(hasBuilder: true));
      counter.increment();
      await tester.pump();

      // Act
      await tester.pumpWidget(app(hasBuilder: false));
      counter.increment();
      await tester.pump();

      // Assert
      expect(tester.takeException(), isNull);
      expect(counter.debugHasListeners, isFalse);
    },
  );

  testWidgets(
    'a builder hidden during many notifies builds once when shown again',
    (tester) async {
      // Arrange
      final counter = _Counter();
      var builds = 0;
      Widget app({required bool isShown}) => _wrap(
        _shown(
          counter: counter,
          child: TickerMode(
            enabled: isShown,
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
      await tester.pumpWidget(app(isShown: false));
      builds = 0;
      for (var i = 0; i < 50; i++) {
        counter.increment();
        await tester.pump();
      }

      // Assert
      expect(builds, 0);

      // Act
      await tester.pumpWidget(app(isShown: true));

      // Assert
      expect(builds, 1);
      expect(find.text('50'), findsOneWidget);
    },
  );

  testWidgets('a ProviderBuilder.child keeps its child across rebuilds', (
    tester,
  ) async {
    // Arrange
    final counter = _Counter();
    var childBuilds = 0;
    var builds = 0;
    await tester.pumpWidget(
      _wrap(
        _shown(
          counter: counter,
          child: ProviderBuilder<_Counter>.child(
            select: (p) => p.state.value,
            child: Builder(
              builder: (context) {
                childBuilds++;
                return const Text('cover');
              },
            ),
            builder: (provider, child) {
              builds++;
              return Column(children: [Text('${provider.state.value}'), child]);
            },
          ),
        ),
      ),
    );

    // Act
    for (var i = 0; i < 10; i++) {
      counter.increment();
      await tester.pump();
    }

    // Assert
    expect(builds, 11);
    expect(childBuilds, 1);
  });
}
