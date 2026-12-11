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

import 'package:fiber_app/src/navigation/locations/route_state.dart';
import 'package:fiber_app/src/navigation/transitions/navigator_transition.dart';
import 'package:flutter/widgets.dart';

/// One screen in the stack of the router.
final class RouteEntry {
  static int _nextKey = 0;

  /// Tells this entry apart from another one with the same location, so
  /// that the same screen can be in the stack twice.
  final LocalKey key;

  /// Its location, view and parameters.
  final RouteState state;

  /// The screen.
  final Widget child;

  /// How it comes in and goes out.
  final NavigatorTransition transition;

  /// Whether the back swipe of iOS closes it.
  final bool isGesturePopAllowed;

  /// The result of `push`, `null` for a screen opened otherwise.
  final Completer<Object?>? completer;

  /// The screen [child] described by [state], animated with [transition].
  /// [completer] receives the result of a screen opened with `push`.
  RouteEntry({
    required this.state,
    required this.child,
    required this.transition,
    this.isGesturePopAllowed = true,
    this.completer,
  }) : key = ValueKey<int>(_nextKey++);

  /// The location of this screen.
  Uri get uri => state.uri;

  /// Gives [result] to the caller of `push`, once.
  void complete(Object? result) {
    if (completer case final completer? when !completer.isCompleted) {
      completer.complete(result);
    }
  }

  @override
  String toString() => 'RouteEntry($uri)';
}
