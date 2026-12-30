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

import 'package:fiber_app/src/values/design/color/fill.dart';
import 'package:fiber_app/src/values/design/shadow/shadow_layers.dart';
import 'package:fiber_app/src/values/design/shape/shape.dart';
import 'package:fiber_app/src/values/design/stroke/stroke_side.dart';
import 'package:fiber_app/src/values/design/stroke/stroke_sides.dart';
import 'package:fiber_app/src/widgets/facets/box/background/has_background.dart';
import 'package:fiber_app/src/widgets/facets/box/border/has_border.dart';
import 'package:fiber_app/src/widgets/facets/box/shadow/has_shadow.dart';
import 'package:fiber_app/src/widgets/facets/box/shape/has_shape.dart';
import 'package:fiber_app/src/widgets/facets/content/foreground/has_foreground.dart';
import 'package:fiber_app/src/widgets/facets/content/typography/has_typography.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/backdrop.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/color_adjust.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/content_filter.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/has_effects.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/mask.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/transformation.dart';
import 'package:fiber_app/src/widgets/facets/effect/feedback/feedback_effect.dart';
import 'package:fiber_app/src/widgets/facets/effect/feedback/has_feedback.dart';
import 'package:fiber_app/src/widgets/facets/effect/motion/animated_property.dart';
import 'package:fiber_app/src/widgets/style/context/conditions/resolve_context.dart';
import 'package:fiber_app/src/widgets/style/context/conditions/states.dart';
import 'package:fiber_app/src/widgets/style/core/style.dart';
import 'package:fiber_app/src/widgets/style/state/state_values.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The values a surface draws in the states it is in now, read from the facets of its style.
///
/// Two looks blend with [SurfaceLook.lerp], so that a surface moves from the look of one state to the look of the next: the shape
/// and the transform along the spatial motion, every other value along the motion of effects.
///
/// ```dart
/// final look = SurfaceLook.of(style: style, context: ResolveContext(states: states), isFocusRingShown: true);
/// ```
@internal
final class SurfaceLook with Parity {
  /// The outline the surface is cut to, a rectangle when null.
  final Shape? shape;

  /// The paint of the background.
  final Fill? fill;

  /// The lines along the outline.
  final StrokeSides? sides;

  /// The shadows cast outside and inside of the outline.
  final ShadowLayers? shadows;

  /// The opacity of the whole surface.
  final double opacity;

  /// The transform of the whole surface.
  final Transformation? transform;

  /// The change of colors of the content.
  final ColorAdjust? colorAdjust;

  /// The filter of the content, swapped half way rather than blended.
  final ContentFilter? imageFilter;

  /// The blur of what lies behind the surface.
  final Backdrop? backdrop;

  /// The mask of the content, swapped half way rather than blended.
  final Mask? mask;

  /// The shadows of the content.
  final ShadowLayers? contentShadow;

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
  factory SurfaceLook.of({required Style style, required ResolveContext context, required bool isFocusRingShown}) {
    T? read<T extends Object>(States<T>? states) => states?.resolve(context);
    final shape = style is HasShape ? style.shape : null;
    final background = style is HasBackground ? style.background : null;
    final border = style is HasBorder ? style.border : null;
    final shadow = style is HasShadow ? style.shadow : null;
    final effects = style is HasEffects ? style.effects : null;
    final foreground = style is HasForeground ? style.foreground : null;
    final typography = style is HasTypography ? style.typography : null;
    final feedback = style is HasFeedback ? style.feedback : null;
    StateValues<Color>? overlay;
    for (final effect in feedback?.effects ?? const <FeedbackEffect>[]) {
      if (effect is OverlayFeedback) {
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
  /// from 0, [a], to 1, [b]; a look of [properties], which moves on its own time, at its own progress.
  factory SurfaceLook.lerp({
    required SurfaceLook a,
    required SurfaceLook b,
    required double spatial,
    required double effects,
    Map<AnimatedProperty, double> properties = const <AnimatedProperty, double>{},
  }) {
    if (a == b || (spatial >= 1 && effects >= 1 && properties.values.every((progress) => progress >= 1))) return b;
    final t = effects;
    final isFirstHalf = t < 0.5;
    final foreground = properties[AnimatedProperty.foreground] ?? t;
    return SurfaceLook(
      shape: Shape.lerp(a.shape, b.shape, properties[AnimatedProperty.shape] ?? spatial),
      fill: _lerpFill(a: a.fill, b: b.fill, t: properties[AnimatedProperty.fill] ?? t),
      sides: _lerpSides(
        a: a.sides,
        b: b.sides,
        color: properties[AnimatedProperty.borderColor] ?? t,
        width: properties[AnimatedProperty.borderWidth] ?? t,
      ),
      shadows: _lerpShadows(a: a.shadows, b: b.shadows, t: properties[AnimatedProperty.shadow] ?? t),
      opacity: lerpDouble(a.opacity, b.opacity, properties[AnimatedProperty.opacity] ?? t) ?? b.opacity,
      transform: _lerpTransform(a: a.transform, b: b.transform, t: properties[AnimatedProperty.transform] ?? spatial),
      colorAdjust: _lerpAdjust(a: a.colorAdjust, b: b.colorAdjust, t: t),
      imageFilter: isFirstHalf ? a.imageFilter : b.imageFilter,
      backdrop: _lerpBackdrop(a: a.backdrop, b: b.backdrop, t: t),
      mask: isFirstHalf ? a.mask : b.mask,
      contentShadow: _lerpShadows(a: a.contentShadow, b: b.contentShadow, t: t),
      overlay: _lerpColor(a: a.overlay, b: b.overlay, t: t),
      foregroundColor: _lerpColor(a: a.foregroundColor, b: b.foregroundColor, t: foreground),
      iconColor: _lerpColor(a: a.iconColor, b: b.iconColor, t: foreground),
      iconSize: _lerpNullable(a: a.iconSize, b: b.iconSize, t: t),
      contentOpacity: lerpDouble(a.contentOpacity, b.contentOpacity, t) ?? b.contentOpacity,
      iconFill: _lerpNullable(a: a.iconFill, b: b.iconFill, t: t),
      iconWeight: _lerpNullable(a: a.iconWeight, b: b.iconWeight, t: t),
      iconGrade: _lerpNullable(a: a.iconGrade, b: b.iconGrade, t: t),
      iconOpticalSize: _lerpNullable(a: a.iconOpticalSize, b: b.iconOpticalSize, t: t),
      textStyle: a.textStyle == null || b.textStyle == null
          ? (foreground < 0.5 ? a.textStyle : b.textStyle)
          : TextStyle.lerp(a.textStyle, b.textStyle, foreground),
      focusRing: lerpDouble(a.focusRing, b.focusRing, t) ?? b.focusRing,
    );
  }

  static Fill? _lerpFill({required Fill? a, required Fill? b, required double t}) =>
      a == null && b == null ? null : Fill.lerp(a ?? const Fill.none(), b ?? const Fill.none(), t);

  /// The sides between [a] and [b], their colors at [color] and their widths at [width].
  static StrokeSides? _lerpSides({
    required StrokeSides? a,
    required StrokeSides? b,
    required double color,
    required double width,
  }) {
    if (a == null && b == null) return null;
    final from = a ?? const StrokeSides();
    final to = b ?? const StrokeSides();
    final colored = StrokeSides.lerp(a: from, b: to, t: color);
    if (color == width) return colored;
    final sized = StrokeSides.lerp(a: from, b: to, t: width);
    StrokeSide? side({required StrokeSide? paint, required StrokeSide? size}) =>
        paint?.copyWith(width: () => size?.width);
    return StrokeSides(
      top: side(paint: colored.top, size: sized.top),
      bottom: side(paint: colored.bottom, size: sized.bottom),
      start: side(paint: colored.start, size: sized.start),
      end: side(paint: colored.end, size: sized.end),
    );
  }

  static ShadowLayers? _lerpShadows({required ShadowLayers? a, required ShadowLayers? b, required double t}) =>
      a == null && b == null
      ? null
      : ShadowLayers.lerp(a: a ?? const ShadowLayers(), b: b ?? const ShadowLayers(), t: t);

  static Transformation? _lerpTransform({required Transformation? a, required Transformation? b, required double t}) =>
      a == null && b == null
      ? null
      : Transformation.lerp(a: a ?? const Transformation(), b: b ?? const Transformation(), t: t);

  static ColorAdjust? _lerpAdjust({required ColorAdjust? a, required ColorAdjust? b, required double t}) =>
      a == null && b == null ? null : ColorAdjust.lerp(a: a ?? const ColorAdjust(), b: b ?? const ColorAdjust(), t: t);

  static Backdrop? _lerpBackdrop({required Backdrop? a, required Backdrop? b, required double t}) {
    if (a == null && b == null) return null;
    return Backdrop.lerp(a: a ?? const Backdrop(blurSigma: 0), b: b ?? const Backdrop(blurSigma: 0), t: t);
  }

  static Color? _lerpColor({required Color? a, required Color? b, required double t}) {
    if (a == null && b == null) return null;
    return Color.lerp(a ?? b!.withValues(alpha: 0), b ?? a!.withValues(alpha: 0), t);
  }

  static double? _lerpNullable({required double? a, required double? b, required double t}) =>
      a == null || b == null ? (t < 0.5 ? a : b) : lerpDouble(a, b, t);

  @override
  void props(ParityProps props) => props
    ..value(name: 'shape', value: shape)
    ..value(name: 'fill', value: fill)
    ..value(name: 'sides', value: sides)
    ..value(name: 'shadows', value: shadows)
    ..value(name: 'opacity', value: opacity)
    ..value(name: 'transform', value: transform)
    ..value(name: 'colorAdjust', value: colorAdjust)
    ..value(name: 'imageFilter', value: imageFilter)
    ..value(name: 'backdrop', value: backdrop)
    ..value(name: 'mask', value: mask)
    ..value(name: 'contentShadow', value: contentShadow)
    ..value(name: 'overlay', value: overlay)
    ..value(name: 'foregroundColor', value: foregroundColor)
    ..value(name: 'iconColor', value: iconColor)
    ..value(name: 'iconSize', value: iconSize)
    ..value(name: 'contentOpacity', value: contentOpacity)
    ..value(name: 'iconFill', value: iconFill)
    ..value(name: 'iconWeight', value: iconWeight)
    ..value(name: 'iconGrade', value: iconGrade)
    ..value(name: 'iconOpticalSize', value: iconOpticalSize)
    ..value(name: 'textStyle', value: textStyle)
    ..value(name: 'focusRing', value: focusRing);
}
