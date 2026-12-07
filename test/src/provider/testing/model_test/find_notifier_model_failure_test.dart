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
import 'package:fiber_app/testing.dart';
import 'package:flutter/foundation.dart';

import '../../../../provider/support/testing/cart_item.dart';
import '../../../../provider/support/testing/debounced_search_vm.dart';
import '../../../../provider/support/testing/priced_cart_model.dart';
import '../../../../provider/support/testing/priced_cart_vm.dart';

void main() {
  group('findNotifierModelFailure', () {
    test('shrinks a planted bug to the minimal sequence', () async {
      // Act
      final result = await findNotifierModelFailure<PricedCartVM>(
        build: () => PricedCartVM(true),
        actions: pricedCartActions(),
        invariants: pricedCartInvariants,
        runs: 200,
        maxSteps: 40,
        seed: 1,
      );

      // Assert
      final failure = _failureOf(result);
      expect(failure.sequence, ['add', 'add', 'clear']);
      expect(failure.reproducible, isTrue);
      expect(failure.originalLength, greaterThan(3));
      expect(failure.reason, 'invariant #1 failed after step 3 (clear)');
      final message = failure.describe();
      expect(message, contains('Seed: 1 (run '));
      expect(message, contains('Shrunk from ${failure.originalLength} to 3'));
      expect(message, contains('1. add [pick='));
      expect(message, contains('3. clear'));
      expect(message, contains('Re-run with seed: 1'));
      expect(message, contains('total'));
    });

    test('is deterministic for a given seed', () async {
      // Arrange
      Future<ModelTestResult> findBug() =>
          findNotifierModelFailure<PricedCartVM>(
            build: () => PricedCartVM(true),
            actions: pricedCartActions(),
            invariants: pricedCartInvariants,
            runs: 200,
            seed: 3,
          );
      Future<ModelTestResult> runCorrectCart() =>
          findNotifierModelFailure<PricedCartVM>(
            build: PricedCartVM.new,
            actions: pricedCartActions(),
            runs: 10,
            seed: 3,
          );

      // Act
      final a = _failureOf(await findBug());
      final b = _failureOf(await findBug());
      final passing1 = await runCorrectCart();
      final passing2 = await runCorrectCart();

      // Assert
      expect(a.run, b.run);
      expect(a.originalLength, b.originalLength);
      expect(a.steps, b.steps);
      expect(a.describe(), b.describe());
      expect(passing1.steps, passing2.steps);
      expect(passing1.failure, isNull);
    });

    test('chooses and reports a random seed when none is given', () async {
      // Act
      final result = await findNotifierModelFailure<PricedCartVM>(
        build: PricedCartVM.new,
        actions: pricedCartActions(),
        runs: 2,
      );

      // Assert
      expect(result.failure, isNull);
      expect(result.runs, 2);
    });

    test('an action that throws fails, shrunk to that action alone', () async {
      // Act
      final result = await findNotifierModelFailure<PricedCartVM>(
        build: PricedCartVM.new,
        actions: [
          ...pricedCartActions(),
          NotifierAction(
            name: 'toggle 3rd',
            run: (notifier, random) => notifier.toggle(2),
          ),
        ],
        seed: 2,
      );

      // Assert
      final failure = _failureOf(result);
      expect(failure.reason, matches(RegExp(r'step \d+ \(toggle 3rd\) threw')));
      expect(failure.details, contains('RangeError'));
      expect(failure.sequence, [
        'toggle 3rd',
      ], reason: 'toggle(2) on an empty cart is enough');
    });

    test('async actions with fakeAsync: a notify after dispose is replayed '
        'and shrunk', () async {
      // Act
      final result = await findNotifierModelFailure<_LateVM>(
        build: _LateVM.new,
        actions: [
          NotifierAction(
            name: 'load',
            run: (notifier, random) => unawaited(notifier.load()),
          ),
        ],
        fakeAsync: true,
        runs: 5,
        seed: 1,
      );

      // Assert
      final failure = _failureOf(result);
      expect(failure.reason, 'notifyListeners() after dispose');
      expect(failure.details, contains('LateVM.notifyListeners()'));
      expect(failure.details, contains('LateVM.load'));
      expect(
        failure.reproducible,
        isTrue,
        reason:
            'every notify after dispose is seen, not only the first of '
            'its line',
      );
      expect(failure.sequence, ['load']);
      expect(failure.describe(), contains('Shrunk from'));
    });

    test('a notify after dispose is shrunk among other actions, and found '
        'again by another search', () async {
      // Arrange
      Future<ModelTestResult> findAmongNoops() =>
          findNotifierModelFailure<_LateVM>(
            build: _LateVM.new,
            actions: [
              NotifierAction(
                name: 'noop',
                run: (notifier, random) {},
                weight: 5,
              ),
              NotifierAction(
                name: 'load',
                run: (notifier, random) => unawaited(notifier.load()),
                when: (vm) => true,
              ),
            ],
            fakeAsync: true,
            maxSteps: 20,
            seed: 3,
          );
      Future<ModelTestResult> findAlone() => findNotifierModelFailure<_LateVM>(
        build: _LateVM.new,
        actions: [
          NotifierAction(
            name: 'load',
            run: (notifier, random) => unawaited(notifier.load()),
          ),
        ],
        fakeAsync: true,
        runs: 1,
        seed: 1,
      );

      // Act
      final failure = _failureOf(await findAmongNoops());
      final again = _failureOf(await findAlone());

      // Assert
      expect(failure.reason, 'notifyListeners() after dispose');
      expect(failure.reproducible, isTrue);
      expect(failure.sequence, ['load']);
      expect(again.reproducible, isTrue);
    });

    group('checkLeaks', () {
      test('a child notifier never disposed fails, shrunk', () async {
        // Act
        final result = await findNotifierModelFailure<_ParentVM>(
          build: () => _ParentVM(true),
          actions: [
            NotifierAction(
              name: 'inc',
              run: (notifier, random) => notifier.inc(),
            ),
            NotifierAction(
              name: 'open',
              run: (notifier, random) => notifier.open(),
            ),
          ],
          checkLeaks: true,
          seed: 1,
        );

        // Assert
        final failure = _failureOf(result);
        expect(failure.reason, 'leak after dispose (checkLeaks)');
        expect(failure.details, contains('ChildVM#'));
        expect(failure.details, contains('was created and never disposed'));
        expect(failure.sequence, ['open']);
      });

      test('a dispose() without super.dispose() fails', () async {
        // Act
        final result = await findNotifierModelFailure<_BrokenVM>(
          build: _BrokenVM.new,
          actions: [NotifierAction(name: 'noop', run: (notifier, random) {})],
          checkLeaks: true,
          runs: 1,
          seed: 1,
        );

        // Assert
        final failure = _failureOf(result);
        expect(failure.reason, 'leak after dispose (checkLeaks)');
        expect(failure.details, contains('BrokenVM#'));
        expect(failure.sequence, isEmpty);
      });

      test('children disposed: passes', () async {
        // Act
        final result = await findNotifierModelFailure<_ParentVM>(
          build: _ParentVM.new,
          actions: [
            NotifierAction(
              name: 'inc',
              run: (notifier, random) => notifier.inc(),
            ),
            NotifierAction(
              name: 'open',
              run: (notifier, random) => notifier.open(),
            ),
          ],
          checkLeaks: true,
          runs: 20,
          seed: 1,
        );

        // Assert
        expect(result.failure, isNull);
      });

      test('off by default', () async {
        // Act
        final result = await findNotifierModelFailure<_ParentVM>(
          build: () => _ParentVM(true),
          actions: [
            NotifierAction(
              name: 'open',
              run: (notifier, random) => notifier.open(),
            ),
          ],
          runs: 5,
          seed: 1,
        );

        // Assert
        expect(result.failure, isNull);
      });
    });

    test('an error reported to FlutterError fails, shrunk', () async {
      // Act
      final result = await findNotifierModelFailure<_SaveVM>(
        build: _SaveVM.new,
        actions: [
          NotifierAction(
            name: 'inc',
            run: (notifier, random) => notifier.inc(),
          ),
          NotifierAction(
            name: 'save',
            run: (notifier, random) => notifier.save(),
          ),
        ],
        seed: 4,
      );

      // Assert
      final failure = _failureOf(result);
      expect(failure.reason, startsWith('unhandled error after step'));
      expect(failure.details, contains('save failed with count 2'));
      expect(failure.sequence, ['inc', 'inc', 'save']);
    });

    test('a timer still active after dispose (fakeAsync)', () async {
      // Act
      final result = await findNotifierModelFailure<_PollingVM>(
        build: _PollingVM.new,
        actions: [
          NotifierAction(
            name: 'poll',
            run: (notifier, random) => notifier.startPolling(),
          ),
          NotifierAction(name: 'noop', run: (notifier, random) {}),
        ],
        fakeAsync: true,
        seed: 1,
      );

      // Assert
      final failure = _failureOf(result);
      expect(
        failure.reason,
        startsWith('1 timer(s) still active after dispose'),
      );
      expect(failure.sequence, ['poll']);
    });

    test('a step awaiting a future that never completes (fakeAsync)', () async {
      // Arrange
      final never = Completer<void>();

      // Act
      final result = await findNotifierModelFailure<PricedCartVM>(
        build: PricedCartVM.new,
        actions: [
          NotifierAction(name: 'hang', run: (notifier, random) => never.future),
        ],
        fakeAsync: true,
        runs: 1,
        seed: 1,
      );

      // Assert
      final failure = _failureOf(result);
      expect(failure.reason, startsWith('a step never completed'));
      expect(failure.sequence, ['hang']);
    });

    test('maxElapse lets the debounce fire, so an invariant broken only once '
        'time advances is found', () async {
      // Act
      final result = await findNotifierModelFailure<DebouncedSearchVM>(
        build: DebouncedSearchVM.new,
        actions: [
          NotifierAction(
            name: 'type',
            run: (notifier, random) => notifier.type('x'),
          ),
        ],
        invariants: [(vm) => expect(vm.applied, '')],
        fakeAsync: true,
        maxElapse: const Duration(seconds: 1),
        seed: 1,
      );

      // Assert
      final failure = _failureOf(result);
      expect(failure.sequence, ['type']);
      expect(failure.reason, contains('ms later'));
    });

    test(
      'uselessNotifySnapshot catches a notify that changed nothing',
      () async {
        // Act
        final result = await findNotifierModelFailure<PricedCartVM>(
          build: PricedCartVM.new,
          actions: [
            NotifierAction(
              name: 'add',
              run: (notifier, random) => notifier.add(CartItem(1)),
            ),
            NotifierAction(
              name: 'rename',
              run: (notifier, random) =>
                  notifier.rename(random.pick(['cart', 'x'])),
            ),
          ],
          uselessNotifySnapshot: (vm) => [
            vm.state.title,
            for (final item in vm.state.items) item.price,
          ],
          seed: 1,
        );

        // Assert
        final failure = _failureOf(result);
        expect(
          failure.reason,
          startsWith('useless notifyListeners() after step'),
        );
        expect(failure.details, contains('rename'));
        expect(
          failure.sequence,
          everyElement('rename'),
          reason: "rename('cart') alone, or rename('x') twice",
        );
        expect(failure.sequence.length, lessThanOrEqualTo(2));
      },
    );
  });
}

/// The failure of [result]; fails the test when every run passed.
ModelTestFailure _failureOf(ModelTestResult result) {
  final failure = result.failure;
  if (failure == null) {
    fail('Expected a failing run');
  }
  return failure;
}

/// A notifier owned by [_ParentVM], holding a stored subscription.
final class _ChildVM extends ProviderNotifier<int> {
  _ChildVM(Stream<int> ticks) : super(0) {
    ticks.listen((_) {}).store(this);
  }
}

/// Opens child notifiers; with [isLeaking], forgets to dispose them.
final class _ParentVM extends ProviderNotifier<List<_ChildVM>> {
  final bool isLeaking;
  final _ticks = StreamController<int>.broadcast();
  int count = 0;

  _ParentVM([this.isLeaking = false]) : super([]);

  void inc() {
    count++;
    notifyListeners();
  }

  void open() {
    state.add(_ChildVM(_ticks.stream));
    notifyListeners();
  }

  @override
  void dispose() {
    if (!isLeaking) {
      for (final child in state) {
        child.dispose();
      }
    }
    unawaited(_ticks.close());
    super.dispose();
  }
}

/// A `dispose` override that forgets `super.dispose()`.
final class _BrokenVM extends ProviderNotifier<int> {
  _BrokenVM() : super(0) {
    StreamController<int>.broadcast().stream.listen((_) {}).store(this);
  }

  @override
  // ignore: must_call_super
  void dispose() {}
}

/// Notifies after a delay, without checking `disposed`.
final class _LateVM extends ProviderNotifier<List<int>> {
  _LateVM() : super([]);

  Future<void> load() async {
    await Future<void>.delayed(const Duration(seconds: 1));
    state.add(1);
    notifyListeners();
  }
}

/// A save that reports its error to `FlutterError` once `count >= 2`.
final class _SaveVM extends ProviderNotifier<List<int>> {
  int count = 0;

  _SaveVM() : super([]);

  void inc() {
    count++;
    notifyListeners();
  }

  Future<void> save() async {
    await Future<void>.delayed(Duration.zero);
    if (count >= 2) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: StateError('save failed with count $count'),
        ),
      );
    }
  }
}

/// Starts a periodic timer it never cancels.
final class _PollingVM extends ProviderNotifier<List<int>> {
  int ticks = 0;

  _PollingVM() : super([]);

  void startPolling() {
    Timer.periodic(const Duration(seconds: 1), (_) => ticks++);
  }
}
