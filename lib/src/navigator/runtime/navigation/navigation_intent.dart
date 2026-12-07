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

import 'package:fiber_app/src/navigator/runtime/navigation/resolution/route_resolver.dart';
import 'package:fiber_app/src/navigator/runtime/navigation/stack/route_entry.dart';
import 'package:fiber_app/src/navigator/runtime/navigation/stack/route_stack.dart';
import 'package:fiber_app/src/navigator/runtime/transitions/navigator_transition.dart';
import 'package:flutter/foundation.dart';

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
  RouteStack stackFor({
    required Uri uri,
    required RouteResolver resolver,
    required RouteStack current,
  });

  /// The screen of [uri] built by [resolver], with the animation and the
  /// completer of this intent.
  RouteEntry _resolve({required Uri uri, required RouteResolver resolver}) =>
      resolver.resolve(uri: uri, transition: transition, completer: completer);

  /// Gives up this navigation (a redirect sent it elsewhere): whoever waits
  /// for its result gets `null`.
  void cancel() {}
}

/// The location replaces the whole stack.
@internal
final class GoIntent extends NavigationIntent {
  /// Opens the location alone.
  const GoIntent([super.transition]);

  @override
  RouteStack stackFor({
    required Uri uri,
    required RouteResolver resolver,
    required RouteStack current,
  }) => RouteStack([_resolve(uri: uri, resolver: resolver)]);
}

/// A navigation whose caller waits for the result of the screen, on top
/// of the stack it started from ([base]).
@internal
sealed class AwaitedIntent extends NavigationIntent {
  /// The stack when the navigation was asked.
  final RouteStack base;
  final Completer<Object?> _completer = Completer<Object?>();

  /// Opens the location from the stack [base].
  AwaitedIntent({required this.base, NavigatorTransition? transition})
    : super(transition);

  @override
  Completer<Object?> get completer => _completer;

  /// The result of the screen, `null` when closed without one.
  Future<T?> result<T extends Object?>() =>
      _completer.future.then((result) => result is T ? result : null);

  @override
  void cancel() {
    if (!_completer.isCompleted) {
      _completer.complete();
    }
  }
}

/// The location goes on top of the stack.
@internal
final class PushIntent extends AwaitedIntent {
  /// Opens the location on top of the stack.
  PushIntent({required super.base, super.transition});

  @override
  RouteStack stackFor({
    required Uri uri,
    required RouteResolver resolver,
    required RouteStack current,
  }) => base.pushed(_resolve(uri: uri, resolver: resolver));
}

/// The location replaces the top of the stack.
@internal
final class ReplaceIntent extends AwaitedIntent {
  /// Opens the location in place of the top of the stack.
  ReplaceIntent({required super.base, super.transition});

  @override
  RouteStack stackFor({
    required Uri uri,
    required RouteResolver resolver,
    required RouteStack current,
  }) => base.replacedTop(_resolve(uri: uri, resolver: resolver));
}

/// A stack saved in the browser history (back and forward): the screens
/// still open at the same place are kept alive, the others are built
/// again.
@internal
final class RestoreIntent extends NavigationIntent {
  /// The locations of the saved stack, bottom first.
  final List<String> locations;

  /// Rebuilds the stack of [locations].
  const RestoreIntent(this.locations);

  @override
  RouteStack stackFor({
    required Uri uri,
    required RouteResolver resolver,
    required RouteStack current,
  }) {
    final entries = <RouteEntry>[];
    var isStillOpen = true;
    for (var index = 0; index < locations.length; index++) {
      final location = locations[index];
      isStillOpen =
          isStillOpen &&
          index < current.entries.length &&
          '${current.entries[index].uri}' == location;
      entries.add(
        isStillOpen
            ? current.entries[index]
            : _resolve(uri: Uri.parse(location), resolver: resolver),
      );
    }
    return RouteStack(entries);
  }
}
