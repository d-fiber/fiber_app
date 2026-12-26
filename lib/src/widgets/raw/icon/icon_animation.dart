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

import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The ways an icon can move, one per constructor of [IconAnimation].
enum IconMotion {
  /// The icon grows, dips below its size and settles, like a press.
  pop,

  /// The icon swells and fades a little, then comes back.
  pulse,

  /// The icon turns around its vertical axis, and shows its new glyph from
  /// the middle of the turn.
  flip,

  /// A ring and two rings of dots burst out around the icon.
  particles,
}

/// How an icon moves when the value it follows changes.
///
/// A screen gives it to an icon with the value that plays it, read from the
/// state of its view model: the icon plays the animation each time that
/// value changes, and stays still on its first build. The view model only
/// changes its state, as it does for any other look of the screen, so there
/// is no controller to create, to hand down or to dispose of:
///
/// ```dart
/// Icon.heartFill(
///   color: Theme.colors.action.primary,
///   animation: IconAnimation.particles(duration: Theme.durations.slow),
///   animateOn: post.isLiked,
/// );
/// ```
///
/// An event that changes nothing else, such as a new message, plays it
/// through a value that counts the events, `animateOn: state.messageCount`.
///
/// The duration comes from the theme, so that every icon of the app moves
/// at the pace of the design. When the system asks for less motion, the
/// icon skips the animation and shows its final state at once.
final class IconAnimation with Parity {
  /// The way the icon moves.
  final IconMotion motion;

  /// How long one play takes.
  final Duration duration;

  /// Whether the animation plays again and again for as long as the icon
  /// is given it, instead of once each time the value it follows changes.
  /// Only a pulse repeats.
  final bool isRepeating;

  /// The color of the burst of [IconAnimation.particles], or null for the
  /// color of the icon.
  final Color? color;

  /// Grows the icon to 125 %, dips it to 95 % and settles it at its size,
  /// like a press: a button that confirms a tap.
  const IconAnimation.pop({required this.duration}) : motion = IconMotion.pop, isRepeating = false, color = null;

  /// Grows the icon to 115 % while it fades to 60 %, then brings it back:
  /// once, to draw the eye, or again and again with [isRepeating], for a
  /// state that lasts, such as a recording.
  ///
  /// A repeating pulse starts as soon as the icon is shown, whatever it
  /// follows, and stops, the icon at rest, once a build gives the icon no
  /// repeating pulse.
  const IconAnimation.pulse({required this.duration, this.isRepeating = false})
    : motion = IconMotion.pulse,
      color = null;

  /// Turns the icon half around its vertical axis: the icon of the build
  /// before turns away and the icon of this build turns in, such as a heart
  /// that fills when it is liked.
  ///
  /// ```dart
  /// final flip = IconAnimation.flip(duration: Theme.durations.normal);
  /// isLiked ? Icon.heartFill(animation: flip, animateOn: isLiked) : Icon.heart(animation: flip, animateOn: isLiked);
  /// ```
  const IconAnimation.flip({required this.duration}) : motion = IconMotion.flip, isRepeating = false, color = null;

  /// Bursts a ring and dots out of the icon, as far as twice its size, in
  /// [color] or the color of the icon, while the icon stays still: a like.
  const IconAnimation.particles({required this.duration, this.color})
    : motion = IconMotion.particles,
      isRepeating = false;

  @override
  void props(ParityProps props) => props
    ..value('motion', motion)
    ..value('duration', duration)
    ..value('isRepeating', isRepeating)
    ..value('color', color);
}
