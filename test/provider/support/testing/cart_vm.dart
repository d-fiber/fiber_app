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
import 'package:flutter/foundation.dart';

import 'cart_state.dart';

/// The start of the stack frame of [CartVM.toggle] in a notify origin; web
/// stack frames have no class name.
const cartToggleFrame = kIsWeb ? 'toggle (' : 'CartVM.toggle (';

/// A cart whose methods notify once per change, and not at all when nothing
/// changes.
final class CartVM extends ProviderNotifier<CartState> {
  /// An empty cart titled `cart`.
  CartVM() : super(CartState());

  /// Selects the item [i], or unselects it.
  void toggle(int i) {
    state.selected[i] = !state.selected[i];
    notifyListeners();
  }

  /// Toggles the item [i] twice: two notifies, same state.
  void toggleTwice(int i) {
    toggle(i);
    toggle(i);
  }

  /// Renames the cart; does not notify when [title] is the current one.
  void rename(String title) {
    if (title == state.title) return;
    state.title = title;
    notifyListeners();
  }
}
