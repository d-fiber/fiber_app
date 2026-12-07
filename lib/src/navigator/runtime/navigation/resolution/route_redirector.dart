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

import 'package:fiber_app/src/navigator/runtime/locations/route_state.dart';
import 'package:fiber_app/src/navigator/runtime/matching/route_matcher.dart';
import 'package:fiber_app/src/navigator/runtime/router/app_router_error.dart';
import 'package:flutter/foundation.dart';

/// Sends a navigation elsewhere: returns the location to open instead of
/// [state] (`AppLocations.auth.welcome()`), or `null` to let it through.
typedef RouteRedirect = String? Function(RouteState state);

/// Runs the redirect of the app on a location, as many times as it asks,
/// and stops a redirect that loops.
@internal
final class RouteRedirector {
  /// How many redirects in a row are allowed before giving up.
  static const int maxRedirects = 10;
  final RouteMatcher _matcher;
  final RouteRedirect? _redirect;

  /// Runs `redirect` on the states `matcher` finds; lets every location
  /// through when `redirect` is `null`.
  RouteRedirector({required this._matcher, this._redirect});

  /// The location [uri] ends on after the redirects, `null` when it stays.
  ///
  /// Throws a [RedirectLoopError] after [maxRedirects] redirects in a row.
  Uri? targetOf(Uri uri) {
    final redirect = _redirect;
    if (redirect == null) return null;
    var target = uri;
    for (var count = 0; count < maxRedirects; count++) {
      final next = redirect(_matcher.stateOf(target));
      if (next == null || Uri.parse(next) == target) {
        return target == uri ? null : target;
      }
      target = Uri.parse(next);
    }
    throw RedirectLoopError(uri: uri, maxRedirects: maxRedirects);
  }
}
