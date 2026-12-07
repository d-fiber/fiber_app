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

import 'package:fiber_app/src/navigator/runtime/pages/entry_route_page.dart';
import 'package:fiber_app/src/navigator/runtime/transitions/routes/plain_entry_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// A route animated by the builder of a `CustomNavigatorTransition`.
@internal
final class CustomEntryRoute extends PlainEntryRoute {
  /// Builds the animation around the screen.
  final RouteTransitionsBuilder builder;
  @override
  final Duration transitionDuration;
  @override
  final Duration reverseTransitionDuration;

  /// The route that shows the page with the animation of [builder],
  /// [transitionDuration] long to come in and [reverseTransitionDuration]
  /// long to go out.
  CustomEntryRoute({
    required EntryRoutePage page,
    required this.builder,
    required this.transitionDuration,
    required this.reverseTransitionDuration,
  }) : super(page);

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => builder(context, animation, secondaryAnimation, child);
}
