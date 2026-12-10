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

import 'package:flutter/foundation.dart';

/// The listeners of one debug event, added in debug mode only.
///
/// Each `debugAdd...Listener` function of the package keeps its listeners
/// here: [add] returns the function that removes the listener, and
/// [forEach] calls them on a copy, so that a listener may remove itself.
///
/// ```dart
/// final listeners = DebugListeners<void Function(String site)>();
/// final remove = listeners.add((site) => debugPrint(site));
/// listeners.forEach((listener) => listener('cart_vm.dart:42:5'));
/// remove();
/// ```
@internal
final class DebugListeners<L extends Function> {
  final List<L> _listeners = [];

  /// Whether no listener is added.
  bool get isEmpty => _listeners.isEmpty;

  /// Adds [listener] and returns the function that removes it.
  ///
  /// The `debugAdd...Listener` functions call it in debug mode only, and
  /// return [doNothing] otherwise.
  VoidCallback add(L listener) {
    _listeners.add(listener);
    return () => remove(listener);
  }

  /// Removes [listener]. Does nothing the second time.
  void remove(L listener) => _listeners.remove(listener);

  /// Calls [call] with each listener, in the order they were added.
  void forEach(void Function(L listener) call) => List.of(_listeners).forEach(call);

  /// The function a `debugAdd...Listener` returns outside debug mode.
  static void doNothing() {}
}
