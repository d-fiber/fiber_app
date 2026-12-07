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

import 'package:fiber_app/src/provider/navigation/top_route_listener.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The listeners of each navigator observer, kept outside it so that its
/// public API stays the one of [NavigatorObserver].
final Expando<Set<TopRouteListener>> _subscribers = Expando(
  'provider route subscribers',
);

/// The subscribers of [observer], in subscription order.
@internal
Set<TopRouteListener> routeSubscribersOf(NavigatorObserver observer) =>
    _subscribers[observer] ??= <TopRouteListener>{};

/// Tells every subscriber of [observer] that the top route changed: first
/// the ones whose route stopped being the top one, then the others.
@internal
void notifyTopRouteChanged(NavigatorObserver observer) {
  final subscribers = _subscribers[observer];
  if (subscribers == null || subscribers.isEmpty) return;
  final snapshot = List.of(subscribers);
  for (final subscriber in snapshot) {
    subscriber(true);
  }
  for (final subscriber in snapshot) {
    subscriber(false);
  }
}
