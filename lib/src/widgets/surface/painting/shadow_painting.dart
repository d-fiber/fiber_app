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

import 'dart:math' as math;

import 'package:fiber_app/src/values/color/fiber_fill.dart';
import 'package:fiber_app/src/values/shadow/fiber_shadow_layer.dart';
import 'package:fiber_app/src/values/shape/fiber_shape.dart';
import 'package:fiber_app/src/widgets/surface/painting/fill_painting.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// Casts [layers] outside of [shape] over [rect], first layer at the bottom; when [isKnockedOut], none shows under
/// the shape, so that a translucent surface does not look dirty.
///
/// A long shadow stretches the shape along its angle, as far as its length.
///
/// ```dart
/// paintOuterShadows(canvas, layers: shadows.outerLayers, shape: shape, rect: rect, textDirection: direction);
/// ```
@internal
void paintOuterShadows(
  Canvas canvas, {
  required List<FiberShadowLayer> layers,
  required FiberShape? shape,
  required Rect rect,
  required TextDirection textDirection,
  bool isKnockedOut = false,
}) {
  if (layers.isEmpty) return;
  final outline = _pathOf(shape, rect, textDirection);
  for (final layer in layers) {
    final spread = layer.spreadRadius ?? 0;
    final offset = layer.offset ?? Offset.zero;
    final cast = _pathOf(shape, rect.inflate(spread), textDirection).shift(offset);
    final paint = _paintOf(layer, rect: rect, textDirection: textDirection);
    final isOut = isKnockedOut || (layer.isKnockedOut ?? false);
    canvas.save();
    if (isOut) {
      final reach = rect.inflate(math.max<double>(spread, 0) + (layer.blurRadius ?? 0) * 3 + offset.distance + 1);
      canvas.clipPath(Path.combine(PathOperation.difference, Path()..addRect(reach), outline));
    }
    final long = layer.longShadow;
    if (long != null && long.length > 0) {
      final angle = long.angleTurns * 2 * math.pi;
      final step = Offset(math.cos(angle), math.sin(angle));
      final steps = math.min(long.length.ceil(), 256);
      for (var index = steps; index >= 1; index--) {
        canvas.drawPath(cast.shift(step * index.toDouble()), paint);
      }
    } else {
      canvas.drawPath(cast, paint);
    }
    canvas.restore();
  }
}

/// Casts [layers] inside of [shape] over [rect], as if light fell from the side opposite to their offset.
///
/// ```dart
/// paintInnerShadows(canvas, layers: shadows.innerLayers, shape: shape, rect: rect, textDirection: direction);
/// ```
@internal
void paintInnerShadows(
  Canvas canvas, {
  required List<FiberShadowLayer> layers,
  required FiberShape? shape,
  required Rect rect,
  required TextDirection textDirection,
}) {
  if (layers.isEmpty) return;
  final outline = _pathOf(shape, rect, textDirection);
  canvas
    ..save()
    ..clipPath(outline);
  for (final layer in layers) {
    final spread = layer.spreadRadius ?? 0;
    final offset = layer.offset ?? Offset.zero;
    final blur = layer.blurRadius ?? 0;
    final hole = _pathOf(shape, rect.deflate(spread), textDirection).shift(offset);
    final reach = rect.inflate(blur * 3 + offset.distance + spread.abs() + 1);
    canvas.drawPath(
      Path.combine(PathOperation.difference, Path()..addRect(reach), hole),
      _paintOf(layer, rect: rect, textDirection: textDirection),
    );
  }
  canvas.restore();
}

/// The blur Flutter gives a shadow of [radius], the same as a `BoxShadow`.
@internal
double sigmaOf(double radius) => radius > 0 ? radius * 0.57735 + 0.5 : 0;

Paint _paintOf(FiberShadowLayer layer, {required Rect rect, required TextDirection textDirection}) {
  final fill = layer.fill;
  final paint = fill == null
      ? (Paint()..color = layer.color ?? const Color(0x00000000))
      : paintOf(
          fill is FiberNoFill ? FiberColorFill(layer.color ?? const Color(0x00000000)) : fill,
          rect: rect,
          textDirection: textDirection,
        );
  final blur = layer.blurRadius ?? 0;
  if (blur > 0) paint.maskFilter = MaskFilter.blur(layer.blurStyle ?? BlurStyle.normal, sigmaOf(blur));
  final blendMode = layer.blendMode;
  if (blendMode != null) paint.blendMode = blendMode;
  return paint;
}

Path _pathOf(FiberShape? shape, Rect rect, TextDirection textDirection) =>
    (shape ?? const FiberRectangleShape()).pathOf(rect, textDirection: textDirection);
