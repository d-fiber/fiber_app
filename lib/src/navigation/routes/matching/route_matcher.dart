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

import 'package:fiber_app/src/navigation/locations/route_state.dart';
import 'package:fiber_app/src/navigation/routes/matching/route_match.dart';
import 'package:fiber_app/src/navigation/routes/views/view_route.dart';
import 'package:flutter/foundation.dart';

/// Finds the route of a location among the routes of the app, in their
/// order (the generated routes come most precise path first).
@internal
final class RouteMatcher {
  final List<ViewRoute> _routes;

  /// A matcher of [routes], tried in their order.
  RouteMatcher(List<ViewRoute> routes) : _routes = List.unmodifiable(routes);

  /// The route [uri] opens and its path parameters, `null` when no route
  /// matches.
  RouteMatch? match(Uri uri) {
    final path = uri.path.isEmpty ? '/' : uri.path;
    for (final route in _routes) {
      if (route.pattern.match(path) case final parameters?) {
        return RouteMatch(route: route, pathParameters: parameters);
      }
    }
    return null;
  }

  /// The state of [uri]: its view and path parameters when a route
  /// matches.
  RouteState stateOf(Uri uri) => match(uri)?.stateOf(uri) ?? unmatchedState(uri);
}

/// The state of [uri] when no route opens it: no view, no pattern, no path
/// parameter.
@internal
RouteState unmatchedState(Uri uri) => RouteState(uri: uri, pathParameters: const {});
