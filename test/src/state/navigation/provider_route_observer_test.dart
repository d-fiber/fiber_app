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
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final class _ScreenState {
  int visibleCount = 0;
}

/// A notifier that records its route hooks in [log].
final class _Screen extends ProviderNotifier<_ScreenState> {
  final List<String> log;
  final String name;

  _Screen({required this.log, required this.name}) : super(_ScreenState());

  @override
  void visible(BuildContext context) {
    log.add('$name visible');
    state.visibleCount++;
  }

  @override
  void hidden() => log.add('$name hidden');

  @override
  void dispose() {
    log.add('$name dispose');
    super.dispose();
  }
}

/// A notifier whose [hidden] throws.
final class _ThrowingHidden extends ProviderNotifier<_ScreenState> {
  _ThrowingHidden() : super(_ScreenState());

  @override
  void hidden() => throw StateError('hidden failed');
}

Widget _page({required List<String> log, required String name}) =>
    Provider<_Screen>(
      create: (_) => _Screen(log: log, name: name),
      builder: (context, provider, child) => Text(name),
    );

Widget _app({required List<String> log, bool hasObserver = true}) =>
    MaterialApp(
      navigatorObservers: [if (hasObserver) ProviderRouteObserver()],
      home: _page(log: log, name: 'home'),
    );

NavigatorState _navigator(WidgetTester tester) =>
    tester.state<NavigatorState>(find.byType(Navigator));

Future<void> _push({
  required WidgetTester tester,
  required List<String> log,
  required String name,
}) async {
  unawaited(
    _navigator(tester).push(
      MaterialPageRoute<void>(
        builder: (_) => _page(log: log, name: name),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _pop(WidgetTester tester) async {
  _navigator(tester).pop();
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('the first display calls neither visible nor hidden', (
    tester,
  ) async {
    // Arrange
    final log = <String>[];

    // Act
    await tester.pumpWidget(_app(log: log));

    // Assert
    expect(log, isEmpty);
  });

  testWidgets('pushing a screen hides the one below it', (tester) async {
    // Arrange
    final log = <String>[];
    await tester.pumpWidget(_app(log: log));

    // Act
    await _push(tester: tester, log: log, name: 'detail');

    // Assert
    expect(log, ['home hidden']);
  });

  testWidgets(
    'popping hides the leaving screen first, then shows the one below, '
    'then disposes the leaving one',
    (tester) async {
      // Arrange
      final log = <String>[];
      await tester.pumpWidget(_app(log: log));
      await _push(tester: tester, log: log, name: 'detail');
      log.clear();

      // Act
      await _pop(tester);

      // Assert
      expect(log, ['detail hidden', 'home visible', 'detail dispose']);
    },
  );

  testWidgets('each return to the screen calls visible again', (tester) async {
    // Arrange
    final log = <String>[];
    await tester.pumpWidget(_app(log: log));

    // Act
    await _push(tester: tester, log: log, name: 'first');
    await _pop(tester);
    await _push(tester: tester, log: log, name: 'second');
    await _pop(tester);

    // Assert
    expect(log.where((e) => e.startsWith('home')), [
      'home hidden',
      'home visible',
      'home hidden',
      'home visible',
    ]);
    final home = tester.element(find.text('home'));
    expect(home.read<_Screen>().state.visibleCount, 2);
  });

  testWidgets('a dialog does not hide the screen under it', (tester) async {
    // Arrange
    final log = <String>[];
    await tester.pumpWidget(_app(log: log));
    final context = tester.element(find.text('home'));

    // Act
    unawaited(
      showDialog<void>(context: context, builder: (_) => const Text('dialog')),
    );
    await tester.pumpAndSettle();
    await _pop(tester);

    // Assert
    expect(log, isEmpty);
  });

  testWidgets('without ProviderRouteObserver, nothing is called', (
    tester,
  ) async {
    // Arrange
    final log = <String>[];
    await tester.pumpWidget(_app(log: log, hasObserver: false));

    // Act
    await _push(tester: tester, log: log, name: 'detail');
    await _pop(tester);

    // Assert
    expect(log, ['detail dispose']);
  });

  testWidgets('a Provider above the navigator is not tied to a route', (
    tester,
  ) async {
    // Arrange
    final log = <String>[];
    await tester.pumpWidget(
      Provider<_Screen>(
        create: (_) => _Screen(log: log, name: 'app'),
        builder: (context, provider, child) => MaterialApp(
          navigatorObservers: [ProviderRouteObserver()],
          home: _page(log: log, name: 'home'),
        ),
      ),
    );

    // Act
    await _push(tester: tester, log: log, name: 'detail');

    // Assert
    expect(log, ['home hidden']);
  });

  testWidgets('an exception in hidden is reported, the others still run', (
    tester,
  ) async {
    // Arrange
    final log = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        navigatorObservers: [ProviderRouteObserver()],
        home: Provider<_ThrowingHidden>(
          create: (_) => _ThrowingHidden(),
          builder: (context, provider, child) => _page(log: log, name: 'home'),
        ),
      ),
    );

    // Act
    await _push(tester: tester, log: log, name: 'detail');

    // Assert
    expect(
      tester.takeException(),
      isA<StateError>().having((e) => e.message, 'message', 'hidden failed'),
    );
    expect(log, ['home hidden']);
  });
}
