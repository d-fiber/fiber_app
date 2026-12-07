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
import 'package:fiber_app/src/navigator/runtime/transitions/routes/apple_system_entry_route.dart';
import 'package:fiber_app/src/navigator/runtime/transitions/routes/cupertino_entry_route.dart';
import 'package:fiber_app/src/navigator/runtime/transitions/routes/custom_entry_route.dart';
import 'package:fiber_app/src/navigator/runtime/transitions/routes/fade_entry_route.dart';
import 'package:fiber_app/src/navigator/runtime/transitions/routes/instant_entry_route.dart';
import 'package:fiber_app/src/navigator/runtime/transitions/routes/material_entry_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// How a screen comes in and goes out.
///
/// Set for one navigation with
/// `context.navigator.transition(NavigatorTransition.none).home()`, on a view
/// with `@NavigatorView(transition: NavigatorTransition.fade)`, or for the
/// whole app with `router(transition: ...)`, in this order of
/// priority.
@immutable
sealed class NavigatorTransition {
  /// The animation of the platform: on iOS, the Cupertino slide (350 ms in,
  /// 500 ms out) with the parallax of the screen below and the back swipe;
  /// elsewhere a fade of 250 ms.
  static const NavigatorTransition system = SystemNavigatorTransition();

  /// A fade of 250 ms, easing in.
  static const NavigatorTransition fade = FadeNavigatorTransition();

  /// No animation: the screen appears at once.
  static const NavigatorTransition none = InstantNavigatorTransition();

  /// The Material animation, whatever the platform.
  static const NavigatorTransition material = MaterialNavigatorTransition();

  /// The Cupertino slide and its back swipe, whatever the platform.
  static const NavigatorTransition cupertino = CupertinoNavigatorTransition();

  /// A transition, for the subclasses.
  const NavigatorTransition();

  /// An animation of your own: [CustomNavigatorTransition.builder] receives
  /// the animation of the screen (0 to 1 when it comes in) and the one of
  /// the screen on top of it. In
  /// `@NavigatorView`, the builder must be a top-level or a static function,
  /// since an annotation is constant.
  ///
  /// ```dart
  /// Widget scale(
  ///   BuildContext context,
  ///   Animation<double> animation,
  ///   Animation<double> secondary,
  ///   Widget child,
  /// ) => ScaleTransition(scale: animation, child: child);
  ///
  /// @NavigatorView(
  ///   name: 'search',
  ///   transition: NavigatorTransition.custom(
  ///     builder: scale,
  ///     duration: Duration(milliseconds: 400),
  ///   ),
  /// )
  /// ```
  const factory NavigatorTransition.custom({
    required RouteTransitionsBuilder builder,
    Duration duration,
    Duration? reverseDuration,
  }) = CustomNavigatorTransition;

  /// The route that shows [page] with this animation.
  @internal
  Route<Object?> createRoute(EntryRoutePage page);
}

/// The animation of the platform, see [NavigatorTransition.system].
final class SystemNavigatorTransition extends NavigatorTransition {
  /// The animation of the platform.
  const SystemNavigatorTransition();

  @override
  Route<Object?> createRoute(EntryRoutePage page) => _isApple
      ? AppleSystemEntryRoute(page)
      : FadeEntryRoute(page: page, curve: Curves.linear);

  /// iOS only: the web on an iPhone keeps the gestures of the browser.
  static bool get _isApple =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

  @override
  String toString() => 'NavigatorTransition.system';
}

/// A fade of 250 ms, see [NavigatorTransition.fade].
final class FadeNavigatorTransition extends NavigatorTransition {
  /// A fade, easing in.
  const FadeNavigatorTransition();

  @override
  Route<Object?> createRoute(EntryRoutePage page) =>
      FadeEntryRoute(page: page, curve: Curves.easeInCubic);

  @override
  String toString() => 'NavigatorTransition.fade';
}

/// No animation, see [NavigatorTransition.none].
final class InstantNavigatorTransition extends NavigatorTransition {
  /// No animation.
  const InstantNavigatorTransition();

  @override
  Route<Object?> createRoute(EntryRoutePage page) => InstantEntryRoute(page);

  @override
  String toString() => 'NavigatorTransition.none';
}

/// The Material animation, see [NavigatorTransition.material].
final class MaterialNavigatorTransition extends NavigatorTransition {
  /// The Material animation.
  const MaterialNavigatorTransition();

  @override
  Route<Object?> createRoute(EntryRoutePage page) => MaterialEntryRoute(page);

  @override
  String toString() => 'NavigatorTransition.material';
}

/// The Cupertino slide, see [NavigatorTransition.cupertino].
final class CupertinoNavigatorTransition extends NavigatorTransition {
  /// The Cupertino slide.
  const CupertinoNavigatorTransition();

  @override
  Route<Object?> createRoute(EntryRoutePage page) => CupertinoEntryRoute(page);

  @override
  String toString() => 'NavigatorTransition.cupertino';
}

/// An animation of your own, see [NavigatorTransition.custom].
final class CustomNavigatorTransition extends NavigatorTransition {
  /// Builds the animation around the screen.
  final RouteTransitionsBuilder builder;

  /// How long the screen takes to come in.
  final Duration duration;
  final Duration? _reverseDuration;

  /// The animation [builder], [duration] long to come in and
  /// `reverseDuration` (or [duration]) long to go out.
  const CustomNavigatorTransition({
    required this.builder,
    this.duration = const Duration(milliseconds: 300),
    this._reverseDuration,
  });

  /// How long the screen takes to go out, [duration] by default.
  Duration get reverseDuration => _reverseDuration ?? duration;

  @override
  Route<Object?> createRoute(EntryRoutePage page) => CustomEntryRoute(
    page: page,
    builder: builder,
    transitionDuration: duration,
    reverseTransitionDuration: reverseDuration,
  );

  @override
  String toString() => 'NavigatorTransition.custom($duration)';
}
