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

import 'cart_item.dart';
import 'priced_cart_state.dart';

/// A cart keeping its total up to date incrementally.
///
/// With [isBuggy], [clear] forgets to reset the total when the cart has 2
/// items or more: the planted bug a model test must find and shrink to
/// `add, add, clear`.
final class PricedCartVM extends ProviderNotifier<PricedCartState> {
  /// Whether [clear] has the planted bug.
  final bool isBuggy;

  /// An empty cart, correct unless [isBuggy].
  PricedCartVM([this.isBuggy = false]) : super(PricedCartState());

  /// Adds [item] and its price.
  void add(CartItem item) {
    state.items.add(item);
    state.total += item.price;
    notifyListeners();
  }

  /// Selects the item [i], or unselects it.
  void toggle(int i) {
    state.items[i].isSelected = !state.items[i].isSelected;
    notifyListeners();
  }

  /// Renames the cart, notifying even when [title] is the current one.
  void rename(String title) {
    state.title = title;
    notifyListeners();
  }

  /// Empties the cart.
  void clear() {
    if (!isBuggy || state.items.length < 2) {
      state.total = 0;
    }
    state.items.clear();
    notifyListeners();
  }
}
