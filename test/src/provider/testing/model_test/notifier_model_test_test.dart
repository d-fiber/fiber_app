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

import '../../../../provider/support/testing/debounced_search_vm.dart';
import '../../../../provider/support/testing/failure_message.dart';
import '../../../../provider/support/testing/priced_cart_model.dart';
import '../../../../provider/support/testing/priced_cart_vm.dart';

void main() {
  group('notifierModelTest', () {
    notifierModelTest<PricedCartVM>(
      'a correct cart keeps its invariants',
      build: PricedCartVM.new,
      actions: pricedCartActions(),
      invariants: pricedCartInvariants,
      runs: 50,
      maxSteps: 20,
      seed: 1,
    );

    notifierModelTest<DebouncedSearchVM>(
      'fakeAsync + maxElapse: nothing typed is applied before its debounce',
      build: DebouncedSearchVM.new,
      actions: [
        NotifierAction(
          name: 'type',
          run: (notifier, random) =>
              notifier.type(random.pick(['a', 'b', 'c'])),
        ),
        NotifierAction(
          name: 'wait',
          run: (notifier, random) =>
              Future<void>.delayed(const Duration(milliseconds: 400)),
        ),
      ],
      invariants: [
        (vm) => expect(['', 'a', 'b', 'c'], contains(vm.applied)),
      ],
      fakeAsync: true,
      maxElapse: const Duration(milliseconds: 600),
      runs: 30,
      seed: 1,
    );
  });

  group('runNotifierModelTest', () {
    test('fails the test with the seed and the minimal sequence', () async {
      // Act
      final message = await failureMessageOf(
        runNotifierModelTest<PricedCartVM>(
          build: () => PricedCartVM(true),
          actions: pricedCartActions(),
          invariants: pricedCartInvariants,
          runs: 200,
          seed: 7,
        ),
      );

      // Assert
      expect(message, startsWith('notifierModelTest failed: invariant #1'));
      expect(message, contains('Seed: 7'));
      expect(message, contains('to 3 steps'));
    });
  });
}
