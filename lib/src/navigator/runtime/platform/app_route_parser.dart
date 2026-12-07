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

import 'package:fiber_app/src/navigator/runtime/navigation/navigation_intent.dart';
import 'package:fiber_app/src/navigator/runtime/navigation/resolution/route_redirector.dart';
import 'package:fiber_app/src/navigator/runtime/navigation/resolution/route_resolver.dart';
import 'package:fiber_app/src/navigator/runtime/navigation/stack/route_stack.dart';
import 'package:fiber_app/src/navigator/runtime/router/app_router_error.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Turns a location and what it was opened for into the new stack, and the
/// stack back into a location for the platform.
///
/// The redirect of the app runs first: a navigation it sends elsewhere is
/// given up, and its target opens alone.
@internal
final class AppRouteParser extends RouteInformationParser<RouteStack> {
  final RouteResolver _resolver;
  final RouteRedirector _redirector;
  final ValueGetter<RouteStack> _current;

  /// A parser that redirects with `redirector`, builds the screens with
  /// `resolver`, and reads the stack shown from `current`.
  AppRouteParser({
    required this._resolver,
    required this._redirector,
    required this._current,
  });

  @override
  Future<RouteStack> parseRouteInformation(RouteInformation routeInformation) {
    final intent = NavigationIntent.of(routeInformation.state);
    final uri = routeInformation.uri;
    if (_targetOf(uri: uri, intent: intent) case final target?) {
      intent.cancel();
      return SynchronousFuture(
        GoIntent(intent.transition)
            .stackFor(uri: target, resolver: _resolver, current: _current()),
      );
    }
    return SynchronousFuture(
      intent.stackFor(uri: uri, resolver: _resolver, current: _current()),
    );
  }

  /// Where the redirects send [uri], `null` when it stays.
  ///
  /// Throws the [RedirectLoopError] of a redirect that loops, after giving
  /// up [intent] so that whoever waits for its result gets `null` instead of
  /// waiting forever.
  Uri? _targetOf({required Uri uri, required NavigationIntent intent}) {
    try {
      return _redirector.targetOf(uri);
    } on Object {
      intent.cancel();
      rethrow;
    }
  }

  @override
  RouteInformation restoreRouteInformation(RouteStack configuration) =>
      RouteInformation(
        uri: configuration.top?.uri ?? Uri(path: '/'),
        state: configuration.toJson(),
      );
}
