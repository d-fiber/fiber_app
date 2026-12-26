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

import 'package:fiber_app/src/navigation/router/resolution/route_resolver.dart';
import 'package:fiber_app/src/navigation/stack/route_entry.dart';
import 'package:fiber_app/src/navigation/stack/route_stack.dart';
import 'package:fiber_app/src/navigation/transitions/navigator_transition.dart';
import 'package:flutter/foundation.dart';

part 'navigation_intents/awaited_intent.dart';
part 'navigation_intents/go_intent.dart';
part 'navigation_intents/push_intent.dart';
part 'navigation_intents/replace_intent.dart';
part 'navigation_intents/restore_intent.dart';

/// What a navigation asks of the stack, carried with the new location from
/// the router to the parser. Each kind builds its own stack ([stackFor]).
@internal
sealed class NavigationIntent {
  /// The animation asked for this navigation: it wins over the one of the
  /// view.
  final NavigatorTransition? transition;

  /// An intent with the animation [transition].
  const NavigationIntent([this.transition]);

  /// The intent behind the [state] of a location: the one the app asked,
  /// a stack saved in the browser history (back and forward), or a plain
  /// location (start, deep link) that opens alone.
  factory NavigationIntent.of(Object? state) => switch (state) {
    final NavigationIntent intent => intent,
    _ => switch (RouteStack.locationsSavedIn(state)) {
      final locations? => RestoreIntent(locations),
      null => const GoIntent(),
    },
  };

  /// What receives the result of the screen, `null` when nobody waits for
  /// it.
  Completer<Object?>? get completer => null;

  /// The stack once [uri] is opened, from the [current] one; [resolver]
  /// builds the new screens.
  RouteStack stackFor({required Uri uri, required RouteResolver resolver, required RouteStack current});

  /// The screen of [uri] built by [resolver], with the animation and the
  /// completer of this intent.
  RouteEntry _resolve({required Uri uri, required RouteResolver resolver}) =>
      resolver.resolve(uri: uri, transition: transition, completer: completer);

  /// Gives up this navigation (a redirect sent it elsewhere): whoever waits
  /// for its result gets `null`.
  void cancel() {}
}
