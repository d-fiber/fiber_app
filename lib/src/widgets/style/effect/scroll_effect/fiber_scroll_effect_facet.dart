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

import 'package:fiber_app/src/widgets/style/effect/scroll_effect/fiber_pinning.dart';
import 'package:fiber_app/src/widgets/style/effect/scroll_effect/fiber_scroll_phases.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// How a widget changes as the content scrolls: a parallax, a fade across the viewport, a bar that pins,
/// shrinks or hides.
///
/// ```dart
/// FiberScrollEffectFacet(pinning: FiberPinning.floating, isHiddenOnScroll: true);
/// ```
final class FiberScrollEffectFacet with Parity {
  /// How fast the widget moves against the content, 0.5 being half as fast.
  final double? parallax;

  /// How the widget looks at the top, in the middle and at the bottom of the viewport.
  final FiberScrollPhases? phases;

  /// How the widget stays in sight while the content scrolls.
  final FiberPinning? pinning;

  /// Whether a large title shrinks into the bar as the content scrolls.
  final bool? isTitleCollapsed;

  /// Whether the widget stretches when the content is pulled past its top.
  final bool? isStretchedOnOverscroll;

  /// Whether the widget hides while the content scrolls down, and comes back as it scrolls up.
  final bool? isHiddenOnScroll;

  /// Each value left unset unless given.
  const FiberScrollEffectFacet({
    this.parallax,
    this.phases,
    this.pinning,
    this.isTitleCollapsed,
    this.isStretchedOnOverscroll,
    this.isHiddenOnScroll,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  FiberScrollEffectFacet copyWith({
    double? Function()? parallax,
    FiberScrollPhases? Function()? phases,
    FiberPinning? Function()? pinning,
    bool? Function()? isTitleCollapsed,
    bool? Function()? isStretchedOnOverscroll,
    bool? Function()? isHiddenOnScroll,
  }) => FiberScrollEffectFacet(
    parallax: parallax == null ? this.parallax : parallax(),
    phases: phases == null ? this.phases : phases(),
    pinning: pinning == null ? this.pinning : pinning(),
    isTitleCollapsed: isTitleCollapsed == null ? this.isTitleCollapsed : isTitleCollapsed(),
    isStretchedOnOverscroll: isStretchedOnOverscroll == null ? this.isStretchedOnOverscroll : isStretchedOnOverscroll(),
    isHiddenOnScroll: isHiddenOnScroll == null ? this.isHiddenOnScroll : isHiddenOnScroll(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberScrollEffectFacet merge(FiberScrollEffectFacet? other) => other == null
      ? this
      : FiberScrollEffectFacet(
          parallax: other.parallax ?? parallax,
          phases: other.phases ?? phases,
          pinning: other.pinning ?? pinning,
          isTitleCollapsed: other.isTitleCollapsed ?? isTitleCollapsed,
          isStretchedOnOverscroll: other.isStretchedOnOverscroll ?? isStretchedOnOverscroll,
          isHiddenOnScroll: other.isHiddenOnScroll ?? isHiddenOnScroll,
        );

  @override
  void props(ParityProps props) => props
    ..value('parallax', parallax)
    ..value('phases', phases)
    ..value('pinning', pinning)
    ..value('isTitleCollapsed', isTitleCollapsed)
    ..value('isStretchedOnOverscroll', isStretchedOnOverscroll)
    ..value('isHiddenOnScroll', isHiddenOnScroll);
}
