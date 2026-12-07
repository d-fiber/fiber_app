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
import 'package:fiber_app/src/provider/notifier/lifecycle/notifier_lifecycle_listener.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

final class _Counter {
  int value = 0;
}

final class _LeakyVM extends ProviderNotifier<_Counter> {
  _LeakyVM(Stream<int> values) : super(_Counter()) {
    values.listen((v) {
      state.value = v;
      notifyListeners();
    });
  }
}

void main() {
  late List<String> printed;
  late DebugPrintCallback previousPrint;

  setUp(() {
    printed = [];
    previousPrint = debugPrint;
    debugPrint = (message, {wrapWidth}) => printed.add(message ?? '');
    ProviderNotifier.debugWarnNotifyAfterDispose = true;
  });

  tearDown(() {
    debugPrint = previousPrint;
    ProviderNotifier.debugWarnNotifyAfterDispose = true;
  });

  group('debugAddNotifierLifecycleListener', () {
    test(
      'reports each creation and disposal once, until the listener is removed',
      () async {
        // Arrange
        final events = <_LifecycleEvent>[];
        final remove = debugAddNotifierLifecycleListener(
          (notifier, created) =>
              events.add(_LifecycleEvent(notifier: notifier, created: created)),
        );
        final controller = StreamController<int>.broadcast(sync: true);

        // Act
        final a = _LeakyVM(controller.stream);
        final b = _LeakyVM(controller.stream);
        a.dispose();
        remove();
        b.dispose();

        // Assert
        expect(events.map((e) => e.notifier), [a, b, a]);
        expect(events.map((e) => e.created), [true, true, false]);
        await controller.close();
      },
    );
  });
}

/// A creation or a disposal reported by the lifecycle listener.
final class _LifecycleEvent {
  /// The notifier created or disposed.
  final ProviderNotifier<Object?> notifier;

  /// Whether the notifier was created, `false` when it was disposed.
  final bool created;

  /// The event of [notifier]: [created] or disposed.
  const _LifecycleEvent({required this.notifier, required this.created});
}
