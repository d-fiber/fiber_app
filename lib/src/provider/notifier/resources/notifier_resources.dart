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

import 'package:fiber_app/src/provider/notifier/resources/select_listener.dart';
import 'package:flutter/foundation.dart';

/// What a `ProviderNotifier` holds and releases when it is disposed: stored
/// stream subscriptions and `listenTo` listeners.
@internal
final class NotifierResources {
  /// The subscriptions registered with `.store(notifier)`.
  final List<StreamSubscription<Object?>> subscriptions = [];

  /// The listeners added by `listenTo`, not removed yet.
  final List<SelectListener<ChangeNotifier, Object?>> listeners = [];

  /// Removes [listener] from its source and from [listeners]. Does nothing
  /// the second time.
  void removeListener(SelectListener<ChangeNotifier, Object?> listener) {
    if (listener.isRemoved) return;
    listener.remove();
    listeners.remove(listener);
  }

  /// Removes the listeners and cancels the subscriptions.
  void release() {
    listeners.toList(growable: false).forEach(removeListener);
    for (final subscription in subscriptions) {
      unawaited(subscription.cancel());
    }
    subscriptions.clear();
  }
}
