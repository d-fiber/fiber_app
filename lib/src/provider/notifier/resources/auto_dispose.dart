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

import 'package:fiber_app/src/provider/notifier/provider_notifier.dart';

/// Cancels a [StreamSubscription] when its [ProviderNotifier] is disposed.
///
/// Use it on every subscription a notifier starts: one never cancelled
/// keeps calling its listener after the screen closed, and keeps the
/// notifier in memory. Add `.store(this)` after `listen`:
///
/// ```dart
/// Services.variables.status.stream
///     .distinct()
///     .listen((status) {
///       state.status = status;
///       notifyListeners();
///     })
///     .store(this);
/// ```
extension AutoDisposeExtension on StreamSubscription<Object?> {
  /// Cancels this subscription when [provider] is disposed, or right away
  /// if it already is.
  ///
  /// Meant for subscriptions that live as long as the notifier: a stored
  /// subscription is kept until dispose, even after its stream is done. For
  /// a one-off request, use `await stream.first` instead.
  void store<T>(ProviderNotifier<T> provider) {
    if (provider.disposed) {
      unawaited(cancel());
      return;
    }
    notifierResourcesOf(provider).subscriptions.add(this);
  }
}
