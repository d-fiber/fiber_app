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

import 'dart:ui' show lerpDouble;

import 'package:fiber_app/src/values/color/fiber_fill.dart';
import 'package:fiber_app/src/values/shadow/fiber_shadow_layers.dart';
import 'package:fiber_app/src/values/shape/fiber_shape.dart';
import 'package:fiber_app/src/values/stroke/fiber_border_sides.dart';
import 'package:fiber_app/src/widgets/box/background/has_background.dart';
import 'package:fiber_app/src/widgets/box/border/has_border.dart';
import 'package:fiber_app/src/widgets/box/shadow/has_shadow.dart';
import 'package:fiber_app/src/widgets/box/shape/has_shape.dart';
import 'package:fiber_app/src/widgets/content/foreground/has_foreground.dart';
import 'package:fiber_app/src/widgets/content/typography/has_typography.dart';
import 'package:fiber_app/src/widgets/effect/effects/fiber_backdrop.dart';
import 'package:fiber_app/src/widgets/effect/effects/fiber_color_adjust.dart';
import 'package:fiber_app/src/widgets/effect/effects/fiber_image_filter.dart';
import 'package:fiber_app/src/widgets/effect/effects/fiber_mask.dart';
import 'package:fiber_app/src/widgets/effect/effects/fiber_transform.dart';
import 'package:fiber_app/src/widgets/effect/effects/has_effects.dart';
import 'package:fiber_app/src/widgets/effect/feedback/fiber_feedback_effect.dart';
import 'package:fiber_app/src/widgets/effect/feedback/has_feedback.dart';
import 'package:fiber_app/src/widgets/style/context/fiber_resolve_context.dart';
import 'package:fiber_app/src/widgets/style/context/fiber_states.dart';
import 'package:fiber_app/src/widgets/style/core/fiber_style.dart';
import 'package:fiber_app/src/widgets/style/state/fiber_state_values.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The values a surface draws in the states it is in now, read from the facets of its style.
///
/// Two looks blend with [SurfaceLook.lerp], so that a surface moves from the look of one state to the look of the next: the shape
/// and the transform along the spatial motion, every other value along the motion of effects.
///
/// ```dart
/// final look = SurfaceLook.of(style, context: FiberResolveContext(states: states), isFocusRingShown: true);
/// ```
@internal
final class SurfaceLook with Parity {
  /// The outline the surface is cut to, a rectangle when null.
  final FiberShape? shape;

  /// The paint of the background.
  final FiberFill? fill;

  /// The lines along the outline.
  final FiberBorderSides? sides;

  /// The shadows cast outside and inside of the outline.
  final FiberShadowLayers? shadows;

  /// The opacity of the whole surface.
  final double opacity;

  /// The transform of the whole surface.
  final FiberTransform? transform;

  /// The change of colors of the content.
  final FiberColorAdjust? colorAdjust;

  /// The filter of the content, swapped half way rather than blended.
  final FiberImageFilter? imageFilter;

  /// The blur of what lies behind the surface.
  final FiberBackdrop? backdrop;

  /// The mask of the content, swapped half way rather than blended.
  final FiberMask? mask;

  /// The shadows of the content.
  final FiberShadowLayers? contentShadow;

  /// The color laid over the content, from the first overlay of the feedback.
  final Color? overlay;

  /// The color of the text and the icons.
  final Color? foregroundColor;

  /// The color of the icons, [foregroundColor] when null.
  final Color? iconColor;

  /// The size of the icons.
  final double? iconSize;

  /// The opacity of the content.
  final double contentOpacity;

  /// The fill of the variable icons.
  final double? iconFill;

  /// The weight of the variable icons.
  final double? iconWeight;

  /// The grade of the variable icons.
  final double? iconGrade;

  /// The optical size of the variable icons.
  final double? iconOpticalSize;

  /// The style of the text.
  final TextStyle? textStyle;

  /// How much of the focus ring shows, from 0, none, to 1, all of it.
  final double focusRing;

  /// The look given.
  const SurfaceLook({
    this.shape,
    this.fill,
    this.sides,
    this.shadows,
    this.opacity = 1,
    this.transform,
    this.colorAdjust,
    this.imageFilter,
    this.backdrop,
    this.mask,
    this.contentShadow,
    this.overlay,
    this.foregroundColor,
    this.iconColor,
    this.iconSize,
    this.contentOpacity = 1,
    this.iconFill,
    this.iconWeight,
    this.iconGrade,
    this.iconOpticalSize,
    this.textStyle,
    this.focusRing = 0,
  });

  /// The look of [style] in [context], each facet the style does not declare left out; the focus ring shows when
  /// [isFocusRingShown].
  factory SurfaceLook.of(FiberStyle style, {required FiberResolveContext context, required bool isFocusRingShown}) {
    T? read<T extends Object>(FiberStates<T>? states) => states?.resolve(context);
    final shape = style is HasShape ? style.shape : null;
    final background = style is HasBackground ? style.background : null;
    final border = style is HasBorder ? style.border : null;
    final shadow = style is HasShadow ? style.shadow : null;
    final effects = style is HasEffects ? style.effects : null;
    final foreground = style is HasForeground ? style.foreground : null;
    final typography = style is HasTypography ? style.typography : null;
    final feedback = style is HasFeedback ? style.feedback : null;
    FiberStateValues<Color>? overlay;
    for (final effect in feedback?.effects ?? const <FiberFeedbackEffect>[]) {
      if (effect is FiberOverlayFeedback) {
        overlay = effect.color;
        break;
      }
    }
    return SurfaceLook(
      shape: read(shape?.shape),
      fill: read(background?.fill),
      sides: read(border?.sides),
      shadows: read(shadow?.layers),
      opacity: read(effects?.opacity) ?? 1,
      transform: read(effects?.transform),
      colorAdjust: read(effects?.colorAdjust),
      imageFilter: read(effects?.imageFilter),
      backdrop: read(effects?.backdrop),
      mask: read(effects?.mask),
      contentShadow: read(effects?.contentShadow),
      overlay: overlay?.resolve(context.states),
      foregroundColor: read(foreground?.color),
      iconColor: read(foreground?.iconColor),
      iconSize: read(foreground?.iconSize),
      contentOpacity: read(foreground?.opacity) ?? 1,
      iconFill: read(foreground?.iconFill),
      iconWeight: read(foreground?.iconWeight),
      iconGrade: read(foreground?.iconGrade),
      iconOpticalSize: read(foreground?.iconOpticalSize),
      textStyle: read(typography?.style),
      focusRing: isFocusRingShown ? 1 : 0,
    );
  }

  /// The look between [a] and [b]: the shape and the transform at [spatial], every other value at [effects], each
  /// from 0, [a], to 1, [b].
  factory SurfaceLook.lerp(SurfaceLook a, SurfaceLook b, {required double spatial, required double effects}) {
    if (a == b || (spatial >= 1 && effects >= 1)) return b;
    final t = effects;
    final isFirstHalf = t < 0.5;
    return SurfaceLook(
      shape: FiberShape.lerp(a.shape, b.shape, spatial),
      fill: _lerpFill(a.fill, b.fill, t),
      sides: _lerpSides(a.sides, b.sides, t),
      shadows: _lerpShadows(a.shadows, b.shadows, t),
      opacity: lerpDouble(a.opacity, b.opacity, t) ?? b.opacity,
      transform: _lerpTransform(a.transform, b.transform, spatial),
      colorAdjust: _lerpAdjust(a.colorAdjust, b.colorAdjust, t),
      imageFilter: isFirstHalf ? a.imageFilter : b.imageFilter,
      backdrop: _lerpBackdrop(a.backdrop, b.backdrop, t),
      mask: isFirstHalf ? a.mask : b.mask,
      contentShadow: _lerpShadows(a.contentShadow, b.contentShadow, t),
      overlay: _lerpColor(a.overlay, b.overlay, t),
      foregroundColor: _lerpColor(a.foregroundColor, b.foregroundColor, t),
      iconColor: _lerpColor(a.iconColor, b.iconColor, t),
      iconSize: _lerpNullable(a.iconSize, b.iconSize, t),
      contentOpacity: lerpDouble(a.contentOpacity, b.contentOpacity, t) ?? b.contentOpacity,
      iconFill: _lerpNullable(a.iconFill, b.iconFill, t),
      iconWeight: _lerpNullable(a.iconWeight, b.iconWeight, t),
      iconGrade: _lerpNullable(a.iconGrade, b.iconGrade, t),
      iconOpticalSize: _lerpNullable(a.iconOpticalSize, b.iconOpticalSize, t),
      textStyle: a.textStyle == null || b.textStyle == null
          ? (isFirstHalf ? a.textStyle : b.textStyle)
          : TextStyle.lerp(a.textStyle, b.textStyle, t),
      focusRing: lerpDouble(a.focusRing, b.focusRing, t) ?? b.focusRing,
    );
  }

  static FiberFill? _lerpFill(FiberFill? a, FiberFill? b, double t) =>
      a == null && b == null ? null : FiberFill.lerp(a ?? const FiberFill.none(), b ?? const FiberFill.none(), t);

  static FiberBorderSides? _lerpSides(FiberBorderSides? a, FiberBorderSides? b, double t) => a == null && b == null
      ? null
      : FiberBorderSides.lerp(a ?? const FiberBorderSides(), b ?? const FiberBorderSides(), t);

  static FiberShadowLayers? _lerpShadows(FiberShadowLayers? a, FiberShadowLayers? b, double t) => a == null && b == null
      ? null
      : FiberShadowLayers.lerp(a ?? const FiberShadowLayers(), b ?? const FiberShadowLayers(), t);

  static FiberTransform? _lerpTransform(FiberTransform? a, FiberTransform? b, double t) =>
      a == null && b == null ? null : FiberTransform.lerp(a ?? const FiberTransform(), b ?? const FiberTransform(), t);

  static FiberColorAdjust? _lerpAdjust(FiberColorAdjust? a, FiberColorAdjust? b, double t) => a == null && b == null
      ? null
      : FiberColorAdjust.lerp(a ?? const FiberColorAdjust(), b ?? const FiberColorAdjust(), t);

  static FiberBackdrop? _lerpBackdrop(FiberBackdrop? a, FiberBackdrop? b, double t) {
    if (a == null && b == null) return null;
    return FiberBackdrop.lerp(a ?? const FiberBackdrop(blurSigma: 0), b ?? const FiberBackdrop(blurSigma: 0), t);
  }

  static Color? _lerpColor(Color? a, Color? b, double t) {
    if (a == null && b == null) return null;
    return Color.lerp(a ?? b!.withValues(alpha: 0), b ?? a!.withValues(alpha: 0), t);
  }

  static double? _lerpNullable(double? a, double? b, double t) =>
      a == null || b == null ? (t < 0.5 ? a : b) : lerpDouble(a, b, t);

  @override
  void props(ParityProps props) => props
    ..value('shape', shape)
    ..value('fill', fill)
    ..value('sides', sides)
    ..value('shadows', shadows)
    ..value('opacity', opacity)
    ..value('transform', transform)
    ..value('colorAdjust', colorAdjust)
    ..value('imageFilter', imageFilter)
    ..value('backdrop', backdrop)
    ..value('mask', mask)
    ..value('contentShadow', contentShadow)
    ..value('overlay', overlay)
    ..value('foregroundColor', foregroundColor)
    ..value('iconColor', iconColor)
    ..value('iconSize', iconSize)
    ..value('contentOpacity', contentOpacity)
    ..value('iconFill', iconFill)
    ..value('iconWeight', iconWeight)
    ..value('iconGrade', iconGrade)
    ..value('iconOpticalSize', iconOpticalSize)
    ..value('textStyle', textStyle)
    ..value('focusRing', focusRing);
}
