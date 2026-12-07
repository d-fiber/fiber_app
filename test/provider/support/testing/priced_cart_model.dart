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

import 'cart_item.dart';
import 'priced_cart_vm.dart';

/// The actions of a model test of [PricedCartVM].
List<NotifierAction<PricedCartVM>> pricedCartActions() => [
  NotifierAction(
    name: 'add',
    run: (notifier, random) => notifier.add(CartItem(random.pick([1, 2, 5]))),
  ),
  NotifierAction(
    name: 'toggle',
    run: (notifier, random) =>
        notifier.toggle(random.index(notifier.state.items.length)),
    when: (vm) => vm.state.items.isNotEmpty,
  ),
  NotifierAction(
    name: 'rename',
    run: (notifier, random) => notifier.rename(random.string()),
  ),
  NotifierAction(name: 'clear', run: (notifier, random) => notifier.clear()),
];

/// The invariant of [PricedCartVM]: the total is the sum of the prices.
final pricedCartInvariants = <NotifierInvariant<PricedCartVM>>[
  (vm) => expect(
    vm.state.total,
    vm.state.items.fold<int>(0, (sum, item) => sum + item.price),
    reason: 'total',
  ),
];
