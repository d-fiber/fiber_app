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

import 'package:fiber_app/src/widgets/facets/family/scrolling/scroll/edge_fade_style.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// The fade of the edges of a scrolling area, so that the content melts under its bars.
///
/// ```dart
/// EdgeFade(size: 24, isStartFaded: true, isEndFaded: true);
/// ```
final class EdgeFade with Parity {
  /// How deep the fade is.
  final double? size;

  /// Whether the start edge fades.
  final bool? isStartFaded;

  /// Whether the end edge fades.
  final bool? isEndFaded;

  /// Whether the fade is soft or hard.
  final EdgeFadeStyle? style;

  /// Each value left unset unless given.
  const EdgeFade({this.size, this.isStartFaded, this.isEndFaded, this.style});

  /// These values with those given changed; a function given sets its value, to null too.
  EdgeFade copyWith({
    double? Function()? size,
    bool? Function()? isStartFaded,
    bool? Function()? isEndFaded,
    EdgeFadeStyle? Function()? style,
  }) => EdgeFade(
    size: size == null ? this.size : size(),
    isStartFaded: isStartFaded == null ? this.isStartFaded : isStartFaded(),
    isEndFaded: isEndFaded == null ? this.isEndFaded : isEndFaded(),
    style: style == null ? this.style : style(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  EdgeFade merge(EdgeFade? other) => other == null
      ? this
      : EdgeFade(
          size: other.size ?? size,
          isStartFaded: other.isStartFaded ?? isStartFaded,
          isEndFaded: other.isEndFaded ?? isEndFaded,
          style: other.style ?? style,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'size', value: size)
    ..value(name: 'isStartFaded', value: isStartFaded)
    ..value(name: 'isEndFaded', value: isEndFaded)
    ..value(name: 'style', value: style);
}
