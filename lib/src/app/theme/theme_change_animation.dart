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

import 'dart:math' as math;

import 'package:fiber_app/src/app/theme/theme_change_frame.dart';
import 'package:flutter/widgets.dart';

/// Draws what still shows of the old screen at one frame of the change of
/// mode, for [ThemeChangeAnimation.custom].
typedef ThemeChangeBuilder = Widget Function(ThemeChangeFrame frame);

/// How the app moves from the light mode to the dark mode, or back, when
/// the system switches.
///
/// `FiberApp` takes a picture of the screen in the old mode, shows the new
/// mode beneath it at once, then takes the picture away as this says, in
/// the `themeChange` of the durations of the theme. Nothing moves when the
/// system asks for less motion or when `themeChange` is zero, whatever the
/// animation. The app picks it in its `Theme`: a growing circle, a fade,
/// or a change it draws itself.
///
/// ```dart
/// final class Theme extends FiberTheme {
///   const Theme() : super(colors: colors, fonts: fonts, durations: durations);
///
///   @override
///   ThemeChangeAnimation get themeChangeAnimation => const ThemeChangeAnimation.fade();
/// }
/// ```
final class ThemeChangeAnimation {
  /// Returns, for each frame, what still shows of the old screen.
  final ThemeChangeBuilder builder;

  /// How the progress given to [builder] speeds up and slows down.
  final Curve curve;

  /// A circle of the new mode grows from the last place the user touched,
  /// or from the middle of the screen, until it covers the whole screen.
  const ThemeChangeAnimation.circle() : this.custom(builder: _circle);

  /// The old mode fades out over the new one.
  const ThemeChangeAnimation.fade() : this.custom(builder: _fade);

  /// A change the app draws itself.
  ///
  /// On each frame, [builder] gets the progress of the change, from 0 to 1
  /// along [curve], the place it starts from, the size of the screen and
  /// the old screen, and returns what still shows of the old screen over
  /// the new one: all of it at 0, nothing at 1, when it leaves. The widget
  /// fills the screen and lets the touches through to the new one. A
  /// static function keeps the animation constant, such as a wipe that
  /// uncovers the new mode from the top:
  ///
  /// ```dart
  /// @override
  /// ThemeChangeAnimation get themeChangeAnimation => const ThemeChangeAnimation.custom(builder: _wipe);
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
  const ThemeChangeAnimation.custom({required this.builder, this.curve = Curves.easeInOut});

  static Widget _circle(ThemeChangeFrame frame) => ClipPath(
    clipper: _OutsideCircle(center: frame.origin, progress: frame.progress),
    child: frame.previousScreen,
  );

  static Widget _fade(ThemeChangeFrame frame) => Opacity(opacity: 1 - frame.progress, child: frame.previousScreen);
}

/// Keeps what lies outside a circle around [center], which grows with
/// [progress] until it reaches the farthest corner.
final class _OutsideCircle extends CustomClipper<Path> {
  final Offset center;
  final double progress;

  const _OutsideCircle({required this.center, required this.progress});

  @override
  Path getClip(Size size) {
    final farthestCorner = <Offset>[
      Offset.zero,
      Offset(size.width, 0),
      Offset(0, size.height),
      Offset(size.width, size.height),
    ].map((corner) => (corner - center).distance).reduce(math.max);
    return Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Offset.zero & size)
      ..addOval(Rect.fromCircle(center: center, radius: farthestCorner * progress));
  }

  @override
  bool shouldReclip(_OutsideCircle oldClipper) => oldClipper.center != center || oldClipper.progress != progress;
}
