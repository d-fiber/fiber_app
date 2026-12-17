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

import 'package:fiber_app/src/widgets/style/values/shape/fiber_shape.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The marks of the steps of a slider.
///
/// ```dart
/// FiberIndicatorFacet(tickMarks: FiberTickMarks(size: 4, activeColor: onPrimary, inactiveColor: primary));
/// ```
final class FiberTickMarks with Parity {
  /// The size of each mark.
  final double? size;

  /// The outline of each mark.
  final FiberShape? shape;

  /// The color of the marks on the active part of the track.
  final Color? activeColor;

  /// The color of the marks on the rest of the track.
  final Color? inactiveColor;

  /// Each value left unset unless given.
  const FiberTickMarks({this.size, this.shape, this.activeColor, this.inactiveColor});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberTickMarks copyWith({
    double? Function()? size,
    FiberShape? Function()? shape,
    Color? Function()? activeColor,
    Color? Function()? inactiveColor,
  }) => FiberTickMarks(
    size: size == null ? this.size : size(),
    shape: shape == null ? this.shape : shape(),
    activeColor: activeColor == null ? this.activeColor : activeColor(),
    inactiveColor: inactiveColor == null ? this.inactiveColor : inactiveColor(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberTickMarks merge(FiberTickMarks? other) => other == null
      ? this
      : FiberTickMarks(
          size: other.size ?? size,
          shape: other.shape ?? shape,
          activeColor: other.activeColor ?? activeColor,
          inactiveColor: other.inactiveColor ?? inactiveColor,
        );

  @override
  void props(ParityProps props) => props
    ..value('size', size)
    ..value('shape', shape)
    ..value('activeColor', activeColor)
    ..value('inactiveColor', inactiveColor);
}
