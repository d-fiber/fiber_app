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

import 'package:fiber_app/src/values/design/geometry/adaptive_offset.dart';
import 'package:fiber_app/src/values/design/geometry/placement.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// How a widget is placed next to the one it follows, such as a menu under its button or a badge on a
/// corner.
///
/// ```dart
/// Anchor(targetAnchor: Alignment.bottomLeft, followerAnchor: Alignment.topLeft, isFlippedWhenClipped: true);
/// ```
final class Anchor with Parity {
  /// The point of the target the follower is placed at.
  final AlignmentGeometry? targetAnchor;

  /// The point of the follower placed on the point of the target.
  final AlignmentGeometry? followerAnchor;

  /// How far the follower moves from that point.
  final AdaptiveOffset? offset;

  /// Whether the follower goes to the other side when it does not fit.
  final bool? isFlippedWhenClipped;

  /// Whether the follower slides along the target to stay on the screen.
  final bool? isShiftedToFit;

  /// The space the follower keeps from the edges of the screen.
  final EdgeInsetsGeometry? screenMargin;

  /// Whether the follower is as wide as the target, such as a menu under its field.
  final bool? isWidthMatched;

  /// The places tried in turn when the follower does not fit where it is placed.
  final List<Placement>? fallbacks;

  /// Whether the follower is no larger than the room left, and scrolls past it.
  final bool? isSizeLimitedToAvailable;

  /// Whether the follower hides when its target scrolls out of sight.
  final bool? isHiddenWhenTargetHidden;

  /// Each value left unset unless given.
  const Anchor({
    this.targetAnchor,
    this.followerAnchor,
    this.offset,
    this.isFlippedWhenClipped,
    this.isShiftedToFit,
    this.screenMargin,
    this.isWidthMatched,
    this.fallbacks,
    this.isSizeLimitedToAvailable,
    this.isHiddenWhenTargetHidden,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  Anchor copyWith({
    AlignmentGeometry? Function()? targetAnchor,
    AlignmentGeometry? Function()? followerAnchor,
    AdaptiveOffset? Function()? offset,
    bool? Function()? isFlippedWhenClipped,
    bool? Function()? isShiftedToFit,
    EdgeInsetsGeometry? Function()? screenMargin,
    bool? Function()? isWidthMatched,
    List<Placement>? Function()? fallbacks,
    bool? Function()? isSizeLimitedToAvailable,
    bool? Function()? isHiddenWhenTargetHidden,
  }) => Anchor(
    targetAnchor: targetAnchor == null ? this.targetAnchor : targetAnchor(),
    followerAnchor: followerAnchor == null ? this.followerAnchor : followerAnchor(),
    offset: offset == null ? this.offset : offset(),
    isFlippedWhenClipped: isFlippedWhenClipped == null ? this.isFlippedWhenClipped : isFlippedWhenClipped(),
    isShiftedToFit: isShiftedToFit == null ? this.isShiftedToFit : isShiftedToFit(),
    screenMargin: screenMargin == null ? this.screenMargin : screenMargin(),
    isWidthMatched: isWidthMatched == null ? this.isWidthMatched : isWidthMatched(),
    fallbacks: fallbacks == null ? this.fallbacks : fallbacks(),
    isSizeLimitedToAvailable: isSizeLimitedToAvailable == null
        ? this.isSizeLimitedToAvailable
        : isSizeLimitedToAvailable(),
    isHiddenWhenTargetHidden: isHiddenWhenTargetHidden == null
        ? this.isHiddenWhenTargetHidden
        : isHiddenWhenTargetHidden(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  Anchor merge(Anchor? other) => other == null
      ? this
      : Anchor(
          targetAnchor: other.targetAnchor ?? targetAnchor,
          followerAnchor: other.followerAnchor ?? followerAnchor,
          offset: other.offset ?? offset,
          isFlippedWhenClipped: other.isFlippedWhenClipped ?? isFlippedWhenClipped,
          isShiftedToFit: other.isShiftedToFit ?? isShiftedToFit,
          screenMargin: other.screenMargin ?? screenMargin,
          isWidthMatched: other.isWidthMatched ?? isWidthMatched,
          fallbacks: other.fallbacks ?? fallbacks,
          isSizeLimitedToAvailable: other.isSizeLimitedToAvailable ?? isSizeLimitedToAvailable,
          isHiddenWhenTargetHidden: other.isHiddenWhenTargetHidden ?? isHiddenWhenTargetHidden,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'targetAnchor', value: targetAnchor)
    ..value(name: 'followerAnchor', value: followerAnchor)
    ..value(name: 'offset', value: offset)
    ..value(name: 'isFlippedWhenClipped', value: isFlippedWhenClipped)
    ..value(name: 'isShiftedToFit', value: isShiftedToFit)
    ..value(name: 'screenMargin', value: screenMargin)
    ..value(name: 'isWidthMatched', value: isWidthMatched)
    ..value(name: 'fallbacks', value: fallbacks)
    ..value(name: 'isSizeLimitedToAvailable', value: isSizeLimitedToAvailable)
    ..value(name: 'isHiddenWhenTargetHidden', value: isHiddenWhenTargetHidden);
}
