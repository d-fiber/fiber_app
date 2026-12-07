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

import 'package:fiber_app/src/navigator/runtime/locations/route_state.dart';
import 'package:fiber_app/src/navigator/runtime/matching/route_matcher.dart';
import 'package:fiber_app/src/navigator/runtime/navigation/stack/route_entry.dart';
import 'package:fiber_app/src/navigator/runtime/routes/not_found_view.dart';
import 'package:fiber_app/src/navigator/runtime/routes/view_route.dart';
import 'package:fiber_app/src/navigator/runtime/transitions/navigator_transition.dart';
import 'package:flutter/foundation.dart';

/// Builds the screen of a location: its route, its parameters read from
/// the URL, its animation, opened as its navigation asks.
@internal
final class RouteResolver {
  final RouteMatcher _matcher;
  final NavigatorTransition _transition;
  final RouteViewBuilder? _notFound;

  /// Builds the screens of the routes `matcher` finds, animated with
  /// `transition` when nothing else sets one, and shows `notFound` (or
  /// [NotFoundView]) for a location no route opens.
  RouteResolver({
    required this._matcher,
    required this._transition,
    this._notFound,
  });

  /// The screen of [uri], whose result goes to [completer]. The animation
  /// is [transition], else the one of the view, else the one of the
  /// router. A location no route matches, or whose path parameters cannot
  /// be read, shows the not found screen.
  RouteEntry resolve({
    required Uri uri,
    required NavigatorTransition? transition,
    required Completer<Object?>? completer,
  }) {
    if (_matcher.match(uri) case final match?) {
      final route = match.route;
      final state = match.stateOf(uri);
      if (route.build(state) case final child?) {
        return RouteEntry(
          state: state,
          child: child,
          transition: transition ?? route.transition ?? _transition,
          gesturePop: route.gesturePop,
          completer: completer,
        );
      }
    }
    final missing = RouteState(uri: uri, pathParameters: const {});
    return RouteEntry(
      state: missing,
      child: _notFound?.call(missing) ?? NotFoundView(state: missing),
      transition: transition ?? _transition,
      completer: completer,
    );
  }
}
