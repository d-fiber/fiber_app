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
import 'package:fiber_app/src/values/design/color/shimmer.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The placeholder a widget turns into while its content loads: its text turns into bars, its pictures into
/// blocks.
///
/// ```dart
/// PlaceholderFacet(isRedacted: true, fill: Fill.color(Theme.colors.background.secondary), isLastLineShortened: true);
/// ```
final class PlaceholderFacet with Parity {
  /// Whether the text turns into bars of the same size.
  final bool? isRedacted;

  /// The height of a bar as a share of the height of its line of text.
  final double? lineHeightRatio;

  /// The corners of each bar and block.
  final BorderRadiusGeometry? radius;

  /// What the bars and blocks are painted with.
  final Fill? fill;

  /// The light that sweeps over the bars and blocks.
  final Shimmer? shimmer;

  /// Whether the last bar of a paragraph is shorter, as a real last line is.
  final bool? isLastLineShortened;

  /// Each value left unset unless given.
  const PlaceholderFacet({
    this.isRedacted,
    this.lineHeightRatio,
    this.radius,
    this.fill,
    this.shimmer,
    this.isLastLineShortened,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  PlaceholderFacet copyWith({
    bool? Function()? isRedacted,
    double? Function()? lineHeightRatio,
    BorderRadiusGeometry? Function()? radius,
    Fill? Function()? fill,
    Shimmer? Function()? shimmer,
    bool? Function()? isLastLineShortened,
  }) => PlaceholderFacet(
    isRedacted: isRedacted == null ? this.isRedacted : isRedacted(),
    lineHeightRatio: lineHeightRatio == null ? this.lineHeightRatio : lineHeightRatio(),
    radius: radius == null ? this.radius : radius(),
    fill: fill == null ? this.fill : fill(),
    shimmer: shimmer == null ? this.shimmer : shimmer(),
    isLastLineShortened: isLastLineShortened == null ? this.isLastLineShortened : isLastLineShortened(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  PlaceholderFacet merge(PlaceholderFacet? other) => other == null
      ? this
      : PlaceholderFacet(
          isRedacted: other.isRedacted ?? isRedacted,
          lineHeightRatio: other.lineHeightRatio ?? lineHeightRatio,
          radius: other.radius ?? radius,
          fill: other.fill ?? fill,
          shimmer: other.shimmer ?? shimmer,
          isLastLineShortened: other.isLastLineShortened ?? isLastLineShortened,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'isRedacted', value: isRedacted)
    ..value(name: 'lineHeightRatio', value: lineHeightRatio)
    ..value(name: 'radius', value: radius)
    ..value(name: 'fill', value: fill)
    ..value(name: 'shimmer', value: shimmer)
    ..value(name: 'isLastLineShortened', value: isLastLineShortened);
}
