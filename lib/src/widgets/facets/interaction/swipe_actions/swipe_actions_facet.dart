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

import 'package:fiber_app/src/values/design/motion/motion_spec.dart';
import 'package:fiber_app/src/widgets/facets/interaction/swipe_actions/swipe_reveal.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// How a row shows the actions under it as it is swiped.
///
/// ```dart
/// SwipeActionsFacet(revealMode: SwipeReveal.drawer, isFullSwipeEnabled: true);
/// ```
final class SwipeActionsFacet with Parity {
  /// How the actions show.
  final SwipeReveal? revealMode;

  /// Whether a swipe all the way runs the first action.
  final bool? isFullSwipeEnabled;

  /// How far a full swipe goes, from 0 to 1.
  final double? fullSwipeThreshold;

  /// The width of each action.
  final double? actionExtent;

  /// How the row opens and closes.
  final MotionSpec? motion;

  /// Whether the row closes when the list scrolls.
  final bool? isClosedOnScroll;

  /// Whether the row closes when another one opens.
  final bool? isClosedOnOtherOpen;

  /// Each value left unset unless given.
  const SwipeActionsFacet({
    this.revealMode,
    this.isFullSwipeEnabled,
    this.fullSwipeThreshold,
    this.actionExtent,
    this.motion,
    this.isClosedOnScroll,
    this.isClosedOnOtherOpen,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  SwipeActionsFacet copyWith({
    SwipeReveal? Function()? revealMode,
    bool? Function()? isFullSwipeEnabled,
    double? Function()? fullSwipeThreshold,
    double? Function()? actionExtent,
    MotionSpec? Function()? motion,
    bool? Function()? isClosedOnScroll,
    bool? Function()? isClosedOnOtherOpen,
  }) => SwipeActionsFacet(
    revealMode: revealMode == null ? this.revealMode : revealMode(),
    isFullSwipeEnabled: isFullSwipeEnabled == null ? this.isFullSwipeEnabled : isFullSwipeEnabled(),
    fullSwipeThreshold: fullSwipeThreshold == null ? this.fullSwipeThreshold : fullSwipeThreshold(),
    actionExtent: actionExtent == null ? this.actionExtent : actionExtent(),
    motion: motion == null ? this.motion : motion(),
    isClosedOnScroll: isClosedOnScroll == null ? this.isClosedOnScroll : isClosedOnScroll(),
    isClosedOnOtherOpen: isClosedOnOtherOpen == null ? this.isClosedOnOtherOpen : isClosedOnOtherOpen(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  SwipeActionsFacet merge(SwipeActionsFacet? other) => other == null
      ? this
      : SwipeActionsFacet(
          revealMode: other.revealMode ?? revealMode,
          isFullSwipeEnabled: other.isFullSwipeEnabled ?? isFullSwipeEnabled,
          fullSwipeThreshold: other.fullSwipeThreshold ?? fullSwipeThreshold,
          actionExtent: other.actionExtent ?? actionExtent,
          motion: other.motion ?? motion,
          isClosedOnScroll: other.isClosedOnScroll ?? isClosedOnScroll,
          isClosedOnOtherOpen: other.isClosedOnOtherOpen ?? isClosedOnOtherOpen,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'revealMode', value: revealMode)
    ..value(name: 'isFullSwipeEnabled', value: isFullSwipeEnabled)
    ..value(name: 'fullSwipeThreshold', value: fullSwipeThreshold)
    ..value(name: 'actionExtent', value: actionExtent)
    ..value(name: 'motion', value: motion)
    ..value(name: 'isClosedOnScroll', value: isClosedOnScroll)
    ..value(name: 'isClosedOnOtherOpen', value: isClosedOnOtherOpen);
}
