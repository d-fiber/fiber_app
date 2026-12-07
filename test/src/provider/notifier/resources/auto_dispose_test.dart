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

import '../../../../provider/support/state_view.dart';
import '../../../../provider/support/test_watch.dart';

enum _Status { idle, running }

final class _ServerState {
  _Status status = _Status.idle;

  _ServerState();
}

final class _ProviderServer extends ProviderNotifier<_ServerState> {
  _ProviderServer([Stream<_Status>? statuses]) : super(_ServerState()) {
    statuses
        ?.listen((status) {
          state.status = status;
          notifyListeners();
        })
        .store(this);
  }
}

Future<void> deliverTheStreamEvent(WidgetTester tester) =>
    tester.pump(Duration.zero);

Widget _wrap(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: child);

void main() {
  group('AutoDisposeExtension', () {
    testWidgets(
      'a stored stream updates the view, its subscription is cancelled on dispose',
      (tester) async {
        // Arrange
        var cancelled = false;
        final controller = StreamController<_Status>(
          onCancel: () => cancelled = true,
        );
        await tester.pumpWidget(
          _wrap(
            stateView<_ProviderServer, _ServerState>(
              create: () => _ProviderServer(controller.stream),
              builder: (context, provider, state) => provider.watch(
                select: (s) => s.status,
                builder: (s) => Text(s.name),
              ),
            ),
          ),
        );

        // Act
        controller.add(_Status.running);
        await deliverTheStreamEvent(tester);
        await tester.pump();

        // Assert
        expect(find.text('running'), findsOneWidget);

        // Act
        await tester.pumpWidget(const SizedBox());

        // Assert
        expect(cancelled, isTrue);
        unawaited(controller.close());
      },
    );

    test('store after dispose cancels right away', () async {
      // Arrange
      var cancelled = false;
      final controller = StreamController<int>(
        onCancel: () => cancelled = true,
      );
      final provider = _ProviderServer()..dispose();

      // Act
      controller.stream.listen((_) {}).store(provider);
      await Future<void>.delayed(Duration.zero);

      // Assert
      expect(cancelled, isTrue);
      await controller.close();
    });

    test('a cancel that fails is reported to the zone, the other subscriptions are still cancelled', () async {
      // Arrange
      final errors = <Object>[];
      final failing = StreamController<_Status>(
        onCancel: () => throw StateError('cancel failed'),
      );
      final healthy = StreamController<_Status>();

      // Act
      await runZonedGuarded(() async {
        final provider = _ProviderServer();
        failing.stream.listen((_) {}).store(provider);
        healthy.stream.listen((_) {}).store(provider);
        provider.dispose();
        await Future<void>.delayed(Duration.zero);
      }, (error, stack) => errors.add(error));

      // Assert
      expect(errors.single.toString(), contains('cancel failed'));
      expect(healthy.hasListener, isFalse);
      unawaited(failing.close());
      await healthy.close();
    });
  });
}
