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
import 'package:fiber_app/src/navigator/runtime/routes/view_route.dart';
import 'package:flutter/foundation.dart';

/// The route a location opens, and the parameters its path gave.
@internal
@immutable
final class RouteMatch {
  /// The route of the location.
  final ViewRoute route;

  /// The parameters of its path (`storeId` in `/store/:storeId`),
  /// decoded.
  final Map<String, String> pathParameters;

  /// [route] matched, with [pathParameters] read from the path.
  const RouteMatch({required this.route, required this.pathParameters});

  /// The state of [uri], the location this match was found for.
  RouteState stateOf(Uri uri) => RouteState(
    uri: uri,
    pathParameters: pathParameters,
    view: route.view,
    pattern: route.pattern,
  );
}
