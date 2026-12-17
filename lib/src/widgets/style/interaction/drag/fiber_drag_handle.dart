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

import 'package:fiber_app/src/widgets/style/values/color/fiber_fill.dart';
import 'package:fiber_app/src/widgets/style/values/shape/fiber_shape.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The handle at the top of a sheet that shows it can be dragged.
///
/// ```dart
/// FiberDragHandle(size: Size(36, 5), fill: FiberFill.color(Theme.colors.outline.border));
/// ```
final class FiberDragHandle with Parity {
  /// The size of the handle.
  final Size? size;

  /// What the handle is painted with.
  final FiberFill? fill;

  /// The outline of the handle.
  final FiberShape? shape;

  /// The space around the handle.
  final EdgeInsetsGeometry? margin;

  /// Whether a tap on the handle moves the sheet to its next height.
  final bool? isTapCyclingDetents;

  /// Each value left unset unless given.
  const FiberDragHandle({this.size, this.fill, this.shape, this.margin, this.isTapCyclingDetents});

  /// These values with those given changed; a function given sets its value, to null too.
  FiberDragHandle copyWith({
    Size? Function()? size,
    FiberFill? Function()? fill,
    FiberShape? Function()? shape,
    EdgeInsetsGeometry? Function()? margin,
    bool? Function()? isTapCyclingDetents,
  }) => FiberDragHandle(
    size: size == null ? this.size : size(),
    fill: fill == null ? this.fill : fill(),
    shape: shape == null ? this.shape : shape(),
    margin: margin == null ? this.margin : margin(),
    isTapCyclingDetents: isTapCyclingDetents == null ? this.isTapCyclingDetents : isTapCyclingDetents(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberDragHandle merge(FiberDragHandle? other) => other == null
      ? this
      : FiberDragHandle(
          size: other.size ?? size,
          fill: other.fill ?? fill,
          shape: other.shape ?? shape,
          margin: other.margin ?? margin,
          isTapCyclingDetents: other.isTapCyclingDetents ?? isTapCyclingDetents,
        );

  @override
  void props(ParityProps props) => props
    ..value('size', size)
    ..value('fill', fill)
    ..value('shape', shape)
    ..value('margin', margin)
    ..value('isTapCyclingDetents', isTapCyclingDetents);
}
