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

import 'package:fiber_app/src/navigation/router/app_router.dart';
import 'package:fiber_app/src/navigation/transitions/navigator_transition.dart';

/// How a typed method of `context.navigator` opens its screen.
///
/// Each mode opens the screen itself, so a new mode comes with its way of
/// opening and no caller has to learn about it:
///
/// ```dart
/// RouteMode.replace.open<void>(router: router, location: '/store');
/// ```
enum RouteMode {
  /// On top of the current screen (`context.navigator.store(...)`).
  push(_push),

  /// In place of the current screen (`context.navigator.replace.store(...)`).
  replace(_replace),

  /// Alone, every other screen closed (`context.navigator.reset.app()`).
  reset(_reset);

  /// How this mode opens a location.
  final Future<T?> Function<T extends Object?>({
    required AppRouter router,
    required String location,
    required NavigatorTransition? transition,
  })
  _opener;

  /// The mode that opens a location with [_opener].
  const RouteMode(this._opener);

  /// Opens [location] with [router], animated with [transition] (the one
  /// of the screen when `null`), and completes with the result of the
  /// screen, `null` for [reset].
  Future<T?> open<T extends Object?>({
    required AppRouter router,
    required String location,
    NavigatorTransition? transition,
  }) => _opener<T>(router: router, location: location, transition: transition);

  /// Opens [location] on top of the current screen.
  static Future<T?> _push<T extends Object?>({
    required AppRouter router,
    required String location,
    required NavigatorTransition? transition,
  }) => router.push<T>(location: location, transition: transition);

  /// Opens [location] in place of the current screen.
  static Future<T?> _replace<T extends Object?>({
    required AppRouter router,
    required String location,
    required NavigatorTransition? transition,
  }) => router.replace<T>(location: location, transition: transition);

  /// Opens [location] alone, which gives no result back.
  static Future<T?> _reset<T extends Object?>({
    required AppRouter router,
    required String location,
    required NavigatorTransition? transition,
  }) {
    router.go(location: location, transition: transition);
    return Future<T?>.value();
  }
}
