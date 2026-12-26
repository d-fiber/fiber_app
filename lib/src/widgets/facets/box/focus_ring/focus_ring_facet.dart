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
import 'package:fiber_app/src/values/design/motion/motion_spec.dart';
import 'package:fiber_app/src/values/design/shape/shape.dart';
import 'package:fiber_app/src/values/design/stroke/stroke_style.dart';
import 'package:fiber_app/src/widgets/facets/box/focus_ring/focus_ring_trigger.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The ring drawn around a widget that shows its focus, as the keyboard moves through the screen.
///
/// The ring follows the outline of the widget, grown by its offset, unless the facet gives its own shape:
///
/// ```dart
/// FocusRingFacet(color: Theme.colors.action.primary, width: 2, offset: 2);
/// ```
final class FocusRingFacet with Parity {
  /// The color of the ring.
  final Color? color;

  /// What the ring is painted with, such as a gradient, in place of its color.
  final Fill? fill;

  /// The width of the ring.
  final double? width;

  /// The space between the widget and its ring.
  final double? offset;

  /// The outline of the ring, the outline of the widget grown by the offset when null.
  final Shape? shape;

  /// Whether the ring is solid, dashed or dotted.
  final StrokeStyle? style;

  /// Whether the ring shows too when a tap or a click gave the focus.
  final bool? isShownForPointerFocus;

  /// How the ring comes and goes.
  final MotionSpec? motion;

  /// The color of a second ring inside the first, so that the ring shows on any background.
  final Color? innerColor;

  /// The width of the inner ring.
  final double? innerWidth;

  /// How soft the ring is, as a glow.
  final double? blurRadius;

  /// Whether the focus of the widget or of a widget inside it draws the ring.
  final FocusRingTrigger? trigger;

  /// Each value left unset unless given.
  const FocusRingFacet({
    this.color,
    this.fill,
    this.width,
    this.offset,
    this.shape,
    this.style,
    this.isShownForPointerFocus,
    this.motion,
    this.innerColor,
    this.innerWidth,
    this.blurRadius,
    this.trigger,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  FocusRingFacet copyWith({
    Color? Function()? color,
    Fill? Function()? fill,
    double? Function()? width,
    double? Function()? offset,
    Shape? Function()? shape,
    StrokeStyle? Function()? style,
    bool? Function()? isShownForPointerFocus,
    MotionSpec? Function()? motion,
    Color? Function()? innerColor,
    double? Function()? innerWidth,
    double? Function()? blurRadius,
    FocusRingTrigger? Function()? trigger,
  }) => FocusRingFacet(
    color: color == null ? this.color : color(),
    fill: fill == null ? this.fill : fill(),
    width: width == null ? this.width : width(),
    offset: offset == null ? this.offset : offset(),
    shape: shape == null ? this.shape : shape(),
    style: style == null ? this.style : style(),
    isShownForPointerFocus: isShownForPointerFocus == null ? this.isShownForPointerFocus : isShownForPointerFocus(),
    motion: motion == null ? this.motion : motion(),
    innerColor: innerColor == null ? this.innerColor : innerColor(),
    innerWidth: innerWidth == null ? this.innerWidth : innerWidth(),
    blurRadius: blurRadius == null ? this.blurRadius : blurRadius(),
    trigger: trigger == null ? this.trigger : trigger(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FocusRingFacet merge(FocusRingFacet? other) => other == null
      ? this
      : FocusRingFacet(
          color: other.color ?? color,
          fill: other.fill ?? fill,
          width: other.width ?? width,
          offset: other.offset ?? offset,
          shape: other.shape ?? shape,
          style: other.style ?? style,
          isShownForPointerFocus: other.isShownForPointerFocus ?? isShownForPointerFocus,
          motion: other.motion ?? motion,
          innerColor: other.innerColor ?? innerColor,
          innerWidth: other.innerWidth ?? innerWidth,
          blurRadius: other.blurRadius ?? blurRadius,
          trigger: other.trigger ?? trigger,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'color', value: color)
    ..value(name: 'fill', value: fill)
    ..value(name: 'width', value: width)
    ..value(name: 'offset', value: offset)
    ..value(name: 'shape', value: shape)
    ..value(name: 'style', value: style)
    ..value(name: 'isShownForPointerFocus', value: isShownForPointerFocus)
    ..value(name: 'motion', value: motion)
    ..value(name: 'innerColor', value: innerColor)
    ..value(name: 'innerWidth', value: innerWidth)
    ..value(name: 'blurRadius', value: blurRadius)
    ..value(name: 'trigger', value: trigger);
}
