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

import 'package:fiber_app/mobile.dart';
import 'package:fiber_app/src/state/notifier/resources/debug_live_subscriptions.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

final class _Counter {
  int value = 0;
}

final class _BusyVM extends ProviderNotifier<_Counter> {
  _BusyVM({required Stream<int> values, required ChangeNotifier other}) : super(_Counter()) {
    values.listen((_) {}).store(this);
    listenTo(source: other, select: (o) => o.hashCode, onChange: (_) {});
  }
}

/// A `dispose` that returns before `super.dispose()`, as one that leaves early when it thinks there is nothing to
/// release.
final class _DisposeWithoutSuperVM extends ProviderNotifier<_Counter> {
  final bool _isReleasing = false;

  _DisposeWithoutSuperVM(Stream<int> values) : super(_Counter()) {
    values.listen((_) {}).store(this);
  }

  @override
  void dispose() {
    if (!_isReleasing) return;
    super.dispose();
  }
}

void main() {
  late List<String> printed;
  late DebugPrintCallback previousPrint;

  setUp(() {
    printed = [];
    previousPrint = debugPrint;
    debugPrint = (message, {wrapWidth}) => printed.add(message ?? '');
    ProviderNotifier.isDebugWarningNotifyAfterDispose = true;
  });

  tearDown(() {
    debugPrint = previousPrint;
    ProviderNotifier.isDebugWarningNotifyAfterDispose = true;
  });

  group('debugLiveSubscriptions', () {
    test('counts what a notifier holds, empty after dispose', () async {
      // Arrange
      final controller = StreamController<int>.broadcast(sync: true);
      final other = ChangeNotifier();
      final vm = _BusyVM(values: controller.stream, other: other);

      // Act
      var live = debugLiveSubscriptions(vm);

      // Assert
      expect(live.subscriptions, 1);
      expect(live.listenTo, 1);
      expect(live.total, 2);
      expect(live.isEmpty, isFalse);
      expect('$live', contains('1 stored subscription(s)'));

      // Act
      vm.dispose();
      live = debugLiveSubscriptions(vm);

      // Assert
      expect(live.isEmpty, isTrue);
      expect(controller.hasListener, isFalse);
      await controller.close();
    });

    test('a dispose without super.dispose() leaks', () async {
      // Arrange
      final controller = StreamController<int>.broadcast(sync: true);

      // Act
      final vm = _DisposeWithoutSuperVM(controller.stream)..dispose();

      // Assert
      expect(debugLiveSubscriptions(vm).subscriptions, 1);
      expect(vm.isDisposed, isFalse);
      await controller.close();
    });
  });
}
