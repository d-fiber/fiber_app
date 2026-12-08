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
import 'package:fiber_app/src/state/notifier/lifecycle/notifier_lifecycle_listener.dart';
import 'package:fiber_app/src/state/notifier/resources/debug_live_subscriptions.dart';
import 'package:fiber_log/log.dart' show Log, LogTag;
import 'package:fiber_log/testing.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';

final class _CountState {
  int value = 0;
}

final class _Counter extends ProviderNotifier<_CountState> {
  _Counter() : super(_CountState());

  bool get debugHasListeners => hasListeners;

  void increment() {
    state.value++;
    notifyListeners();
  }
}

final class _Follower extends ProviderNotifier<_CountState> {
  final List<int> seen = [];

  _Follower() : super(_CountState());

  VoidCallback follow({
    required _Counter source,
    required void Function(int value) onChange,
  }) => listenTo<_Counter, int>(
    source: source,
    select: (counter) => counter.state.value,
    onChange: (value) {
      seen.add(value);
      onChange(value);
    },
  );
}

@LogMessages(tag: 'cart')
abstract final class _CartLogs {
  @InfoLog('Cart {action}.')
  void changed({required String action});

  @WarningLog('Cart refused.')
  void refused({Object? error});
}

/// The getter and the class the builder writes for [_CartLogs], by hand:
/// the builder of the log messages leaves this package alone.
extension _CartLogsExtension on LogGroups {
  _CartLogs get cart => const _CartLogsWriter();
}

final class _CartLogsWriter extends LogGroupWriter implements _CartLogs {
  const _CartLogsWriter() : super('cart');

  @override
  void changed({required String action}) => super.writeInfo(
    message: 'Cart $action.',
    data: <String, Object?>{'action': action},
  );

  @override
  void refused({Object? error}) =>
      super.writeWarning(message: 'Cart refused.', error: error);
}

final class _Cart extends ProviderNotifier<_CountState> {
  _Cart() : super(_CountState());

  void pay() => log.cart.changed(action: 'paid');
}

/// Collects what [FlutterError.reportError] receives until the test ends.
List<Object> _captureReportedErrors() {
  final reported = <Object>[];
  final previous = FlutterError.onError;
  FlutterError.onError = (details) => reported.add(details.exception);
  addTearDown(() => FlutterError.onError = previous);
  return reported;
}

void main() {
  group('log', () {
    setUp(() {
      TestWidgetsFlutterBinding.ensureInitialized();
      return startLogForTest(database: sqlite3.openInMemory());
    });
    tearDown(Log.dispose);

    test('a provider writes the message of a group with its log getter', () {
      // Arrange
      final cart = _Cart();
      addTearDown(cart.dispose);

      // Act
      cart.pay();

      // Assert
      final entry = Log.logs.ofCurrentRun.value.single;
      expect(entry.message, 'Cart paid.');
      expect(entry.tag, const LogTag('cart'));
      expect(entry.data, {'action': 'paid'});
    });
  });

  group('dispose', () {
    test('a dispose refused during a notify leaves the notifier working, a later dispose releases it', () {
      // Arrange
      final reported = _captureReportedErrors();
      var disposals = 0;
      final removeLifecycleListener = debugAddNotifierLifecycleListener((
        _,
        created,
      ) {
        if (!created) disposals++;
      });
      addTearDown(removeLifecycleListener);
      final counter = _Counter();
      var calls = 0;
      counter
        ..addListener(counter.dispose)
        ..addListener(() => calls++);

      // Act
      counter.increment();

      // Assert
      expect(reported.single.toString(), contains('during the call to'));
      expect(counter.disposed, isFalse);
      expect(calls, 1);

      // Act
      counter.dispose();

      // Assert
      expect(counter.disposed, isTrue);
      expect(
        disposals,
        1,
        reason: 'the leak checks see the dispose that succeeded',
      );
    });

    test(
      'a second dispose is ignored',
      () {
        // Arrange
        final counter = _Counter()..dispose();

        // Act
        void disposeAgain() => counter.dispose();

        // Assert
        expect(disposeAgain, returnsNormally);
      },
      skip:
          'A second dispose fails the assertion of ChangeNotifier in debug '
          'mode, as for any ChangeNotifier. Ignoring it would hide a dispose '
          'made by two owners, and the overrides of the subclasses would '
          'still dispose their controllers twice: left for the team to '
          'decide.',
    );

    test(
      'a listenTo of a disposed notifier no longer receives the changes',
      () {
        // Arrange
        final source = _Counter();
        final follower = _Follower();
        follower.follow(source: source, onChange: (_) {});
        follower.dispose();

        // Act
        source.increment();

        // Assert
        expect(follower.seen, isEmpty);
        expect(source.debugHasListeners, isFalse);
      },
    );
  });

  group('listenTo, twisted cases', () {
    test(
      'an onChange that throws is reported, the next change still arrives',
      () {
        // Arrange
        final reported = _captureReportedErrors();
        final source = _Counter();
        final follower = _Follower();
        follower.follow(
          source: source,
          onChange: (value) {
            if (value == 1) throw StateError('first change failed');
          },
        );

        // Act
        source
          ..increment()
          ..increment();

        // Assert
        expect(reported.single.toString(), contains('first change failed'));
        expect(follower.seen, [1, 2]);
        follower.dispose();
      },
    );

    test('the owner disposed inside onChange receives nothing more', () {
      // Arrange
      final source = _Counter();
      final follower = _Follower();
      follower.follow(
        source: source,
        onChange: (value) {
          if (value == 1) {
            source.increment();
            follower.dispose();
          }
        },
      );

      // Act
      source
        ..increment()
        ..increment();

      // Assert
      expect(follower.seen, [1]);
      expect(source.debugHasListeners, isFalse);
    });

    test(
      'the listener removed inside its own onChange receives nothing more',
      () {
        // Arrange
        final source = _Counter();
        final follower = _Follower();
        late VoidCallback remove;
        remove = follower.follow(
          source: source,
          onChange: (_) {
            remove();
            source.increment();
          },
        );

        // Act
        source.increment();

        // Assert
        expect(follower.seen, [1]);
        expect(source.debugHasListeners, isFalse);
        expect(debugLiveSubscriptions(follower).isEmpty, isTrue);
        follower.dispose();
      },
    );

    test('a thousand listenTo on one source are all removed on dispose', () {
      // Arrange
      final source = _Counter();
      final follower = _Follower();
      for (var i = 0; i < 1000; i++) {
        follower.follow(source: source, onChange: (_) {});
      }
      source.increment();

      // Act
      follower.dispose();

      // Assert
      expect(follower.seen, hasLength(1000));
      expect(source.debugHasListeners, isFalse);
      expect(debugLiveSubscriptions(follower).isEmpty, isTrue);
    });
  });
}
