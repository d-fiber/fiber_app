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

final class _TabsState {
  late final TabController tabs;
  late final AnimationController fade;
}

final class _TabsProvider extends ProviderNotifier<_TabsState>
    with ProviderTickerMixin<_TabsState> {
  final bool disposeControllers;

  _TabsProvider({this.disposeControllers = true}) : super(_TabsState()) {
    state.tabs = TabController(length: 2, vsync: this);
  }

  @override
  void initState(BuildContext context) {
    state.fade = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
  }

  @override
  void dispose() {
    if (disposeControllers) {
      state.tabs.dispose();
      state.fade.dispose();
    }
    super.dispose();
  }
}

Widget _screen({required _TabsProvider Function() create, bool on = true}) =>
    Directionality(
      textDirection: TextDirection.ltr,
      child: TickerMode(
        enabled: on,
        child: Provider<_TabsProvider>(
          create: (_) => create(),
          builder: (context, provider, child) => const SizedBox(),
        ),
      ),
    );

void main() {
  testWidgets('a controller created in initState runs with the frames', (
    tester,
  ) async {
    // Arrange
    late _TabsProvider provider;
    await tester.pumpWidget(_screen(create: () => provider = _TabsProvider()));

    // Act
    provider.state.fade.forward().ignore();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    // Assert
    expect(provider.state.fade.value, closeTo(0.5, 0.01));
  });

  testWidgets('a controller created in the constructor switches tabs', (
    tester,
  ) async {
    // Arrange
    late _TabsProvider provider;
    await tester.pumpWidget(_screen(create: () => provider = _TabsProvider()));

    // Act
    provider.state.tabs.animateTo(1);
    await tester.pumpAndSettle();

    // Assert
    expect(provider.state.tabs.index, 1);
    expect(provider.state.tabs.animation!.value, 1);
  });

  testWidgets('the tickers are muted while the screen is not shown', (
    tester,
  ) async {
    // Arrange
    late _TabsProvider provider;
    await tester.pumpWidget(
      _screen(create: () => provider = _TabsProvider(), on: false),
    );

    // Act
    provider.state.fade.forward().ignore();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    final hidden = provider.state.fade.value;
    await tester.pumpWidget(_screen(create: () => provider));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    // Assert
    expect(hidden, 0);
    expect(provider.state.fade.value, greaterThan(0));
  });

  testWidgets('disposing of the controllers leaves no ticker behind', (
    tester,
  ) async {
    // Arrange
    late _TabsProvider provider;
    await tester.pumpWidget(_screen(create: () => provider = _TabsProvider()));
    provider.state.fade.repeat().ignore();
    await tester.pump();

    // Act
    await tester.pumpWidget(const SizedBox());

    // Assert
    expect(tester.takeException(), isNull);
    expect(provider.disposed, isTrue);
  });

  testWidgets('a ticker still running at dispose is reported', (tester) async {
    // Arrange
    late _TabsProvider provider;
    await tester.pumpWidget(
      _screen(
        create: () => provider = _TabsProvider(disposeControllers: false),
      ),
    );
    provider.state.fade.repeat().ignore();
    await tester.pump();

    // Act
    await tester.pumpWidget(const SizedBox());

    // Assert
    expect(
      tester.takeException().toString(),
      contains('_TabsProvider was disposed with 1 running ticker(s)'),
    );
    provider.state.fade.dispose();
  });

  testWidgets(
    'a screen moved under a TickerMode that is off mutes its tickers',
    (tester) async {
      // Arrange
      final key = GlobalKey();
      late _TabsProvider provider;
      Widget screen() => Provider<_TabsProvider>(
        key: key,
        create: (_) => provider = _TabsProvider(),
        builder: (context, provider, child) => const SizedBox(),
      );
      Widget app({required bool isShown}) => Directionality(
        textDirection: TextDirection.ltr,
        child: Column(
          children: [
            TickerMode(
              enabled: true,
              child: isShown ? screen() : const SizedBox(),
            ),
            TickerMode(
              enabled: false,
              child: isShown ? const SizedBox() : screen(),
            ),
          ],
        ),
      );
      await tester.pumpWidget(app(isShown: true));
      provider.state.fade.repeat().ignore();
      await tester.pump();

      // Act
      await tester.pumpWidget(app(isShown: false));
      final valueWhenMoved = provider.state.fade.value;
      await tester.pump(const Duration(milliseconds: 300));

      // Assert
      expect(provider.state.fade.value, valueWhenMoved);
      expect(provider.disposed, isFalse, reason: 'moved, not recreated');
      provider.state.fade.stop();
    },
  );
}
