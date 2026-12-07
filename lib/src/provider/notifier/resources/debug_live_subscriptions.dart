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

/// What a [ProviderNotifier] still holds, see [debugLiveSubscriptions].
@immutable
final class DebugLiveSubscriptions {
  /// Stream subscriptions registered with `.store(this)`, not cancelled yet.
  final int subscriptions;

  /// `listenTo` listeners not removed yet.
  final int listenTo;

  /// The counts of what a notifier holds, all 0 by default.
  const DebugLiveSubscriptions({this.subscriptions = 0, this.listenTo = 0});

  /// The sum of [subscriptions] and [listenTo].
  int get total => subscriptions + listenTo;

  /// Whether the notifier holds nothing.
  bool get isEmpty => total == 0;

  @override
  String toString() =>
      '$subscriptions stored subscription(s), $listenTo listenTo '
      'listener(s)';
}

/// The subscriptions and `listenTo` listeners [notifier] still holds.
///
/// Anything left after dispose is a leak, typically a `dispose` override
/// that does not call `super.dispose()`. Always empty outside debug mode.
/// Used by `package:fiber_app/testing.dart`.
DebugLiveSubscriptions debugLiveSubscriptions(
  ProviderNotifier<Object?> notifier,
) {
  if (!kDebugMode) return const DebugLiveSubscriptions();
  final resources = notifierResourcesOf(notifier);
  return DebugLiveSubscriptions(
    subscriptions: resources.subscriptions.length,
    listenTo: resources.listeners.length,
  );
}
