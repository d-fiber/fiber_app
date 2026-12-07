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

import 'package:fiber_app/testing.dart';

import '../../../../provider/support/testing/cart_vm.dart';
import '../../../../provider/support/testing/failure_message.dart';

void main() {
  group('notifierTest', () {
    notifierTest<CartVM>(
      'counts the notifies of act and runs verify',
      build: CartVM.new,
      act: (vm) => vm.toggle(1),
      expectNotifies: 1,
      verify: (vm) => expect(vm.state.selected, [false, true, false]),
    );

    notifierTest<CartVM>(
      'accepts a matcher, and an async act',
      build: CartVM.new,
      act: (vm) async {
        await Future<void>.delayed(Duration.zero);
        vm.toggleTwice(0);
      },
      expectNotifies: greaterThan(1),
    );

    notifierTest<CartVM>(
      'a ProviderNotifier disposed by act is not disposed again',
      build: CartVM.new,
      act: (vm) => vm.dispose(),
      expectNotifies: 0,
      verify: (vm) => expect(vm.disposed, isTrue),
    );

    test('a wrong count lists the notifying methods', () async {
      // Arrange
      Future<void> twoNotifies() => runNotifierTest<CartVM>(
        build: CartVM.new,
        act: (vm) => vm.toggleTwice(0),
        expectNotifies: 1,
      );
      Future<void> noNotify() => runNotifierTest<CartVM>(
        build: CartVM.new,
        act: (vm) => vm.rename('cart'),
        expectNotifies: 1,
      );

      // Act
      final tooMany = await failureMessageOf(twoNotifies());
      final none = await failureMessageOf(noNotify());

      // Assert
      expect(
        tooMany,
        allOf(
          startsWith('Expected notifyListeners() calls during act: <1>'),
          contains('Actual: 2, from:'),
          contains('    ${cartToggleFrame}cart_vm.dart:'),
        ),
      );
      expect(none, contains('Actual: 0'));
    });

    test('disposes the notifier unless dispose is false', () async {
      // Arrange
      late CartVM disposed;
      late CartVM kept;

      // Act
      await runNotifierTest<CartVM>(build: () => disposed = CartVM());
      await runNotifierTest<CartVM>(
        build: () => kept = CartVM(),
        dispose: false,
      );

      // Assert
      expect(disposed.disposed, isTrue);
      expect(kept.disposed, isFalse);
    });
  });
}
