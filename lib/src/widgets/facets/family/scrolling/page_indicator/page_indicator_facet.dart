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

import 'package:fiber_app/src/values/design/color/fill.dart';
import 'package:fiber_app/src/values/design/shape/shape.dart';
import 'package:fiber_app/src/widgets/facets/family/scrolling/page_indicator/page_indicator_effect.dart';
import 'package:fiber_app/src/widgets/style/context/conditions/states.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The dots that show the current page of a carousel.
///
/// ```dart
/// PageIndicatorFacet(dotSize: Size(8, 8), activeDotSize: Size(20, 8), effect: PageIndicatorEffect.expanding);
/// ```
final class PageIndicatorFacet with Parity {
  /// The size of a dot.
  final Size? dotSize;

  /// The size of the dot of the current page.
  final Size? activeDotSize;

  /// The space between two dots.
  final double? dotSpacing;

  /// The outline of a dot.
  final Shape? dotShape;

  /// What the dots are painted with, per state; the current page is selected.
  final States<Fill>? dotFill;

  /// How the current dot moves to the next one.
  final PageIndicatorEffect? effect;

  /// The most dots shown; the others shrink at the ends.
  final int? maxVisibleDots;

  /// Each value left unset unless given.
  const PageIndicatorFacet({
    this.dotSize,
    this.activeDotSize,
    this.dotSpacing,
    this.dotShape,
    this.dotFill,
    this.effect,
    this.maxVisibleDots,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  PageIndicatorFacet copyWith({
    Size? Function()? dotSize,
    Size? Function()? activeDotSize,
    double? Function()? dotSpacing,
    Shape? Function()? dotShape,
    States<Fill>? Function()? dotFill,
    PageIndicatorEffect? Function()? effect,
    int? Function()? maxVisibleDots,
  }) => PageIndicatorFacet(
    dotSize: dotSize == null ? this.dotSize : dotSize(),
    activeDotSize: activeDotSize == null ? this.activeDotSize : activeDotSize(),
    dotSpacing: dotSpacing == null ? this.dotSpacing : dotSpacing(),
    dotShape: dotShape == null ? this.dotShape : dotShape(),
    dotFill: dotFill == null ? this.dotFill : dotFill(),
    effect: effect == null ? this.effect : effect(),
    maxVisibleDots: maxVisibleDots == null ? this.maxVisibleDots : maxVisibleDots(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  PageIndicatorFacet merge(PageIndicatorFacet? other) => other == null
      ? this
      : PageIndicatorFacet(
          dotSize: other.dotSize ?? dotSize,
          activeDotSize: other.activeDotSize ?? activeDotSize,
          dotSpacing: other.dotSpacing ?? dotSpacing,
          dotShape: other.dotShape ?? dotShape,
          dotFill: other.dotFill ?? dotFill,
          effect: other.effect ?? effect,
          maxVisibleDots: other.maxVisibleDots ?? maxVisibleDots,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'dotSize', value: dotSize)
    ..value(name: 'activeDotSize', value: activeDotSize)
    ..value(name: 'dotSpacing', value: dotSpacing)
    ..value(name: 'dotShape', value: dotShape)
    ..value(name: 'dotFill', value: dotFill)
    ..value(name: 'effect', value: effect)
    ..value(name: 'maxVisibleDots', value: maxVisibleDots);
}
