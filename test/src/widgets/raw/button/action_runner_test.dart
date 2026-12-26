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

import 'package:fake_async/fake_async.dart';
import 'package:fiber_app/mobile.dart';
import 'package:fiber_app/src/widgets/raw/button/action_runner.dart';
import 'package:flutter_test/flutter_test.dart';

const ActivationFacet _delayed = ActivationFacet(
  loadingDelay: Duration(milliseconds: 100),
  minLoadingDuration: Duration(milliseconds: 500),
);

void main() {
  test('a synchronous action runs at once and never shows the loader', () {
    // Arrange
    final runner = ActionRunner();
    addTearDown(runner.dispose);
    var runs = 0;

    // Act
    runner
      ..run(action: () => runs++, activation: null)
      ..run(action: () => runs++, activation: null);

    // Assert
    expect(runs, 2);
    expect(runner.isLoaderShown, isFalse);
    expect(runner.isBusy(null), isFalse);
  });

  test('nothing runs without an action', () {
    // Arrange
    final runner = ActionRunner();
    addTearDown(runner.dispose);

    // Act
    runner.run(action: null, activation: null);

    // Assert
    expect(runner.isBusy(null), isFalse);
  });

  test('a future blocks the next taps and shows the loader after its delay, for its least time', () {
    fakeAsync((async) {
      // Arrange
      final runner = ActionRunner();
      final done = Completer<void>();
      var runs = 0;
      var changes = 0;
      runner.addListener(() => changes++);

      // Act
      runner.run(
        action: () {
          runs++;
          return done.future;
        },
        activation: _delayed,
      );
      runner.run(action: () => runs++, activation: _delayed);
      final isShownBeforeDelay = runner.isLoaderShown;
      async.elapse(const Duration(milliseconds: 100));
      final isShownAfterDelay = runner.isLoaderShown;
      done.complete();
      async.elapse(const Duration(milliseconds: 100));
      final isHeld = runner.isLoaderShown;
      final isBusyWhileHeld = runner.isBusy(_delayed);
      async.elapse(const Duration(milliseconds: 400));

      // Assert
      expect(runs, 1);
      expect(isShownBeforeDelay, isFalse);
      expect(isShownAfterDelay, isTrue);
      expect(isHeld, isTrue);
      expect(isBusyWhileHeld, isTrue);
      expect(runner.isLoaderShown, isFalse);
      expect(runner.isBusy(_delayed), isFalse);
      expect(changes, 2);
      runner.dispose();
    });
  });

  test('a future that ends before the delay never shows the loader', () {
    fakeAsync((async) {
      // Arrange
      final runner = ActionRunner();
      var changes = 0;
      runner.addListener(() => changes++);

      // Act
      runner.run(action: () => Future<void>.delayed(const Duration(milliseconds: 50)), activation: _delayed);
      async.elapse(const Duration(milliseconds: 300));

      // Assert
      expect(changes, 0);
      expect(runner.isLoaderShown, isFalse);
      runner.dispose();
    });
  });

  test('with no delay, the loader shows at once and leaves with the future', () {
    fakeAsync((async) {
      // Arrange
      final runner = ActionRunner();
      final done = Completer<void>();

      // Act
      runner.run(action: () => done.future, activation: null);
      final isShown = runner.isLoaderShown;
      done.complete();
      async.flushMicrotasks();

      // Assert
      expect(isShown, isTrue);
      expect(runner.isLoaderShown, isFalse);
      runner.dispose();
    });
  });

  test('allowConcurrent runs every tap, dropUntilDone ignores taps without a loader', () {
    fakeAsync((async) {
      // Arrange
      final runner = ActionRunner();
      final done = Completer<void>();
      var concurrent = 0;
      var dropped = 0;

      // Act
      for (var tap = 0; tap < 2; tap++) {
        runner.run(
          action: () {
            concurrent++;
            return done.future;
          },
          activation: const ActivationFacet(asyncPolicy: AsyncPolicy.allowConcurrent),
        );
      }
      final isShownWhenConcurrent = runner.isLoaderShown;
      done.complete();
      async.flushMicrotasks();
      final other = Completer<void>();
      for (var tap = 0; tap < 2; tap++) {
        runner.run(
          action: () {
            dropped++;
            return other.future;
          },
          activation: const ActivationFacet(asyncPolicy: AsyncPolicy.dropUntilDone),
        );
      }
      final isShownWhenDropped = runner.isLoaderShown;
      other.complete();
      async.flushMicrotasks();

      // Assert
      expect(concurrent, 2);
      expect(isShownWhenConcurrent, isFalse);
      expect(dropped, 1);
      expect(isShownWhenDropped, isFalse);
      runner.dispose();
    });
  });

  test('an error of the action reaches the zone, and the loader leaves', () {
    // Arrange
    final errors = <Object>[];
    late ActionRunner runner;

    // Act
    fakeAsync((async) {
      runZonedGuarded(() {
        runner = ActionRunner()..run(action: () => Future<void>.error(StateError('failed')), activation: null);
        async.flushMicrotasks();
      }, (error, stack) => errors.add(error));
    });

    // Assert
    expect(errors.single, isA<StateError>());
    expect(runner.isLoaderShown, isFalse);
    runner.dispose();
  });

  test('a runner disposed while the loader waits shows nothing', () {
    fakeAsync((async) {
      // Arrange
      final runner = ActionRunner();
      final done = Completer<void>();
      var changes = 0;
      runner
        ..addListener(() => changes++)
        ..run(action: () => done.future, activation: _delayed);

      // Act
      runner.dispose();
      async.elapse(const Duration(milliseconds: 200));

      // Assert
      expect(changes, 0);
    });
  });
}
