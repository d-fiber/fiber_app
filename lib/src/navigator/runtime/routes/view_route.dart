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
import 'package:fiber_app/src/navigator/runtime/matching/route_pattern.dart';
import 'package:fiber_app/src/navigator/runtime/transitions/navigator_transition.dart';
import 'package:flutter/widgets.dart';

/// Builds the screen of a route from its URL, `null` when a parameter of
/// the URL cannot be read (the not found screen is shown instead).
typedef RouteViewBuilder = Widget? Function(RouteState state);

/// One screen of the app and the path that opens it. The builder of
/// `navigator` generates one per `@NavigatorView`.
final class ViewRoute {
  /// The path of this route.
  final RoutePattern pattern;

  /// The class of the screen.
  final Type view;

  /// Builds the screen.
  final RouteViewBuilder build;

  /// Its animation, the one of the router when `null`.
  final NavigatorTransition? transition;

  /// Whether the back swipe of iOS closes it.
  final bool gesturePop;

  /// The screen [view] built by [build], opened by [path]
  /// (`/store/:storeId`).
  ViewRoute({
    required String path,
    required this.view,
    required this.build,
    this.transition,
    this.gesturePop = true,
  }) : pattern = RoutePattern(path);

  @override
  String toString() => 'ViewRoute(${pattern.path})';
}
