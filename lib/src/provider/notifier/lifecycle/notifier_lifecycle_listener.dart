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

import 'package:fiber_app/src/provider/notifier/provider_notifier.dart';
import 'package:flutter/foundation.dart';

/// Called when a [ProviderNotifier] is created and when it is disposed.
///
/// [created] is `true` when called from the constructor, where the fields
/// of the subclass may not be set yet, and `false` once, on dispose.
typedef DebugNotifierLifecycleListener = void Function(
  ProviderNotifier<Object?> notifier,
  bool created,
);

/// Calls [listener] when a [ProviderNotifier] is created or disposed, for
/// example to find the notifiers a test created and never disposed.
///
/// Returns the function that removes it. Does nothing outside debug mode.
/// Used by `package:fiber_app/testing.dart`.
VoidCallback debugAddNotifierLifecycleListener(
  DebugNotifierLifecycleListener listener,
) {
  if (!kDebugMode) return _doNothing;
  debugNotifierLifecycleListeners.add(listener);
  return () => debugRemoveNotifierLifecycleListener(listener);
}

/// Removes a listener added by [debugAddNotifierLifecycleListener].
void debugRemoveNotifierLifecycleListener(
  DebugNotifierLifecycleListener listener,
) {
  if (!kDebugMode) return;
  debugNotifierLifecycleListeners.remove(listener);
}

void _doNothing() {}
