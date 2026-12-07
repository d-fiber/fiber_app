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
import 'package:fiber_app/src/provider/notifier/lifecycle/notify_after_dispose.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

final class _ServerState {
  String status = 'idle';

  _ServerState();
}

final class ProviderLeaky extends ProviderNotifier<_ServerState> {
  ProviderLeaky(Stream<String> statuses) : super(_ServerState()) {
    statuses.listen((s) {
      state.status = s;
      notifyListeners();
    });
  }
}

final class _ProviderClean extends ProviderNotifier<_ServerState> {
  _ProviderClean(Stream<String> statuses) : super(_ServerState()) {
    statuses
        .listen((s) {
          state.status = s;
          notifyListeners();
        })
        .store(this);
  }
}

final class ProviderLoading extends ProviderNotifier<_ServerState> {
  ProviderLoading() : super(_ServerState());

  Future<void> load(Future<String> fetch) async {
    state.status = await fetch;
    notifyListeners();
  }
}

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

final class _AbState {
  int a = 0;
}

final class P extends ProviderNotifier<_AbState> {
  P() : super(_AbState());

  void touch() => notifyListeners();
}

final class Other extends ProviderNotifier<int> {
  Other() : super(0);

  void bump() => notifyListeners();
}

void main() {
  late List<String> printed;
  late DebugPrintCallback previousPrint;

  void capturePrintsAndEnableTheWarning() {
    printed = [];
    previousPrint = debugPrint;
    debugPrint = (message, {wrapWidth}) => printed.add(message ?? '');
    ProviderNotifier.debugWarnNotifyAfterDispose = true;
  }

  void restorePrintsAndTheWarning() {
    debugPrint = previousPrint;
    ProviderNotifier.debugWarnNotifyAfterDispose = true;
  }

  group('the notify-after-dispose warning', () {
    setUp(capturePrintsAndEnableTheWarning);
    tearDown(restorePrintsAndTheWarning);

    test(
      'a forgotten subscription is reported with its location, once',
      () async {
        // Arrange
        final controller = StreamController<String>.broadcast(sync: true);
        final provider = ProviderLeaky(controller.stream)..dispose();

        // Act
        controller
          ..add('running')
          ..add('stopped');

        // Assert
        expect(printed, hasLength(1), reason: 'the same line is reported once');
        expect(
          printed.single,
          contains('ProviderLeaky.notifyListeners() was called after dispose'),
        );
        expect(printed.single, contains('notify_after_dispose_test.dart:47'));
        expect(printed.single, contains('.store(this)'));
        expect(provider.state.status, 'stopped', reason: 'the leak is real');
        await controller.close();
      },
    );

    test('a stored subscription is cancelled: nothing reported', () async {
      // Arrange
      final controller = StreamController<String>.broadcast(sync: true);
      _ProviderClean(controller.stream).dispose();

      // Act
      controller.add('running');

      // Assert
      expect(printed, isEmpty);
      expect(controller.hasListener, isFalse);
      await controller.close();
    });

    test('the warning can be turned off', () async {
      // Arrange
      ProviderNotifier.debugWarnNotifyAfterDispose = false;
      final controller = StreamController<String>.broadcast(sync: true);
      ProviderLeaky(controller.stream).dispose();

      // Act
      controller.add('running');

      // Assert
      expect(printed, isEmpty);
      await controller.close();
    });

    test(
      'an async method completing after dispose: both causes are listed',
      () async {
        // Arrange
        final completer = Completer<String>();
        final provider = ProviderLoading();
        final loading = provider.load(completer.future);
        provider.dispose();

        // Act
        completer.complete('done');
        await loading;

        // Assert
        expect(printed, hasLength(1));
        final message = printed.single;
        expect(message, contains('ProviderLoading.load'));
        expect(message, contains('an async method completed after dispose'));
        expect(message, contains('if (disposed) return;'));
        expect(message, contains('.store(this)'));
        expect(message, isNot(contains('most likely')));
      },
    );
  });

  group('debugAddNotifyAfterDisposeListener', () {
    setUp(capturePrintsAndEnableTheWarning);
    tearDown(restorePrintsAndTheWarning);

    test('the listener fires on every notify after dispose, the warning is printed once per line', () async {
      // Arrange
      final calls = <_NotifyAfterDispose>[];
      final remove = debugAddNotifyAfterDisposeListener(
        (notifier, site) =>
            calls.add(_NotifyAfterDispose(notifier: notifier, site: site)),
      );
      addTearDown(remove);
      final controller = StreamController<int>.broadcast(sync: true);
      final vm = _LeakyVM(controller.stream)..dispose();

      // Act
      controller
        ..add(1)
        ..add(2)
        ..add(3);

      // Assert
      expect(calls, hasLength(3));
      expect(calls.every((c) => identical(c.notifier, vm)), isTrue);
      expect(calls.first.site, contains('notify_after_dispose_test.dart:80'));
      expect(calls.map((c) => c.site).toSet(), hasLength(1));
      expect(
        printed,
        hasLength(1),
        reason: 'the printed warning stays de-duplicated per site',
      );

      // Act
      _LeakyVM(controller.stream).dispose();
      controller.add(4);

      // Assert
      expect(
        calls,
        hasLength(3 + 2),
        reason:
            'a second notifier on the same line: the listener fires for '
            'both leaky notifiers',
      );
      expect(
        printed,
        hasLength(1),
        reason: 'the warning is not printed again for the same line',
      );
      await controller.close();
    });

    test('fires even when the warning is turned off', () async {
      // Arrange
      ProviderNotifier.debugWarnNotifyAfterDispose = false;
      var count = 0;
      final remove = debugAddNotifyAfterDisposeListener(
        (notifier, site) => count++,
      );
      addTearDown(remove);
      final controller = StreamController<int>.broadcast(sync: true);
      _LeakyVM(controller.stream).dispose();

      // Act
      controller.add(1);

      // Assert
      expect(count, 1);
      expect(printed, isEmpty);
      await controller.close();
    });

    test('a removed listener is no longer called', () async {
      // Arrange
      var count = 0;
      void listener(ProviderNotifier<Object?> notifier, String site) => count++;
      debugAddNotifyAfterDisposeListener(listener);
      debugRemoveNotifyAfterDisposeListener(listener);
      final remove = debugAddNotifyAfterDisposeListener(listener);
      remove();
      final controller = StreamController<int>.broadcast(sync: true);
      _LeakyVM(controller.stream).dispose();

      // Act
      controller.add(1);

      // Assert
      expect(count, 0);
      await controller.close();
    });
  });

  test('the notify-after-dispose warning names the listener that notified, not the source', () {
    // Arrange
    final other = Other();
    final p = P();
    other.addListener(p.touch);
    p.dispose();
    final logs = <String>[];
    final previous = debugPrint;
    debugPrint = (message, {wrapWidth}) => logs.add(message ?? '');

    // Act
    try {
      other.bump();
    } finally {
      debugPrint = previous;
    }

    // Assert
    expect(logs, hasLength(1));
    expect(logs.single, contains('P.touch'));
    expect(logs.single, isNot(contains('Other.bump')));
    other.dispose();
  });
}

/// A notify after dispose seen by the listener: the [notifier] and the
/// [site] of the call.
final class _NotifyAfterDispose {
  /// The disposed notifier that notified.
  final ProviderNotifier<Object?> notifier;

  /// Where the notify was called.
  final String site;

  /// The notify of [notifier] after its dispose, at [site].
  const _NotifyAfterDispose({required this.notifier, required this.site});
}
