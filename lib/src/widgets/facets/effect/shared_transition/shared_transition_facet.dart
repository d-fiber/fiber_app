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
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// How a widget flies from one place to another when the screen changes, such as a card that opens into its
/// page.
///
/// The screen gives the same identifier to the two widgets; the theme sets how they fly:
///
/// ```dart
/// SharedTransitionFacet(motion: MotionSpec.spring(duration: Duration(milliseconds: 450), bounce: 0.1), isContentMorphed: true);
/// ```
final class SharedTransitionFacet with Parity {
  /// The identifier shared by the two widgets, set by the screen.
  final String? id;

  /// How the widget flies.
  final MotionSpec? motion;

  /// Whether the old content fades into the new one as the widget flies.
  final bool? isContentMorphed;

  /// Whether the place the widget left stays taken while it flies.
  final bool? isPlaceholderKept;

  /// The order the widget is drawn in while it flies, the highest on top.
  final int? flightZIndex;

  /// How the widget cuts its content while it flies.
  final Clip? flightClip;

  /// Each value left unset unless given.
  const SharedTransitionFacet({
    this.id,
    this.motion,
    this.isContentMorphed,
    this.isPlaceholderKept,
    this.flightZIndex,
    this.flightClip,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  SharedTransitionFacet copyWith({
    String? Function()? id,
    MotionSpec? Function()? motion,
    bool? Function()? isContentMorphed,
    bool? Function()? isPlaceholderKept,
    int? Function()? flightZIndex,
    Clip? Function()? flightClip,
  }) => SharedTransitionFacet(
    id: id == null ? this.id : id(),
    motion: motion == null ? this.motion : motion(),
    isContentMorphed: isContentMorphed == null ? this.isContentMorphed : isContentMorphed(),
    isPlaceholderKept: isPlaceholderKept == null ? this.isPlaceholderKept : isPlaceholderKept(),
    flightZIndex: flightZIndex == null ? this.flightZIndex : flightZIndex(),
    flightClip: flightClip == null ? this.flightClip : flightClip(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  SharedTransitionFacet merge(SharedTransitionFacet? other) => other == null
      ? this
      : SharedTransitionFacet(
          id: other.id ?? id,
          motion: other.motion ?? motion,
          isContentMorphed: other.isContentMorphed ?? isContentMorphed,
          isPlaceholderKept: other.isPlaceholderKept ?? isPlaceholderKept,
          flightZIndex: other.flightZIndex ?? flightZIndex,
          flightClip: other.flightClip ?? flightClip,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'id', value: id)
    ..value(name: 'motion', value: motion)
    ..value(name: 'isContentMorphed', value: isContentMorphed)
    ..value(name: 'isPlaceholderKept', value: isPlaceholderKept)
    ..value(name: 'flightZIndex', value: flightZIndex)
    ..value(name: 'flightClip', value: flightClip);
}
