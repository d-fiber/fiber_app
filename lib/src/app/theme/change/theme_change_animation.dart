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

import 'package:fiber_app/src/app/theme/change/outside_circle_clipper.dart';
import 'package:fiber_app/src/app/theme/change/theme_change_frame.dart';
import 'package:flutter/widgets.dart';

/// Draws what still shows of the old screen at one frame of the change of
/// mode, for [ThemeChangeAnimation.custom].
typedef ThemeChangeBuilder = Widget Function(ThemeChangeFrame frame);

/// How the app moves from the light mode to the dark mode, or back, when
/// the system switches.
///
/// The root of the app takes a picture of the screen in the old mode, shows the new
/// mode beneath it at once, then takes the picture away as this says, in
/// its [duration]. Nothing moves when the system asks for less motion or
/// when [duration] is zero, whatever the animation. The app picks it as the
/// `themeChange` of its `Transitions`, in
/// `lib/gen/theme/transitions.g.dart`: a growing circle, a fade, or a
/// change it draws itself, each with its duration, written out so that the
/// pace of the change is read where the change is picked.
///
/// ```dart
/// final class Transitions extends BaseTransitions {
///   const Transitions();
///
///   @override
///   ThemeChangeAnimation get themeChange => const ThemeChangeAnimation.fade(duration: Duration(milliseconds: 400));
/// }
/// ```
final class ThemeChangeAnimation {
  /// Returns, for each frame, what still shows of the old screen.
  final ThemeChangeBuilder builder;

  /// How the progress given to [builder] speeds up and slows down.
  final Curve curve;

  /// The time the screen in the old mode takes to leave. [Duration.zero]
  /// switches at once.
  final Duration duration;

  /// A circle of the new mode grows from the last place the user touched,
  /// or from the middle of the screen, until it covers the whole screen,
  /// in [duration].
  const ThemeChangeAnimation.circle({required Duration duration}) : this.custom(builder: _circle, duration: duration);

  /// The old mode fades out over the new one, in [duration].
  const ThemeChangeAnimation.fade({required Duration duration}) : this.custom(builder: _fade, duration: duration);

  /// A change the app draws itself.
  ///
  /// On each frame of [duration], [builder] gets the progress of the
  /// change, from 0 to 1 along [curve], the place it starts from, the size
  /// of the screen and the old screen, and returns what still shows of the old screen over
  /// the new one: all of it at 0, nothing at 1, when it leaves. The widget
  /// fills the screen and lets the touches through to the new one. A
  /// static function keeps the animation constant, such as a wipe that
  /// uncovers the new mode from the top:
  ///
  /// ```dart
  /// @override
  /// ThemeChangeAnimation get themeChange =>
  ///     const ThemeChangeAnimation.custom(builder: _wipe, duration: Duration(milliseconds: 400));
  ///
  /// static Widget _wipe(ThemeChangeFrame frame) {
  ///   return Align(
  ///     alignment: Alignment.bottomCenter,
  ///     child: ClipRect(
  ///       child: Align(alignment: Alignment.bottomCenter, heightFactor: 1 - frame.progress, child: frame.previousScreen),
  ///     ),
  ///   );
  /// }
  /// ```
  const ThemeChangeAnimation.custom({required this.builder, required this.duration, this.curve = Curves.easeInOut});

  static Widget _circle(ThemeChangeFrame frame) => ClipPath(
    clipper: OutsideCircleClipper(center: frame.origin, progress: frame.progress),
    child: frame.previousScreen,
  );

  static Widget _fade(ThemeChangeFrame frame) => Opacity(opacity: 1 - frame.progress, child: frame.previousScreen);
}
