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
}

final class _Counter extends ProviderNotifier<_CountState> {
  _Counter() : super(_CountState());

  void increment() {
    state.value++;
    notifyListeners();
  }
}

final class _Other extends ProviderNotifier<_CountState> {
  _Other() : super(_CountState());
}

final class _FailingReady extends ProviderNotifier<_CountState> {
  _FailingReady() : super(_CountState());

  @override
  void ready(BuildContext context) => throw StateError('ready failed');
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
    'a builder that throws is reported, the next change shows again',
    (tester) async {
      // Arrange
      final counter = _Counter();
      await tester.pumpWidget(
        _wrap(
          _shown(
            counter: counter,
            child: ProviderBuilder<_Counter>(
              select: (p) => p.state.value,
              builder: (p) {
                if (p.state.value == 1) throw StateError('build failed');
                return Text('${p.state.value}');
              },
            ),
          ),
        ),
      );

      // Act
      counter.increment();
      await tester.pump();

      // Assert
      expect(tester.takeException().toString(), contains('build failed'));

      // Act
      counter.increment();
      await tester.pump();

      // Assert
      expect(find.text('2'), findsOneWidget);
    },
  );

  testWidgets(
    'a painter that throws is reported, the next change paints again',
    (tester) async {
      // Arrange
      final counter = _Counter();
      final painted = <int>[];
      await tester.pumpWidget(
        _wrap(
          _shown(
            counter: counter,
            child: ProviderPaint<_Counter>(
              size: const Size(10, 10),
              select: (p) => p.state.value,
              painter: (provider, canvas, size) {
                if (provider.state.value == 1) throw StateError('paint failed');
                painted.add(provider.state.value);
              },
            ),
          ),
        ),
      );

      // Act
      counter.increment();
      await tester.pump();

      // Assert
      expect(tester.takeException().toString(), contains('paint failed'));

      // Act
      counter.increment();
      await tester.pump();

      // Assert
      expect(painted, [0, 2]);
    },
  );

  testWidgets(
    'an opacity that throws is reported, the next change fades again',
    (tester) async {
      // Arrange
      final counter = _Counter();
      await tester.pumpWidget(
        _wrap(
          _shown(
            counter: counter,
            child: ProviderOpacity<_Counter>(
              opacity: (p) {
                if (p.state.value == 1) throw StateError('opacity failed');
                return p.state.value.isEven ? 1 : 0.5;
              },
              child: const Text('faded'),
            ),
          ),
        ),
      );

      // Act
      counter.increment();
      await tester.pump();

      // Assert
      expect(tester.takeException().toString(), contains('opacity failed'));

      // Act
      counter
        ..increment()
        ..increment();
      await tester.pump();

      // Assert
      final fade = tester.widget<FadeTransition>(find.byType(FadeTransition));
      expect(fade.opacity.value, 0.5);
    },
  );

  testWidgets(
    'a listener of the notifier that throws does not stop the builders',
    (tester) async {
      // Arrange
      final counter = _Counter()
        ..addListener(() => throw StateError('listener failed'));
      await tester.pumpWidget(
        _wrap(
          _shown(
            counter: counter,
            child: ProviderBuilder<_Counter>(
              select: (p) => p.state.value,
              builder: (p) => Text('${p.state.value}'),
            ),
          ),
        ),
      );

      // Act
      counter.increment();
      await tester.pump();

      // Assert
      expect(tester.takeException().toString(), contains('listener failed'));
      expect(find.text('1'), findsOneWidget);
    },
  );

  testWidgets(
    'a Provider whose builder throws still disposes its notifier on unmount',
    (tester) async {
      // Arrange
      late _Counter created;
      await tester.pumpWidget(
        _wrap(
          Provider<_Counter>(
            create: (_) => created = _Counter(),
            builder: (context, provider, child) =>
                throw StateError('screen failed'),
          ),
        ),
      );
      expect(tester.takeException().toString(), contains('screen failed'));

      // Act
      await tester.pumpWidget(const SizedBox());

      // Assert
      expect(created.disposed, isTrue);
    },
  );

  testWidgets(
    'a ProviderMulti2 whose second create throws disposes the first on unmount',
    (tester) async {
      // Arrange
      late _Counter first;
      await tester.pumpWidget(
        _wrap(
          ProviderMulti2<_Counter, _Other>(
            create1: () => first = _Counter(),
            create2: () => throw StateError('second failed'),
            builder: (context, provider1, provider2) => const SizedBox(),
          ),
        ),
      );
      expect(tester.takeException().toString(), contains('second failed'));

      // Act
      await tester.pumpWidget(const SizedBox());

      // Assert
      expect(first.disposed, isTrue);
    },
  );

  testWidgets('a ready that throws is reported and the screen stays', (
    tester,
  ) async {
    // Act
    await tester.pumpWidget(
      _wrap(
        Provider<_FailingReady>(
          create: (_) => _FailingReady(),
          builder: (context, provider, child) => const Text('screen'),
        ),
      ),
    );
    await tester.pump();

    // Assert
    expect(tester.takeException().toString(), contains('ready failed'));
    expect(find.text('screen'), findsOneWidget);
  });
}
