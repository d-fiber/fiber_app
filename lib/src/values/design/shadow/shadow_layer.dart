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

import 'dart:ui';

import 'package:fiber_app/src/values/design/color/fill.dart';
import 'package:fiber_app/src/values/design/shadow/long_shadow.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// One shadow: its color, its offset, its blur and its spread, cast outside of the shape or inside of it.
///
/// ```dart
/// ShadowLayer(color: Theme.colors.shadow.soft, offset: Offset(0, 2), blurRadius: 8);
/// ShadowLayer(color: Theme.colors.shadow.soft, blurRadius: 4, isInner: true);
/// ShadowLayer(fill: Fill.gradient(gradient: glow), blurRadius: 24);
/// ```
final class ShadowLayer with Parity {
  /// The color of the shadow.
  final Color? color;

  /// A gradient or an image the shadow is painted with, in place of [color], for a colored glow.
  final Fill? fill;

  /// How far the shadow falls from the shape, in logical pixels.
  final Offset? offset;

  /// How soft the edge of the shadow is, in logical pixels.
  final double? blurRadius;

  /// How far the shadow grows past the shape before it blurs, in logical pixels.
  final double? spreadRadius;

  /// How the blur is drawn, normal when null.
  final BlurStyle? blurStyle;

  /// How the shadow blends with what lies under it, such as multiply on a colored ground.
  final BlendMode? blendMode;

  /// Whether the shadow is cast inside of the shape, as if the shape were pressed in.
  final bool? isInner;

  /// Whether the shadow is drawn only outside of the shape, so that a see-through shape stays clear.
  final bool? isKnockedOut;

  /// A long flat shadow that runs from the shape, in place of the offset.
  final LongShadow? longShadow;

  /// Each value left unset unless given.
  const ShadowLayer({
    this.color,
    this.fill,
    this.offset,
    this.blurRadius,
    this.spreadRadius,
    this.blurStyle,
    this.blendMode,
    this.isInner,
    this.isKnockedOut,
    this.longShadow,
  });

  /// The shadow Flutter draws outside of a box.
  BoxShadow toBoxShadow() => BoxShadow(
    color: color ?? const Color(0x00000000),
    offset: offset ?? Offset.zero,
    blurRadius: blurRadius ?? 0,
    spreadRadius: spreadRadius ?? 0,
    blurStyle: blurStyle ?? BlurStyle.normal,
  );

  /// The shadow between [a] and [b] at [t], from 0, [a], to 1, [b].
  factory ShadowLayer.lerp({required ShadowLayer a, required ShadowLayer b, required double t}) {
    final isFirstHalf = t < 0.5;
    final fromFill = a.fill;
    final toFill = b.fill;
    return ShadowLayer(
      color: Color.lerp(a.color, b.color, t),
      fill: fromFill == null || toFill == null ? (isFirstHalf ? fromFill : toFill) : Fill.lerp(fromFill, toFill, t),
      offset: Offset.lerp(a.offset, b.offset, t),
      blurRadius: lerpDouble(a.blurRadius, b.blurRadius, t),
      spreadRadius: lerpDouble(a.spreadRadius, b.spreadRadius, t),
      blurStyle: isFirstHalf ? a.blurStyle : b.blurStyle,
      blendMode: isFirstHalf ? a.blendMode : b.blendMode,
      isInner: isFirstHalf ? a.isInner : b.isInner,
      isKnockedOut: isFirstHalf ? a.isKnockedOut : b.isKnockedOut,
      longShadow: isFirstHalf ? a.longShadow : b.longShadow,
    );
  }

  /// These values with those given changed; a function given sets its value, to null too.
  ShadowLayer copyWith({
    Color? Function()? color,
    Fill? Function()? fill,
    Offset? Function()? offset,
    double? Function()? blurRadius,
    double? Function()? spreadRadius,
    BlurStyle? Function()? blurStyle,
    BlendMode? Function()? blendMode,
    bool? Function()? isInner,
    bool? Function()? isKnockedOut,
    LongShadow? Function()? longShadow,
  }) => ShadowLayer(
    color: color == null ? this.color : color(),
    fill: fill == null ? this.fill : fill(),
    offset: offset == null ? this.offset : offset(),
    blurRadius: blurRadius == null ? this.blurRadius : blurRadius(),
    spreadRadius: spreadRadius == null ? this.spreadRadius : spreadRadius(),
    blurStyle: blurStyle == null ? this.blurStyle : blurStyle(),
    blendMode: blendMode == null ? this.blendMode : blendMode(),
    isInner: isInner == null ? this.isInner : isInner(),
    isKnockedOut: isKnockedOut == null ? this.isKnockedOut : isKnockedOut(),
    longShadow: longShadow == null ? this.longShadow : longShadow(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  ShadowLayer merge(ShadowLayer? other) => other == null
      ? this
      : ShadowLayer(
          color: other.color ?? color,
          fill: other.fill ?? fill,
          offset: other.offset ?? offset,
          blurRadius: other.blurRadius ?? blurRadius,
          spreadRadius: other.spreadRadius ?? spreadRadius,
          blurStyle: other.blurStyle ?? blurStyle,
          blendMode: other.blendMode ?? blendMode,
          isInner: other.isInner ?? isInner,
          isKnockedOut: other.isKnockedOut ?? isKnockedOut,
          longShadow: other.longShadow ?? longShadow,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'color', value: color)
    ..value(name: 'fill', value: fill)
    ..value(name: 'offset', value: offset)
    ..value(name: 'blurRadius', value: blurRadius)
    ..value(name: 'spreadRadius', value: spreadRadius)
    ..value(name: 'blurStyle', value: blurStyle)
    ..value(name: 'blendMode', value: blendMode)
    ..value(name: 'isInner', value: isInner)
    ..value(name: 'isKnockedOut', value: isKnockedOut)
    ..value(name: 'longShadow', value: longShadow);
}
